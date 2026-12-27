#!/usr/bin/env python3
"""Builds assets/dict.txt, the offline dictionary behind "My words".

  python3 -I tool/build_dictionary.py dictionary-de-en-v3.sqlite de_50k.txt

Holds the most common German words, plus every word used in the app's own
sentences. Data licence: CC BY-SA 4.0, see DATA_LICENSE.md.

  word|der/die/das or word class|plural|meaning ;; meaning|example|English
  =inflected form|word
"""
import os, re, sqlite3, sys

SIZE = 9000
HERE = os.path.dirname(os.path.abspath(__file__))
LIB = os.path.join(HERE, '..', 'lib')
db = sqlite3.connect(f'file:{sys.argv[1]}?mode=ro', uri=True)
freq = {}
for n, line in enumerate(open(sys.argv[2], encoding='utf-8'), 1):
    freq.setdefault(line.split(' ')[0].lower(), n)

ours = {}
for line in open(os.path.join(HERE, 'words.txt'), encoding='utf-8'):
    if '|' in line and not line.startswith('#'):
        _, w, g = line.strip().split('|')
        ours[w] = g

BAD = re.compile(r'obsolete|archaic|misspelling|nonstandard|alternative (form|spelling)|inflection of|'
                 r'(plural|singular|genitive|dative|accusative|participle) of|abbreviation of', re.I)
KIND = {'verb': 'v', 'adj': 'a', 'adv': 'd', 'pron': 'pron', 'det': 'det', 'adp': 'prep', 'conj': 'conj',
        'num': 'num', 'intj': 'intj', 'part': 'part', 'contr': 'contr'}
ART = {'m': 'der', 'f': 'die', 'n': 'das'}

entries = {}
for id_, w, pos, gender, plural in db.execute('select id,lemma,pos,gender,plural from lemmas'):
    kind = ART.get(gender) if pos == 'noun' else KIND.get(pos)
    if not kind or not re.fullmatch(r'[A-Za-zÄÖÜäöüß]{2,}', w):
        continue
    entries.setdefault(w, []).append((id_, kind, plural or ''))

text = open(os.path.join(LIB, 'course_data.dart'), encoding='utf-8').read() + \
       open(os.path.join(LIB, 'open_data.dart'), encoding='utf-8').read()
text = re.sub(r'(?m)^//.*$', '', text)
used = {t for t in re.findall(r'[A-Za-zÄÖÜäöüß]+', text) if len(t) > 1}

need, forms = set(), {}
for t in used:
    cand = [w for (w,) in db.execute(
        "select distinct l.lemma from forms f join lemmas l on l.id=f.lemma_id where f.form_lc=? and "
        "(f.form=? or f.form=?) and l.pos not in ('propn','abbr') order by l.frequency_rank is null, l.frequency_rank",
        (t.lower(), t, t[0].lower() + t[1:])) if w in entries]
    if t in entries or t[0].lower() + t[1:] in entries:
        need.add(t if t in entries else t[0].lower() + t[1:])
    for w in cand[:2]:
        need.add(w)
        if w != t and w.lower() != t.lower():
            forms.setdefault(t, w)

common = sorted((w for w in entries if w.lower() in freq), key=lambda w: freq[w.lower()])[:SIZE]
out, words = [], 0
for w in sorted(set(common) | need, key=str.lower):
    for id_, kind, plural in entries[w]:
        senses, ex, tr = [], '', ''
        for g, e, t in db.execute('select gloss,example,example_translation from senses where lemma_id=? order by idx', (id_,)):
            if BAD.search(g):
                continue
            g = re.sub(r'\s+', ' ', g).replace('|', '/').strip()
            if len(g) > 70:
                g = g[:67].rsplit(' ', 1)[0] + ' …'
            if len(senses) < 4:
                senses.append(g)
            if not ex and e and len(e) <= 70 and '|' not in e + t and '\n' not in e + t:
                ex, tr = e, t
        if w in ours and (kind in ART.values()) == w[0].isupper():
            mine = ('to ' if kind == 'v' else '') + ours[w]
            senses = [mine] + [x for x in senses if x != mine][:3]
        if senses:
            out.append(f"{w}|{kind}|{plural.split('|')[0]}|{' ;; '.join(senses)}|{ex}|{tr}")
            words += 1
for f, w in sorted(forms.items()):
    out.append(f'={f}|{w}')
with open(os.path.join(HERE, '..', 'assets', 'dict.txt'), 'w', encoding='utf-8') as f:
    f.write('\n'.join(out) + '\n')
print(words, 'entries', len(forms), 'forms')
