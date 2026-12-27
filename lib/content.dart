/// All learning material. Words, plurals, verb forms and gap sentences come
/// from open data (open_data.dart, built by tool/build_content.py); the grammar
/// and word-order tasks below are our own.
///
/// Levels: 1-2 = A1, 3-4 = A2, 5-6 = B1.
library;

import 'open_data.dart';

enum Skill {
  vocab('Words'),
  article('der / die / das'),
  grammar('Grammar'),
  order('Word order');

  const Skill(this.label);
  final String label;
}

const levelNames = ['A1', 'A1+', 'A2', 'A2+', 'B1', 'B1+'];
const maxLevel = 6;

/// One thing to learn, tracked separately by the scheduler.
class Item {
  const Item({
    required this.id,
    required this.base,
    required this.skill,
    required this.level,
    required this.german,
    required this.english,
    this.article = '',
    this.kind = '',
    this.options = const [],
    this.why = '',
    this.needs,
  });

  final String id;

  /// Items sharing a base (a noun's meaning and its article) never appear in
  /// the same round, because one would give away the other.
  final String base;
  final Skill skill;
  final int level;

  /// The word, the gap sentence (with `___`), or the full sentence.
  final String german;
  final String english;
  final String article;

  /// Word class: n, v, a, d (adverb). Wrong options come from the same class.
  final String kind;

  /// For grammar gaps: options, the first one being correct.
  final List<String> options;
  final String why;

  /// Id of the word to have met before this can come up.
  final String? needs;

  String get full => article.isEmpty ? german : '$article $german';
}

// level | sentence | correct,wrong,wrong... | English | why
const _gaps = '''
1|Ich ___ müde.|bin,bist,ist|I am tired.|sein: ich bin, du bist, er ist
1|Du ___ einen Hund.|hast,habe,hat|You have a dog.|haben: ich habe, du hast, er hat
1|Er ___ aus Berlin.|kommt,komme,kommst|He comes from Berlin.|er/sie/es takes -t
1|Wir ___ Deutsch.|lernen,lernt,lerne|We are learning German.|wir takes the -en form
1|Das ist ___ Haus.|ein,eine,einen|That is a house.|das Haus → ein Haus
1|Das ist ___ Katze.|eine,ein,einen|That is a cat.|die Katze → eine Katze
1|Ich trinke ___ Kaffee.|keinen,kein,keine|I don't drink coffee.|der Kaffee is the object → keinen
1|___ wohnst du?|Wo,Wer,Was|Where do you live?|wo = where, wer = who
1|Er ___ gern Pizza.|isst,esst,esse|He likes eating pizza.|essen changes e → i: er isst
2|Ich sehe ___ Mann.|den,der,dem|I see the man.|Direct object: der → den
2|Ich kaufe ___ Apfel.|einen,ein,einem|I am buying an apple.|Masculine object: ein → einen
2|Das Geschenk ist für ___.|dich,du,dir|The present is for you.|für always takes the accusative
2|Sie ___ gut schwimmen.|kann,können,kannst|She can swim well.|können: ich/er/sie kann
2|Ich ___ gestern Pizza gegessen.|habe,bin,hat|I ate pizza yesterday.|essen builds the past with haben
2|Wir ___ nach Berlin gefahren.|sind,haben,seid|We went to Berlin.|Movement from A to B uses sein
2|Er steht um sieben Uhr ___.|auf,an,aus|He gets up at seven.|aufstehen splits: steht … auf
2|Ist das ___ Auto, Anna?|dein,deine,deinen|Is that your car, Anna?|das Auto → dein Auto
2|Ohne ___ gehe ich nicht.|ihn,er,ihm|I'm not going without him.|ohne always takes the accusative
3|Ich fahre mit ___ Bus.|dem,den,der|I go by bus.|mit always takes the dative: der → dem
3|Ich helfe ___ Frau.|der,die,den|I am helping the woman.|helfen takes the dative: die → der
3|Das Buch liegt auf ___ Tisch.|dem,den,der|The book is on the table.|Location (wo?) → dative
3|Ich lege das Buch auf ___ Tisch.|den,dem,der|I put the book on the table.|Direction (wohin?) → accusative
3|Ich bleibe zu Hause, ___ ich krank bin.|weil,denn,deshalb|I'm staying home because I'm ill.|weil sends the verb to the end
3|Er ist größer ___ ich.|als,wie,denn|He is taller than me.|Comparison: -er als
3|Er ist so alt ___ ich.|wie,als,denn|He is as old as me.|so … wie = as … as
3|Kannst du ___ helfen?|mir,mich,ich|Can you help me?|helfen takes the dative: mir
3|Nach ___ Arbeit gehe ich nach Hause.|der,die,dem|After work I go home.|nach takes the dative: die → der
4|Ich interessiere mich ___ Musik.|für,an,über|I am interested in music.|sich interessieren für
4|Wir warten ___ den Bus.|auf,für,an|We are waiting for the bus.|warten auf + accusative
4|Ich freue ___ auf das Wochenende.|mich,mir,sich|I'm looking forward to the weekend.|sich freuen: ich freue mich
4|___ ich ein Kind war, wohnte ich hier.|Als,Wenn,Wann|When I was a child, I lived here.|als = one period in the past
4|___ es regnet, bleibe ich zu Hause.|Wenn,Als,Wann|If it rains, I stay home.|wenn = if / whenever
4|Das ist der Mann, ___ hier arbeitet.|der,den,dem|That's the man who works here.|The man is the subject of „arbeitet“ → der
4|Ein ___ Mann steht dort.|alter,alte,alten|An old man is standing there.|ein + masculine → alter
4|Ich ___ gern mehr Zeit.|hätte,wäre,würde|I'd like to have more time.|hätte = would have
4|Ich weiß nicht, ___ er kommt.|ob,dass,als|I don't know whether he is coming.|ob = whether
5|Das Haus ___ gerade gebaut.|wird,ist,hat|The house is being built.|Passive: werden + participle
5|Wenn ich Zeit hätte, ___ ich kommen.|würde,werde,wurde|If I had time, I would come.|Unreal condition: würde + infinitive
5|Wegen ___ Wetters bleiben wir hier.|des,dem,das|We're staying here because of the weather.|wegen + genitive: das → des …s
5|___ er müde ist, arbeitet er weiter.|Obwohl,Trotzdem,Weil|Although he's tired, he keeps working.|obwohl = although, verb goes last
5|Ich lerne Deutsch, ___ in Berlin zu arbeiten.|um,ohne,damit|I'm learning German to work in Berlin.|um … zu = in order to
5|Das ist die Frau, ___ ich geholfen habe.|der,die,den|That's the woman I helped.|helfen takes the dative → der
5|Das hängt ___ Wetter ab.|vom,am,zum|That depends on the weather.|abhängen von
5|Er tut so, als ___ er krank.|wäre,ist,war|He acts as if he were ill.|als ob / als + Konjunktiv II
6|Je mehr ich übe, ___ besser werde ich.|desto,als,so|The more I practise, the better I get.|je … desto
6|Er kam, ohne ein Wort ___ sagen.|zu,um,von|He came without saying a word.|ohne … zu + infinitive
6|Hätte ich das gewusst, ___ ich gekommen.|wäre,hätte,würde|Had I known, I would have come.|kommen uses sein → wäre gekommen
6|Die Arbeit muss heute erledigt ___.|werden,wird,worden|The work must be done today.|Passive with a modal: participle + werden
6|Das ist der Autor, ___ Buch ich lese.|dessen,deren,dem|That's the author whose book I'm reading.|whose, masculine = dessen
6|Er sagt, er ___ keine Zeit.|habe,hatten,hast|He says he has no time.|Reported speech: Konjunktiv I
6|Sie ist weder reich ___ berühmt.|noch,oder,und|She is neither rich nor famous.|weder … noch
6|Das lässt sich leicht ___.|erklären,erklärt,zu erklären|That is easy to explain.|sich lassen + plain infinitive
''';

// level | sentence with exactly one natural order from its first word | English
const _orders = '''
1|Ich komme aus Berlin|I come from Berlin
1|Wie heißt du|What is your name?
1|Wir trinken jetzt Kaffee|We are drinking coffee now
1|Heute ist das Wetter gut|Today the weather is good
2|Heute gehe ich ins Kino|Today I am going to the cinema
2|Ich möchte einen Kaffee trinken|I would like to drink a coffee
2|Wann stehst du morgens auf|When do you get up in the morning?
2|Gestern habe ich Pizza gegessen|Yesterday I ate pizza
3|Ich glaube dass er krank ist|I think that he is ill
3|Morgen muss ich früh aufstehen|Tomorrow I have to get up early
3|Er kommt nicht weil er arbeitet|He isn't coming because he is working
3|Letztes Jahr sind wir umgezogen|Last year we moved house
4|Wenn ich Zeit habe rufe ich an|When I have time, I'll call
4|Ich habe vergessen dich anzurufen|I forgot to call you
4|Kannst du mir sagen wo er wohnt|Can you tell me where he lives?
4|Als ich ankam war niemand da|When I arrived, nobody was there
5|Obwohl es regnet gehen wir spazieren|Although it's raining, we're going for a walk
5|Ich weiß dass er kommen wollte|I know that he wanted to come
5|Das Auto wird morgen repariert|The car will be repaired tomorrow
5|Er hört auf zu rauchen|He is quitting smoking
6|Ich hätte dich gestern anrufen sollen|I should have called you yesterday
6|Je länger ich warte desto müder werde ich|The longer I wait, the more tired I get
6|Er behauptet das nicht gewusst zu haben|He claims not to have known that
6|Das hätte nicht passieren dürfen|That should not have happened
''';

final List<Item> allItems = _parse();

List<Item> _parse() {
  final out = <Item>[];
  List<List<String>> rows(String s) =>
      s.trim().split('\n').map((l) => l.split('|')).toList();

  for (final r in rows(openWords)) {
    final noun = r[1].length == 3;
    out.add(
      Item(
        id: 'w:${r[2]}',
        base: r[2],
        skill: Skill.vocab,
        level: int.parse(r[0]),
        german: r[2],
        english: r[3],
        article: noun ? r[1] : '',
        kind: noun ? 'n' : r[1],
      ),
    );
    if (noun) {
      out.add(
        Item(
          id: 'a:${r[2]}',
          base: r[2],
          skill: Skill.article,
          level: int.parse(r[0]),
          german: r[2],
          english: r[3],
          article: r[1],
          why: articleHint(r[2], r[1]),
        ),
      );
    }
  }
  final words = {for (final i in out) i.id: i};
  for (final r in rows(openCloze)) {
    final w = words['w:${r[2]}']!;
    out.add(
      Item(
        id: 'c:${r[2]}',
        base: r[2],
        skill: Skill.vocab,
        level: int.parse(r[0]),
        german: r[1],
        english: r[3],
        article: w.article,
        kind: w.kind,
        options: [r[2]],
        why: '${w.full} = ${w.english}',
        needs: w.id,
      ),
    );
  }
  for (final r in rows(openPlurals)) {
    out.add(
      Item(
        id: 'p:${r[2]}',
        base: r[2],
        skill: Skill.grammar,
        level: int.parse(r[0]),
        german: r[2],
        english: r[4],
        article: r[1],
        options: [r[3], ...wrongPlurals(r[2], r[3])],
        why: '${r[1]} ${r[2]}, die ${r[3]}',
        needs: 'w:${r[2]}',
      ),
    );
  }
  for (final r in rows(openPast)) {
    final other = r[2] == 'hat' ? 'ist' : 'hat';
    final weak = weakParticiple(r[1]);
    out.add(
      Item(
        id: 't:${r[1]}',
        base: r[1],
        skill: Skill.grammar,
        level: int.parse(r[0]),
        german: r[1],
        english: r[4],
        options: [
          '${r[2]} ${r[3]}',
          '$other ${r[3]}',
          '${r[2]} $weak',
          '$other $weak',
        ],
        why: r[2] == 'hat'
            ? 'Irregular: ${r[1]} → ${r[3]}'
            : r[1] == 'bleiben'
            ? 'bleiben takes sein, even though nothing moves'
            : 'Going somewhere or changing state takes sein',
        needs: 'w:${r[1]}',
      ),
    );
  }
  for (final r in rows(_gaps)) {
    out.add(
      Item(
        id: 'g:${r[1]}',
        base: r[1],
        skill: Skill.grammar,
        level: int.parse(r[0]),
        german: r[1],
        english: r[3],
        options: r[2].split(','),
        why: r[4],
      ),
    );
  }
  for (final r in rows(_orders)) {
    out.add(
      Item(
        id: 'o:${r[1]}',
        base: r[1],
        skill: Skill.order,
        level: int.parse(r[0]),
        german: r[1],
        english: r[2],
      ),
    );
  }
  return out;
}

/// A rule of thumb where the ending really does predict the gender.
String articleHint(String noun, String article) {
  const endings = {
    'die': ['ung', 'heit', 'keit', 'schaft'],
    'das': ['chen', 'lein'],
  };
  for (final e in endings[article] ?? const <String>[]) {
    if (noun.endsWith(e)) return 'Nouns ending in -$e are always $article';
  }
  return '';
}

/// Believable but wrong plurals, built from the usual German patterns.
List<String> wrongPlurals(String noun, String right) {
  String umlaut(String w) {
    final m = RegExp('au|[aou]', caseSensitive: false).allMatches(w).lastOrNull;
    if (m == null) return w;
    const to = {'au': 'äu', 'a': 'ä', 'o': 'ö', 'u': 'ü'};
    final low = m[0]!.toLowerCase();
    var v = to[low]!;
    if (m[0] != low) v = v[0].toUpperCase() + v.substring(1);
    return w.replaceRange(m.start, m.end, v);
  }

  final e = noun.endsWith('e');
  final soft = RegExp(r'(er|el|en)$').hasMatch(noun);
  final forms = {
    if (e || soft) '${noun}n' else '${noun}en',
    if (!e) '${umlaut(noun)}e',
    '${noun}s',
    if (!e) '${noun}e',
    if (!e && !soft) '${umlaut(noun)}er',
    umlaut(noun),
    noun,
  }..remove(right);
  return forms.take(3).toList();
}

/// What the participle would be if the verb were regular: gehen -> gegeht.
String weakParticiple(String verb) {
  final sep = RegExp('^(an|auf|aus|ein|ab|mit)(?=[a-zäöü]{4,})')
      .firstMatch(verb);
  final pre = sep?[0] ?? '';
  final rest = verb.substring(pre.length);
  final stem = rest.substring(0, rest.length - (rest.endsWith('en') ? 2 : 1));
  final t = RegExp(r'[td]$').hasMatch(stem) ? 'et' : 't';
  final fixed =
      RegExp('^(be|emp|ent|er|ver|ge)').hasMatch(rest) &&
      !const {'beten', 'geben', 'gehen'}.contains(rest);
  return '$pre${fixed ? '' : 'ge'}$stem$t';
}
