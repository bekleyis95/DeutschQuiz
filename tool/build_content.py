#!/usr/bin/env python3
"""Builds lib/open_data.dart from tool/words.txt and open German datasets.

  python3 -I tool/build_content.py dictionary-de-en-v3.sqlite nouns.csv de_50k.txt

Sources (see DATA_LICENSE.md). In order: the de-en-v3 release file,
german_nouns/nouns.csv, and content/2018/de/de_50k.txt from:
  github.com/Aliyov/klug-dictionary-data   meanings, forms, example sentences
  github.com/gambolputty/german-nouns      second opinion on gender and plural
  github.com/hermitdave/FrequencyWords     keeps example sentences simple

A word whose meaning, gender or sentence is not confirmed is reported and left
out. Example sentences are only taken from the exact meaning being taught.
"""
import csv, json, os, re, sqlite3, sys

ART = {'m': 'der', 'f': 'die', 'n': 'das'}
HERE = os.path.dirname(os.path.abspath(__file__))
# Same meaning, other wording than Wiktionary. Checked by hand.
ALIAS = {}
SKIP_SENTENCE = SKIP_PLURAL = set()
exec(open(os.path.join(HERE, 'checked.py'), encoding='utf-8').read())

db_path, nouns_path, freq_path = sys.argv[1:4]
db = sqlite3.connect(f'file:{db_path}?mode=ro', uri=True)
freq = {}
for n, line in enumerate(open(freq_path, encoding='utf-8'), 1):
    freq.setdefault(line.split(' ')[0].lower(), n)

genders, plurals = {}, {}
for r in csv.DictReader(open(nouns_path, encoding='utf-8')):
    g = {r[k] for k in ('genus', 'genus 1', 'genus 2', 'genus 3', 'genus 4') if r.get(k)}
    genders.setdefault(r['lemma'], set()).update(g)
    p = {r[k] for k in r if k and k.startswith('nominativ plural') and r[k]}
    plurals.setdefault(r['lemma'], set()).update(p)

def words_in(s):
    s = re.sub(r'colour|honour|behaviour|neighbour', lambda m: m[0].replace('our', 'or'), s.lower())
    return re.sub(r'[^a-z ]', ' ', s).split()

def matches(gloss, sense):
    """True when the whole gloss occurs as a phrase in the sense."""
    hay = ' ' + ' '.join(words_in(sense)) + ' '
    return any(f" {' '.join(words_in(g))} " in hay for g in gloss.split('/'))

out_words, out_plural, out_past, out_cloze = [], [], [], []
for line in open(os.path.join(HERE, 'words.txt'), encoding='utf-8'):
    if line.startswith('#') or not line.strip():
        continue
    level, w, gloss = line.strip().split('|')
    lemma = w.removeprefix('sich ')
    look = ALIAS.get(w, re.sub(r'\(.*\)', '', gloss))
    pos = ('noun',) if w[0].isupper() else ('verb', 'adj', 'adv', 'adp', 'conj')
    found = None
    for id_, p, gender, plural, pp in db.execute(
            f"select id,pos,gender,plural,principal_parts from lemmas where lemma=? "
            f"and pos in ({','.join('?' * len(pos))}) order by frequency_rank, id", (lemma, *pos)):
        for idx, g, ex, tr in db.execute('select idx,gloss,example,example_translation from senses '
                                         'where lemma_id=? order by idx', (id_,)):
            if matches(look, g) and (found is None or idx < found[0]):
                found = (idx, p, gender, plural, json.loads(pp) if pp else {}, ex, tr)
    if not found:
        have = [x[0] for x in db.execute('select gloss from senses s join lemmas l on l.id=s.lemma_id '
                                         'where lemma=? limit 4', (lemma,))]
        print('MEANING?', w, '|', gloss, '|', have)
        continue
    _, p, gender, plural, pp, ex, tr = found
    art = ART.get(gender, '')
    if p == 'noun' and gender not in genders.get(w, ()):
        print('GENDER?', w, gender, genders.get(w))
        continue
    several = p == 'noun' and genders[w] != {gender}
    if several:
        print('several genders', w, art, genders[w])
    kind = {'verb': 'v', 'adj': 'a'}.get(p, 'd')
    out_words.append(f"{level}|{art or kind}|{w}|{'to ' if p == 'verb' else ''}{gloss}")
    if p == 'noun' and w not in SKIP_PLURAL and plural and '|' not in plural and plurals.get(w) == {plural}:
        out_plural.append(f'{level}|{art}|{w}|{plural}|{gloss}')
    if pp.get('class') in ('strong', 'irregular') and pp.get('auxiliary') in ('haben', 'sein') \
            and '|' not in pp.get('participle', '|') and w == lemma:
        out_past.append(f"{max(2, int(level))}|{w}|{'hat' if pp['auxiliary'] == 'haben' else 'ist'}|"
                        f"{pp['participle']}|to {gloss}")
    if ex and w == lemma and w not in SKIP_SENTENCE:
        toks = re.findall(r'[A-Za-zÄÖÜäöüß]+', ex)
        if (4 <= len(toks) <= 10 and toks.count(w) == 1 and toks[0] != w and len(tr) <= 70 and '|' not in tr
                and re.fullmatch(r'[A-ZÄÖÜ][A-Za-zÄÖÜäöüß, ]+[.!?]', ex)
                and all(freq.get(t.lower(), 10**9) <= 4000 * (int(level) + 1) for t in toks)):
            gap = re.sub(rf'\b{w}\b', '___', ex)
            out_cloze.append(f'{level}|{gap}|{w}|{tr}')

def block(name, doc, lines):
    assert not any("'''" in l or '$' in l or '\\' in l for l in lines)
    return f"/// {doc}\nconst {name} = '''\n" + '\n'.join(lines) + "\n''';\n"

with open(os.path.join(HERE, '..', 'lib', 'open_data.dart'), 'w', encoding='utf-8') as f:
    f.write('// Generated by tool/build_content.py. Do not edit by hand.\n'
            '// Data licence: CC BY-SA 4.0, see DATA_LICENSE.md.\nlibrary;\n\n')
    f.write('\n'.join([
        block('openWords', 'level|article or v/a/d|German|English', out_words),
        block('openPlurals', 'level|article|noun|plural|English', out_plural),
        block('openPast', 'level|infinitive|hat or ist|participle|English', out_past),
        block('openCloze', 'level|sentence|word|English', out_cloze)]))
print(len(out_words), 'words', len(out_plural), 'plurals', len(out_past), 'past', len(out_cloze), 'cloze')
