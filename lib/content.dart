/// All learning material. Add lines here to grow the game.
///
/// Levels: 1-2 = A1, 3-4 = A2, 5-6 = B1.
library;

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

  /// Word class: n, v, a. Wrong options come from the same class.
  final String kind;

  /// For grammar gaps: options, the first one being correct.
  final List<String> options;
  final String why;

  String get full => article.isEmpty ? german : '$article $german';
}

// level | article, or v (verb), or a (adjective/adverb) | German | English
const _words = '''
1|der|Hund|dog
1|die|Katze|cat
1|das|Haus|house
1|der|Tisch|table
1|die|Tür|door
1|das|Fenster|window
1|das|Wasser|water
1|das|Brot|bread
1|die|Milch|milk
1|der|Kaffee|coffee
1|der|Apfel|apple
1|das|Buch|book
1|die|Frau|woman
1|der|Mann|man
1|das|Kind|child
1|der|Tag|day
1|die|Nacht|night
1|die|Stadt|city
1|das|Auto|car
1|die|Schule|school
1|v|gehen|to go
1|v|essen|to eat
1|v|trinken|to drink
1|v|schlafen|to sleep
1|v|kommen|to come
1|v|sehen|to see
1|v|machen|to do / make
1|v|lesen|to read
1|a|gut|good
1|a|klein|small
1|a|groß|big
1|a|neu|new
1|a|heute|today
1|a|kalt|cold
2|der|Schlüssel|key
2|die|Uhr|clock
2|das|Geld|money
2|die|Rechnung|bill
2|der|Zug|train
2|der|Bahnhof|train station
2|die|Straße|street
2|das|Zimmer|room
2|die|Küche|kitchen
2|der|Stuhl|chair
2|das|Bett|bed
2|die|Woche|week
2|der|Monat|month
2|das|Jahr|year
2|das|Wetter|weather
2|der|Regen|rain
2|das|Hemd|shirt
2|die|Hose|trousers
2|der|Arzt|doctor
2|die|Arbeit|work
2|v|kaufen|to buy
2|v|bezahlen|to pay
2|v|arbeiten|to work
2|v|fahren|to drive
2|v|helfen|to help
2|v|suchen|to look for
2|v|finden|to find
2|v|warten|to wait
2|a|teuer|expensive
2|a|billig|cheap
2|a|schnell|fast
2|a|müde|tired
2|a|morgen|tomorrow
2|a|gestern|yesterday
3|die|Wohnung|flat
3|der|Urlaub|holiday
3|die|Reise|journey
3|der|Flughafen|airport
3|das|Gepäck|luggage
3|die|Fahrkarte|ticket
3|der|Termin|appointment
3|die|Gesundheit|health
3|das|Krankenhaus|hospital
3|der|Kühlschrank|fridge
3|das|Geschenk|present
3|der|Geburtstag|birthday
3|die|Zeitung|newspaper
3|der|Nachbar|neighbour
3|die|Sprache|language
3|das|Gespräch|conversation
3|der|Fehler|mistake
3|die|Antwort|answer
3|v|vergessen|to forget
3|v|verlieren|to lose
3|v|gewinnen|to win
3|v|anrufen|to phone
3|v|einladen|to invite
3|v|aufstehen|to get up
3|v|verstehen|to understand
3|v|bleiben|to stay
3|a|pünktlich|punctual
3|a|krank|ill
3|a|laut|loud
3|a|leise|quiet
3|a|vielleicht|perhaps
3|a|manchmal|sometimes
4|die|Erfahrung|experience
4|der|Vertrag|contract
4|die|Miete|rent
4|der|Beruf|profession
4|die|Bewerbung|job application
4|das|Gehalt|salary
4|die|Prüfung|exam
4|das|Ergebnis|result
4|der|Unfall|accident
4|die|Umwelt|environment
4|der|Müll|rubbish
4|das|Gerät|device
4|die|Werbung|advertising
4|der|Verkehr|traffic
4|die|Entscheidung|decision
4|das|Ziel|goal
4|der|Grund|reason
4|die|Meinung|opinion
4|v|entscheiden|to decide
4|v|empfehlen|to recommend
4|v|versprechen|to promise
4|v|versuchen|to try
4|v|erklären|to explain
4|v|umziehen|to move house
4|v|sich bewerben|to apply
4|v|sich erinnern|to remember
4|a|zufrieden|satisfied
4|a|wichtig|important
4|a|schwierig|difficult
4|a|möglich|possible
4|a|plötzlich|suddenly
4|a|trotzdem|nevertheless
5|die|Gesellschaft|society
5|die|Verantwortung|responsibility
5|der|Vorteil|advantage
5|der|Nachteil|disadvantage
5|die|Entwicklung|development
5|der|Einfluss|influence
5|das|Verhalten|behaviour
5|die|Beziehung|relationship
5|der|Eindruck|impression
5|die|Lösung|solution
5|das|Vertrauen|trust
5|die|Gewohnheit|habit
5|der|Zweifel|doubt
5|die|Voraussetzung|prerequisite
5|das|Verständnis|understanding
5|der|Vorschlag|suggestion
5|v|vermeiden|to avoid
5|v|behaupten|to claim
5|v|beeinflussen|to influence
5|v|verbessern|to improve
5|v|verhindern|to prevent
5|v|sich gewöhnen|to get used to
5|v|ablehnen|to reject
5|v|erwarten|to expect
5|a|zuverlässig|reliable
5|a|offensichtlich|obvious
5|a|neugierig|curious
5|a|ehrlich|honest
5|a|allerdings|however
5|a|inzwischen|meanwhile
6|die|Herausforderung|challenge
6|die|Auswirkung|effect
6|der|Zusammenhang|connection
6|das|Bedürfnis|need
6|die|Fähigkeit|ability
6|der|Fortschritt|progress
6|die|Ursache|cause
6|der|Widerspruch|contradiction
6|das|Ereignis|event
6|die|Forschung|research
6|der|Maßstab|benchmark
6|die|Nachhaltigkeit|sustainability
6|das|Vorurteil|prejudice
6|der|Aufwand|effort
6|v|berücksichtigen|to take into account
6|v|überzeugen|to convince
6|v|sich auseinandersetzen|to grapple with
6|v|scheitern|to fail
6|v|betonen|to emphasise
6|v|voraussetzen|to presuppose
6|v|verzichten|to do without
6|v|bewältigen|to cope with
6|a|erheblich|considerable
6|a|angemessen|appropriate
6|a|überflüssig|superfluous
6|a|umstritten|controversial
6|a|gleichzeitig|simultaneously
6|a|ausführlich|detailed
''';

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

  for (final r in rows(_words)) {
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
