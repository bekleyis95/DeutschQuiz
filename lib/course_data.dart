/// The course, unit by unit. Order follows the Goethe-Institut's Deutsch
/// Online A1 course and the University of Bolzano's A1/A2 syllabi. Lessons are
/// written for this app and checked against Grimm Grammar (UT Austin, CC BY).
///
///   # number|level|title|concept|you will be able to|Grimm Grammar page|sources
///   > lesson card title        (following plain lines are its text)
///   | table | row              (first row is the header)
///   * German = English         (_underlined_ = highlight)
///   ? gap sentence|correct,wrong,wrong|English|why
///   ~ sentence to put in order|English
///   ! English to translate|German answer/other accepted answer
///   w theme words
library;

const courseText = '''
# 1|A1.1|Hallo, ich bin …|sein and the pronouns|introduce yourself and others|vi_11|Goethe A1 ch. 1; Bolzano A1.1
> sein = to be
Every person has its own form. There is no pattern here, so learn them as pairs.
| who | sein | English
| ich | bin | I am
| du | bist | you are
| er / sie / es | ist | he / she / it is
| wir | sind | we are
| ihr | seid | you all are
| sie / Sie | sind | they are / you are (formal)
> Three ways to say you
du = one person you know. ihr = several people you know. Sie (capital S) = anyone you'd call Mr or Ms.
* _Bist du_ müde? = Are you tired? (a friend)
* _Seid ihr_ müde? = Are you tired? (friends)
* _Sind Sie_ müde? = Are you tired? (a stranger)
? Ich ___ neu hier.|bin,bist,ist|I'm new here.|ich → bin
? Du ___ sehr nett.|bist,bin,seid|You're very nice.|du → bist
? Das ___ Anna.|ist,bin,sind|This is Anna.|One person or thing → ist
? Wir ___ aus Berlin.|sind,seid,ist|We're from Berlin.|wir → sind
? Ihr ___ zu spät.|seid,sind,bist|You all are too late.|ihr → seid
? Woher ___ Sie, Frau Kaya?|sind,seid,bist|Where are you from, Ms Kaya?|Formal Sie → sind
? ___ bin müde.|Ich,Du,Er|I'm tired.|bin only goes with ich
? Tom und Lea ___ Freunde.|sind,ist,seid|Tom and Lea are friends.|Tom und Lea = they → sind
~ Ich bin heute müde|I am tired today
! I am new|Ich bin neu
! We are here|Wir sind hier
w Name,Mann,Frau,Kind,Freund,neu,müde,hier

# 2|A1.1|Wo wohnst du?|verb endings|say what you do and where you live|v_02|Goethe A1 ch. 1–3; Bolzano A1.1
> Cut off -en, add the ending
wohnen → wohn + ending. This works for almost every verb.
| who | ending | wohnen
| ich | -e | wohne
| du | -st | wohnst
| er / sie / es | -t | wohnt
| wir | -en | wohnen
| ihr | -t | wohnt
| sie / Sie | -en | wohnen
> One present tense
German has no "I am learning". One form covers both.
* Ich _lerne_ Deutsch. = I learn German. / I'm learning German.
* Sie _arbeitet_ heute. = She works today. / She's working today.
> A small extra e
If the stem ends in -t or -d, add an e so you can say it.
* du _arbeitest_, er _arbeitet_ = you work, he works
? Ich ___ in Hamburg.|wohne,wohnst,wohnt|I live in Hamburg.|ich → -e
? Du ___ gut Deutsch.|lernst,lerne,lernt|You're learning German well.|du → -st
? Er ___ aus Italien.|kommt,komme,kommst|He comes from Italy.|er → -t
? Wir ___ Musik.|hören,hört,höre|We're listening to music.|wir → -en
? Lea ___ heute nicht.|arbeitet,arbeite,arbeiten|Lea isn't working today.|Lea = sie → -t, with an extra e after t
? Was ___ ihr?|macht,machen,machst|What are you all doing?|ihr → -t
? ___ Sie Kaffee?|Trinken,Trinkst,Trinkt|Do you drink coffee? (formal)|Formal Sie → -en
? Die Kinder ___ draußen.|spielen,spielt,spielst|The children are playing outside.|Die Kinder = they → -en
~ Er wohnt jetzt in Berlin|He lives in Berlin now
! I live in Berlin|Ich wohne in Berlin
! He is learning German|Er lernt Deutsch
w Stadt,Haus,Schule,Arbeit,kommen,lernen,machen,arbeiten

# 3|A1.1|der, die, das|noun gender|name the things around you|no_02|Goethe A1 ch. 2; Bolzano A1.1
> Every noun has a gender
It belongs to the word, not the thing. Learn "der Tisch", never just "Tisch". All nouns start with a capital.
| | the | example
| masculine | der | der Tisch
| feminine | die | die Lampe
| neuter | das | das Buch
> Endings that give it away
You can't guess most genders, but these endings are reliable.
| ending | gender | example
| -ung, -heit, -keit | die | die Wohnung
| -schaft, -ion, -tät | die | die Freundschaft
| -chen, -lein | das | das Mädchen
| -ling, -ismus | der | der Liebling
> der becomes er
Things are he, she or it, matching their gender.
* Wo ist _der_ Schlüssel? _Er_ ist hier. = Where is the key? It's here.
? ___ Wohnung ist klein.|Die,Der,Das|The flat is small.|-ung is always die
? ___ Mädchen heißt Mia.|Das,Die,Der|The girl is called Mia.|-chen is always das, even for a girl
? ___ Freiheit ist wichtig.|Die,Das,Der|Freedom is important.|-heit is always die
? Wo ist der Schlüssel? ___ ist hier.|Er,Es,Sie|Where is the key? It's here.|der Schlüssel → er
? Die Tasche ist neu. ___ ist schön.|Sie,Er,Es|The bag is new. It's lovely.|die Tasche → sie
? Das Buch ist gut. ___ ist neu.|Es,Er,Sie|The book is good. It's new.|das Buch → es
? ___ Gesellschaft ist groß.|Die,Der,Das|The society is large.|-schaft is always die
? ___ Zeitung liegt hier.|Die,Der,Das|The newspaper is lying here.|-ung is always die
~ Der Tisch ist sehr alt|The table is very old
! The house is big|Das Haus ist groß
! The woman is here|Die Frau ist hier
w Tisch,Stuhl,Buch,Tür,Fenster,Uhr,Tasche,Schlüssel

# 4|A1.1|Ein Apfel, zwei Äpfel|plurals|talk about more than one|no_03|Goethe A1 ch. 2; Bolzano A1.1
> Every plural is die
der, die and das all become die. The noun itself changes too, so learn the plural with the word.
* _der_ Hund → _die_ Hunde = the dog → the dogs
* _das_ Kind → _die_ Kinder = the child → the children
> Five patterns
| pattern | typical for | example
| -e, often umlaut | der words | der Tisch → Tische
| -(e)n | most die words | die Frau → Frauen
| -er, umlaut if possible | short das words | das Haus → Häuser
| no ending | -er, -el, -en | der Lehrer → Lehrer
| -s | foreign words | das Auto → Autos
? Zwei ___, bitte.|Äpfel,Apfels,Apfeln|Two apples, please.|der Apfel: no ending, only an umlaut
? Die ___ spielen.|Kinder,Kinds,Kinden|The children are playing.|das Kind → Kinder
? Hier sind drei ___.|Autos,Auten,Auto|Here are three cars.|Foreign words often take -s
? Die ___ arbeiten hier.|Frauen,Fraus,Fraue|The women work here.|Most die words take -(e)n
? Wir haben zwei ___.|Hunde,Hunds,Hunder|We have two dogs.|der Hund → Hunde
? ___ Bücher sind neu.|Die,Das,Der|The books are new.|Plural is always die
? Die ___ sind alt.|Häuser,Hause,Hausen|The houses are old.|Short das word: -er plus umlaut
? Die Tische ___ groß.|sind,ist,seid|The tables are big.|Several things → sind
~ Die Kinder haben zwei Katzen|The children have two cats
! The dogs are big|Die Hunde sind groß
! two houses|zwei Häuser
w Hund,Katze,Apfel,Auto,Auge,Hand,Vogel,Baum

# 5|A1.1|Kommst du mit?|the verb comes second|ask questions and build sentences|con_06|Goethe A1 ch. 1, 3, 5; Bolzano A1.1
> Position 2 belongs to the verb
Something else may come first, like a time. Then the subject moves behind the verb.
| 1 | 2 | rest
| Ich | spiele | heute Tennis.
| Heute | spiele | ich Tennis.
| Wo | spielst | du heute?
> Yes/no questions start with the verb
* _Spielst_ du heute? = Are you playing today?
* _Hast_ du Zeit? = Do you have time?
> Question words
| German | English
| wer / was | who / what
| wo / woher / wohin | where / from where / to where
| wann / wie / warum | when / how / why
? ___ wohnst du?|Wo,Wer,Was|Where do you live?|wo = where, wer = who
? ___ kommst du? Aus Köln.|Woher,Wohin,Wo|Where are you from? Cologne.|Coming from somewhere → woher
? ___ ist das? Das ist Paul.|Wer,Wo,Wie|Who is that? That's Paul.|A person → wer
? Morgen ___ nach Rom.|fliege ich,ich fliege,fliegen ich|Tomorrow I'm flying to Rome.|Morgen takes place 1, so the verb comes next
? ___ Zeit?|Hast du,Du hast,Haben du|Do you have time?|Yes/no question: verb first
? ___ heißt du?|Wie,Was,Wer|What's your name?|German asks how you are called
? ___ beginnt der Film?|Wann,Wo,Wer|When does the film start?|A time → wann
? Heute ___ zu Hause.|bleiben wir,wir bleiben,bleibt wir|We're staying at home today.|Verb second, then the subject
~ Heute gehe ich ins Kino|Today I am going to the cinema
~ Wann kommst du nach Hause|When are you coming home?
! Where do you live?|Wo wohnst du
! Do you have time?|Hast du Zeit
w heute,morgen,jetzt,oft,Tag,Abend,Woche,gehen

# 6|A1.1|Einen Kaffee, bitte|the accusative|order food and say what you have|cas_03|Goethe A1 ch. 3–4; Bolzano A1.1
> Who does it, what gets it
The doer is nominative. The thing it happens to is accusative. Only the masculine changes: der → den, ein → einen.
| | doer | object
| masculine | der / ein | den / einen
| feminine | die / eine | die / eine
| neuter | das / ein | das / ein
> Verbs that want an object
haben, kaufen, trinken, sehen, möchten, and es gibt (there is).
* _Der_ Kaffee ist heiß. = The coffee is hot. (doer)
* Ich trinke _den_ Kaffee. = I drink the coffee. (object)
* Es gibt hier _einen_ Park. = There is a park here.
? Ich möchte ___ Kaffee.|einen,ein,eine|I'd like a coffee.|der Kaffee as object → einen
? Sie kauft ___ Tisch.|den,der,dem|She's buying the table.|Masculine object: der → den
? Wir haben ___ Katze.|eine,einen,ein|We have a cat.|Feminine doesn't change
? ___ Mann trinkt Tee.|Der,Den,Einen|The man is drinking tea.|He's the one doing it → der
? Siehst du ___ Haus?|das,den,der|Do you see the house?|Neuter doesn't change
? Es gibt hier ___ Bahnhof.|einen,ein,eine|There's a station here.|es gibt + accusative
? Ich esse ___ Apfel.|einen,ein,eine|I'm eating an apple.|der Apfel as object → einen
? Er hat ___ Auto.|ein,einen,eine|He has a car.|das Auto → ein
~ Ich möchte einen Kaffee trinken|I would like to drink a coffee
! I have a dog|Ich habe einen Hund
! I am buying a book|Ich kaufe ein Buch
w Kaffee,Wasser,Brot,Milch,Käse,Fisch,trinken,kaufen

# 7|A1.1|Nein, danke!|nicht and kein|say no and describe what isn't|con_02|Goethe A1 ch. 2–3; Bolzano A1.1
> kein = not a, no
Use kein where you'd have ein, or no article at all. It takes the same endings as ein.
* Ich habe _keinen_ Hund. = I don't have a dog.
* Ich trinke _keine_ Milch. = I don't drink milk.
> nicht = not
Use nicht for everything else: verbs, adjectives, and nouns with der, die, das or mein.
* Ich arbeite heute _nicht_. = I'm not working today.
* Das ist _nicht_ teuer. = That's not expensive.
* Das ist _nicht_ mein Auto. = That's not my car.
> Where does nicht go?
At the end if it negates the whole sentence. Right before an adjective or place if it negates that.
? Ich habe ___ Zeit.|keine,nicht,keinen|I don't have time.|die Zeit without an article → keine
? Das Auto ist ___ neu.|nicht,kein,keine|The car isn't new.|Before an adjective → nicht
? Er hat ___ Bruder.|keinen,kein,nicht|He doesn't have a brother.|der Bruder as object → keinen
? Ich komme heute ___.|nicht,kein,nichts|I'm not coming today.|Negating a verb → nicht
? Das ist ___ mein Schlüssel.|nicht,kein,keinen|That's not my key.|Before mein → nicht
? Wir haben ___ Brot.|kein,nicht,keine|We have no bread.|das Brot without an article → kein
? Sie wohnt ___ in Berlin.|nicht,kein,keine|She doesn't live in Berlin.|Before a place → nicht
? Das ist ___ Katze. Das ist ein Hund!|keine,nicht,kein|That's not a cat. It's a dog!|eine Katze → keine Katze
~ Ich trinke heute keinen Kaffee|I'm not drinking coffee today
! I have no time|Ich habe keine Zeit
! That is not expensive|Das ist nicht teuer
w Geld,Wein,Bier,teuer,billig,kalt,heiß,gut

# 8|A1.1|Ich stehe früh auf|separable verbs|describe your daily routine|v_04|Goethe A1 ch. 7; Bolzano A1.1
> The prefix goes to the end
Verbs like aufstehen split. The verb stays in position 2 and its prefix jumps to the very end.
| infinitive | in a sentence
| aufstehen | Ich stehe um 7 Uhr auf.
| einkaufen | Wir kaufen heute ein.
| anrufen | Rufst du mich an?
> Which prefixes split?
an, auf, aus, ein, mit, vor, zu, ab, fern: they split. be-, ver-, ent-, er-, ge-: they never do.
* Ich _komme_ gern _mit_. = I'd like to come along.
* Ich _verstehe_ dich. = I understand you.
? Ich stehe um sieben Uhr ___.|auf,an,aus|I get up at seven.|aufstehen → steht … auf
? Kommst du ___?|mit,ein,ab|Are you coming along?|mitkommen
? Der Zug kommt um neun ___.|an,auf,mit|The train arrives at nine.|ankommen
? Wir kaufen im Supermarkt ___.|ein,an,aus|We shop at the supermarket.|einkaufen
? Ich ___ dich morgen an.|rufe,anrufe,rufen|I'll call you tomorrow.|The verb part stands alone in position 2
? Er ___ das nicht.|versteht,steht ver,verstehen|He doesn't understand that.|ver- never splits
? Der Film ___ um acht an.|fängt,anfängt,fangen|The film starts at eight.|anfangen → fängt … an
? Abends sehen wir ___.|fern,ein,mit|In the evening we watch TV.|fernsehen → sehen … fern
~ Morgen stehe ich früh auf|Tomorrow I'm getting up early
~ Rufst du mich heute an|Will you call me today?
! I get up at seven|Ich stehe um sieben auf/Ich stehe um sieben Uhr auf
! She is coming along|Sie kommt mit
w aufstehen,anrufen,einladen,verstehen,schlafen,Frühstück,Termin,früh

# 9|A1.2|Kannst du kochen?|modal verbs|say what you can, must and want to do|vm_01|Goethe A1 ch. 6, 12–13; Bolzano A1.1–A1.2
> Modal in place 2, action at the end
The second verb stays in its dictionary form and waits at the very end.
* Ich _kann_ gut _schwimmen_. = I can swim well.
* Wir _müssen_ heute _arbeiten_. = We have to work today.
> The forms
ich and er are identical, with no ending.
| | ich / er | du | wir / sie
| can | kann | kannst | können
| must | muss | musst | müssen
| want to | will | willst | wollen
| may | darf | darfst | dürfen
| should | soll | sollst | sollen
> Watch out for "must not"
* Du _darfst nicht_ rauchen. = You must not smoke.
* Du _musst nicht_ kommen. = You don't have to come.
? Sie ___ gut singen.|kann,können,kannst|She can sing well.|er/sie/es → kann
? Ich ___ morgen arbeiten.|muss,müssen,musst|I have to work tomorrow.|ich → muss
? ___ du ins Kino gehen?|Willst,Will,Wollen|Do you want to go to the cinema?|du → willst
? Hier ___ man nicht parken.|darf,muss,dürfen|You mustn't park here.|Forbidden = nicht dürfen
? Du ___ nicht kommen, wenn du müde bist.|musst,darfst,kann|You don't have to come if you're tired.|No obligation = nicht müssen
? Wir können morgen ___.|kommen,kommt,gekommen|We can come tomorrow.|The second verb stays in the infinitive
? Der Arzt sagt, ich ___ viel trinken.|soll,sollst,sollen|The doctor says I should drink a lot.|Someone else's advice = sollen
? Ihr ___ hier spielen.|könnt,können,kannst|You all can play here.|ihr → könnt
~ Ich muss morgen früh aufstehen|I have to get up early tomorrow
! I can swim|Ich kann schwimmen
! We have to go|Wir müssen gehen
w schwimmen,kochen,tanzen,singen,schreiben,sprechen,helfen,lesen

# 10|A1.2|Mein Zimmer, deine Wohnung|possessives|say what belongs to whom|det_04|Goethe A1 ch. 8–9; Bolzano A1.1–A1.2
> My, your, his, her
| owner | word
| ich | mein
| du | dein
| er / es | sein
| sie (she) | ihr
| wir | unser
| ihr | euer
| sie / Sie | ihr / Ihr
> They end like ein
The owner picks the word. The thing owned picks the ending.
| | doer | object
| der Hund | mein Hund | meinen Hund
| die Tasche | meine Tasche | meine Tasche
| das Auto | mein Auto | mein Auto
| plural | meine Freunde | meine Freunde
? Das ist ___ Mutter.|meine,mein,meinen|That's my mother.|die Mutter → meine
? Ist das ___ Auto, Tom?|dein,deine,sein|Is that your car, Tom?|das Auto → dein
? Paul sucht ___ Schlüssel.|seinen,ihren,sein|Paul is looking for his key.|His = sein, masculine object → seinen
? Anna liebt ___ Hund.|ihren,seinen,ihr|Anna loves her dog.|Her = ihr, masculine object → ihren
? ___ Wohnung ist schön.|Unsere,Unser,Unseren|Our flat is lovely.|die Wohnung → unsere
? Wo sind ___ Schuhe?|meine,mein,meinen|Where are my shoes?|Plural → meine
? Frau Beck, ist das ___ Tasche?|Ihre,ihre,deine|Ms Beck, is this your bag?|Formal your = Ihre, with a capital
? Ich besuche ___ Bruder.|meinen,mein,meine|I'm visiting my brother.|Masculine object → meinen
~ Das ist nicht mein Zimmer|That is not my room
! my sister|meine Schwester
! That is my house|Das ist mein Haus
w Bruder,Schwester,Vater,Mutter,Familie,Zimmer,Küche,Bett

# 11|A1.2|Gestern war …|war and hatte|talk simply about yesterday|vcp_01|Goethe A1 ch. 9; Bolzano A1.1
> The two past forms you need first
For sein and haben, Germans use this short past even when speaking.
| | sein → war | haben → hatte
| ich / er | war | hatte
| du | warst | hattest
| wir / sie | waren | hatten
| ihr | wart | hattet
> Same sentence, new time
* Heute _ist_ es warm. Gestern _war_ es kalt. = Today it's warm. Yesterday it was cold.
* Ich _hatte_ keine Zeit. = I didn't have time.
? Gestern ___ ich krank.|war,bin,warst|I was ill yesterday.|ich → war, no ending
? Wo ___ du am Montag?|warst,war,wart|Where were you on Monday?|du → warst
? Wir ___ viel Spaß.|hatten,hatte,haben gehabt|We had a lot of fun.|wir → hatten
? Das Wetter ___ schön.|war,hatte,waren|The weather was lovely.|To be → war
? Er ___ keine Zeit.|hatte,war,hattest|He didn't have time.|To have → hatte
? Die Kinder ___ müde.|waren,war,hatten|The children were tired.|To be, plural → waren
? ___ ihr im Urlaub?|Wart,Waren,Warst|Were you all on holiday?|ihr → wart
? Als Kind ___ ich eine Katze.|hatte,war,habe|As a child I had a cat.|To have → hatte
~ Gestern war das Wetter schlecht|Yesterday the weather was bad
! I was tired|Ich war müde
! We had no time|Wir hatten keine Zeit
w gestern,Wetter,Regen,Schnee,Sonne,Urlaub,Reise,schön

# 12|A1.2|Für mich, ohne dich|accusative pronouns|talk about me, you and him|pro_03|Goethe A1 ch. 7, 13; Bolzano A1.2
> me, you, him
| doer | object | English
| ich | mich | me
| du | dich | you
| er | ihn | him
| sie | sie | her
| es | es | it
| wir | uns | us
| ihr | euch | you all
> Five prepositions always take it
durch, für, gegen, ohne, um. Memory hook: DOGFU.
* Das ist _für dich_. = That's for you.
* Wir gehen _ohne ihn_. = We're going without him.
* Wir gehen _durch den_ Park. = We walk through the park.
? Ich liebe ___.|dich,du,dir|I love you.|Object → dich
? Das Geschenk ist für ___.|ihn,er,ihm|The present is for him.|für + accusative → ihn
? Kennst du ___?|mich,ich,mir|Do you know me?|Object → mich
? Ohne ___ gehe ich nicht.|sie,ihr,ihnen|I'm not going without her.|ohne + accusative → sie
? Wir gehen durch ___ Wald.|den,dem,der|We walk through the forest.|durch + accusative: der → den
? Der Kaffee ist gut. Ich trinke ___.|ihn,es,er|The coffee is good. I'm drinking it.|der Kaffee → ihn
? Er ist gegen ___ Plan.|den,der,dem|He's against the plan.|gegen + accusative: der → den
? Tante Mia besucht ___.|uns,wir,unser|Aunt Mia is visiting us.|Object → uns
~ Ich habe ein Geschenk für dich|I have a present for you
! I see him|Ich sehe ihn
! That is for me|Das ist für mich
w Geschenk,Geburtstag,Tante,Onkel,Wald,sehen,hören,suchen

# 13|A1.2|Was hast du gemacht?|the Perfekt|tell people what you did|vcp_02|Goethe A1 ch. 14–15; Bolzano A1.2
> haben + participle at the end
This is the normal spoken past. It covers "I did" and "I have done".
* Ich _habe_ Pizza _gegessen_. = I ate pizza.
* Wir _haben_ viel _gelernt_. = We learned a lot.
> Building the participle
| type | pattern | example
| regular | ge- + -t | machen → gemacht
| irregular | ge- + -en | sehen → gesehen
| separable | prefix + ge | einkaufen → eingekauft
| be-, ver-, er- | no ge- | besuchen → besucht
| -ieren | no ge- | studieren → studiert
? Ich habe Fußball ___.|gespielt,spielt,gespielen|I played football.|Regular: ge- + -t
? Was hast du gestern ___?|gemacht,machen,gemachen|What did you do yesterday?|Regular: ge- + -t
? Wir ___ einen Film gesehen.|haben,sind,hat|We saw a film.|wir → haben
? Er hat Kaffee ___.|getrunken,getrinkt,trinken|He drank coffee.|Irregular: trinken → getrunken
? Sie hat uns ___.|besucht,gebesucht,besuchen|She visited us.|be- takes no ge-
? Hast du schon ___?|eingekauft,geeinkauft,einkauft|Have you done the shopping yet?|Separable: ein + ge + kauft
? Ich habe in Wien ___.|studiert,gestudiert,studieren|I studied in Vienna.|-ieren takes no ge-
? Anna ___ das Buch gelesen.|hat,habe,ist|Anna read the book.|Anna = sie → hat
~ Gestern habe ich Pizza gegessen|Yesterday I ate pizza
! I bought a book|Ich habe ein Buch gekauft
! What did you do?|Was hast du gemacht
w essen,spielen,finden,nehmen,vergessen,verlieren,Spiel,Bild

# 14|A1.2|Wir sind gefahren|Perfekt with sein|tell a travel story|vcp_04|Goethe A1 ch. 14; Bolzano A1.2
> Moving or changing? Use sein
Going from A to B, or changing state, takes sein instead of haben.
* Ich _bin_ nach Köln _gefahren_. = I went to Cologne.
* Er _ist_ um acht _aufgestanden_. = He got up at eight.
> The usual suspects
| verb | past
| gehen | ist gegangen
| kommen | ist gekommen
| fahren | ist gefahren
| fliegen | ist geflogen
| bleiben (no movement!) | ist geblieben
| sein | ist gewesen
? Wir ___ nach Berlin gefahren.|sind,haben,ist|We went to Berlin.|Movement from A to B → sein
? Er ___ zu Hause geblieben.|ist,hat,sind|He stayed at home.|bleiben is an exception: sein
? Ich ___ gut geschlafen.|habe,bin,ist|I slept well.|No movement, no change → haben
? Wann bist du ___?|gekommen,gekommt,kommen|When did you come?|kommen → gekommen
? Lea ist nach Rom ___.|geflogen,gefliegt,fliegen|Lea flew to Rome.|fliegen → geflogen
? Ich ___ um sechs aufgestanden.|bin,habe,war|I got up at six.|Lying → standing is a change → sein
? Wir ___ viel gelacht.|haben,sind,hatten|We laughed a lot.|No movement → haben
? Sie ist nach Hause ___.|gegangen,gegeht,gehen|She went home.|gehen → gegangen
~ Letztes Jahr sind wir umgezogen|Last year we moved house
! I went home|Ich bin nach Hause gegangen
! He came yesterday|Er ist gestern gekommen
w fahren,fliegen,laufen,bleiben,Zug,Flugzeug,Schiff,Fahrrad

# 15|A2.1|Mit dem Bus|the dative|say with whom, from where and to whom|cas_07|Goethe A1 ch. 10; Bolzano A2.1
> The third case
It marks the receiver, and it follows certain prepositions.
| | nominative | dative
| masculine | der / ein | dem / einem
| feminine | die / eine | der / einer
| neuter | das / ein | dem / einem
| plural | die | den … -n
> Always dative
aus, bei, mit, nach, seit, von, zu.
* Ich fahre _mit dem_ Bus. = I go by bus.
* Sie wohnt _bei ihrer_ Schwester. = She lives with her sister.
> They melt together
zu dem = zum, zu der = zur, von dem = vom, bei dem = beim.
* Ich gehe _zum_ Arzt. = I'm going to the doctor.
? Ich fahre mit ___ Zug.|dem,den,der|I go by train.|mit + dative: der → dem
? Sie kommt aus ___ Schule.|der,die,dem|She's coming out of school.|aus + dative: die → der
? Ich gehe ___ Arzt.|zum,zur,zu den|I'm going to the doctor.|zu dem = zum
? Er wohnt bei ___ Eltern.|seinen,seine,seiner|He lives with his parents.|bei + dative plural → seinen
? Wir gehen ___ Kirche.|zur,zum,zu die|We're going to church.|zu der = zur
? Seit ___ Woche lerne ich Deutsch.|einer,eine,einem|I've been learning German for a week.|seit + dative: eine → einer
? Ich spiele mit den ___.|Kindern,Kinder,Kindes|I'm playing with the children.|Dative plural adds -n
? Nach ___ Essen gehen wir.|dem,das,den|After the meal we'll go.|nach + dative: das → dem
~ Heute fahre ich mit dem Bus|Today I'm taking the bus
! with my brother|mit meinem Bruder
! I am going to the doctor|Ich gehe zum Arzt/Ich gehe zu dem Arzt
w Arzt,Bahnhof,Kirche,Krankenhaus,Straße,Brücke,Koffer,Monat

# 16|A2.1|Kannst du mir helfen?|dative pronouns and verbs|ask for help and give things|pro_04|Goethe A1 ch. 11, 16; Bolzano A2.1
> to me, to you
| doer | object | dative
| ich | mich | mir
| du | dich | dir
| er / es | ihn / es | ihm
| sie | sie | ihr
| wir | uns | uns
| ihr | euch | euch
| sie / Sie | sie / Sie | ihnen / Ihnen
> Dative verbs
helfen, danken, gefallen, gehören and schmecken go with the dative, though English doesn't show it.
* Kannst du _mir_ helfen? = Can you help me?
* Das Kleid gefällt _ihr_. = She likes the dress.
> Giving something to someone
Receiver = dative, thing = accusative.
* Ich gebe _dir_ _den_ Schlüssel. = I give you the key.
? Kannst du ___ helfen?|mir,mich,ich|Can you help me?|helfen + dative → mir
? Ich danke ___.|dir,dich,du|I thank you.|danken + dative → dir
? Das Buch gehört ___.|ihm,ihn,er|The book belongs to him.|gehören + dative → ihm
? Wie geht es ___, Frau Lang?|Ihnen,Sie,Ihr|How are you, Ms Lang?|wie geht es + dative, formal → Ihnen
? Ich gebe ___ das Geld.|ihr,sie,ihn|I'm giving her the money.|The receiver → dative ihr
? Schmeckt ___ der Kuchen?|euch,ihr,euer|Do you all like the cake?|schmecken + dative → euch
? Ich helfe ___ Frau.|der,die,den|I'm helping the woman.|helfen + dative: die → der
? Er schenkt mir ___ Ring.|einen,einem,ein|He gives me a ring.|The thing stays accusative → einen
~ Ich gebe dir morgen das Buch|I'll give you the book tomorrow
! Can you help me?|Kannst du mir helfen
! I thank you|Ich danke dir/Ich danke Ihnen
w Hilfe,danken,geben,bringen,Kleid,Schuh,Hemd,Hose

# 17|A2.1|Wohin damit?|two-way prepositions|say where things are and where they go|cas_09|Goethe A1 ch. 12, 17
> Nine prepositions, two cases
an, auf, hinter, in, neben, über, unter, vor, zwischen. Ask yourself one question.
| question | case | example
| wohin? (movement to) | accusative | in die Küche
| wo? (location) | dative | in der Küche
> Put or lie?
* Ich lege das Buch _auf den_ Tisch. = I put the book on the table. (wohin?)
* Das Buch liegt _auf dem_ Tisch. = The book is on the table. (wo?)
> Short forms
in dem = im, an dem = am, in das = ins, an das = ans.
? Das Buch liegt auf ___ Tisch.|dem,den,der|The book is on the table.|wo? → dative
? Ich lege das Buch auf ___ Tisch.|den,dem,der|I put the book on the table.|wohin? → accusative
? Wir gehen ___ Kino.|ins,im,in dem|We're going to the cinema.|wohin? → in das = ins
? Wir sind ___ Kino.|im,ins,in das|We're at the cinema.|wo? → in dem = im
? Die Katze schläft unter ___ Bett.|dem,das,den|The cat sleeps under the bed.|wo? → dative
? Häng das Bild an ___ Wand!|die,der,den|Hang the picture on the wall!|wohin? → accusative
? Das Bild hängt an ___ Wand.|der,die,dem|The picture hangs on the wall.|wo? → dative
? Er steht vor ___ Haus.|dem,das,den|He's standing in front of the house.|wo? → dative
~ Die Schlüssel liegen auf dem Tisch|The keys are on the table
! We are going to the cinema|Wir gehen ins Kino/Wir gehen in das Kino
! The cat is under the table|Die Katze ist unter dem Tisch
w Wand,Boden,Dach,Treppe,Garten,Spiegel,Kühlschrank,Lampe

# 18|A2.1|Ich freue mich|reflexive verbs|talk about feelings and routines|pro_03|Bolzano A2.1
> Doing it to yourself
Some verbs need a mirror pronoun. Only er, sie, es and the plural sie get a special one: sich.
| who | pronoun
| ich | mich
| du | dich
| er / sie / es | sich
| wir | uns
| ihr | euch
| sie / Sie | sich
> Often no mirror in English
* Ich _freue mich_. = I'm happy.
* Er _erinnert sich_. = He remembers.
> Learn the preposition with it
| verb | English
| sich freuen auf | look forward to
| sich freuen über | be happy about
| sich interessieren für | be interested in
| sich ärgern über | be annoyed about
? Ich freue ___ auf den Urlaub.|mich,mir,sich|I'm looking forward to the holiday.|ich → mich
? Er interessiert ___ für Musik.|sich,ihn,mich|He's interested in music.|er → sich
? Wir treffen ___ um acht.|uns,sich,euch|We're meeting at eight.|wir → uns
? Freust du dich ___ das Wochenende?|auf,für,mit|Are you looking forward to the weekend?|Something still to come → sich freuen auf
? Sie interessiert sich ___ Kunst.|für,auf,über|She's interested in art.|sich interessieren für
? Ihr müsst ___ beeilen.|euch,sich,ihr|You all have to hurry.|ihr → euch
? Erinnerst du ___ an mich?|dich,dir,sich|Do you remember me?|du → dich
? Ich freue mich ___ dein Geschenk. Danke!|über,auf,für|I'm happy about your present. Thanks!|Something already here → über
~ Wir freuen uns auf den Sommer|We are looking forward to the summer
! I am looking forward to it|Ich freue mich darauf
! We are meeting tomorrow|Wir treffen uns morgen
w sich erinnern,treffen,Sommer,Winter,Freude,glücklich,traurig,wütend

# 19|A2.1|… weil ich müde bin|weil, dass, ob|give reasons and opinions|con_04|Bolzano A2.1
> The verb goes to the end
After weil (because), dass (that) and ob (whether), the verb waits until the end. A comma always comes first.
* Ich bleibe hier, _weil_ ich müde _bin_. = I'm staying here because I'm tired.
* Ich glaube, _dass_ er krank _ist_. = I think that he's ill.
* Ich weiß nicht, _ob_ sie _kommt_. = I don't know whether she's coming.
> If the small clause comes first
The main clause then starts with its verb: verb, comma, verb.
* Weil ich krank _bin_, _bleibe_ ich zu Hause. = Because I'm ill, I'm staying home.
> denn is different
denn also means because, but the word order stays normal.
* Ich bleibe hier, denn ich _bin_ müde. = I'm staying, because I'm tired.
? Ich bleibe zu Hause, ___ ich krank bin.|weil,denn,dass|I'm staying home because I'm ill.|Verb at the end → weil
? Ich bleibe zu Hause, ___ ich bin krank.|denn,weil,dass|I'm staying home because I'm ill.|Normal word order → denn
? Ich glaube, ___ er recht hat.|dass,das,weil|I think that he's right.|that + clause = dass, double s
? Weißt du, ___ der Laden offen ist?|ob,dass,wenn|Do you know whether the shop is open?|whether = ob
? Sie lernt, weil sie eine Prüfung ___.|hat,haben,hatte sie|She's studying because she has an exam.|sie → hat, at the end
? Er sagt, dass er morgen ___.|kommt,kommen,komme|He says that he's coming tomorrow.|er → kommt, at the end
? Weil es regnet, ___ zu Hause.|bleiben wir,wir bleiben,bleibt wir|Because it's raining, we're staying home.|Clause first → then the verb right away
? Ich weiß nicht, wo er ___.|wohnt,wohnen,wohnst|I don't know where he lives.|Question words also send the verb to the end
~ Ich glaube dass er krank ist|I think that he is ill
~ Er kommt nicht weil er arbeitet|He isn't coming because he is working
! I think that he is right|Ich glaube, dass er recht hat
w Meinung,Grund,Antwort,Frage,denken,krank,wichtig,vielleicht

# 20|A2.1|Schneller, höher, weiter|comparing|compare people and things|adj_05|Goethe A1 ch. 18; Bolzano A1.2–A2.1
> -er and am -sten
Never use mehr like English "more". Short words often add an umlaut.
| base | more | most
| schnell | schneller | am schnellsten
| alt | älter | am ältesten
| groß | größer | am größten
> Three to learn by heart
| base | more | most
| gut | besser | am besten
| viel | mehr | am meisten
| gern | lieber | am liebsten
> als or wie?
* Er ist _größer als_ ich. = He's taller than me.
* Er ist _so groß wie_ ich. = He's as tall as me.
? Er ist größer ___ ich.|als,wie,dann|He's taller than me.|Different → -er als
? Er ist so alt ___ ich.|wie,als,denn|He's as old as me.|Same → so … wie
? Mein Auto ist ___ als deins.|schneller,mehr schnell,schnell|My car is faster than yours.|Add -er, never mehr
? Kaffee ist gut, aber Tee ist ___.|besser,guter,mehr gut|Coffee is good, but tea is better.|gut → besser
? Ich trinke ___ Tee als Kaffee.|lieber,gerner,mehr gern|I prefer tea to coffee.|gern → lieber
? Im Sommer ist es am ___.|wärmsten,warmsten,wärmer|It's warmest in summer.|warm → am wärmsten, with an umlaut
? Meine Schwester ist ___ als ich.|älter,alter,mehr alt|My sister is older than me.|alt → älter
? Von allen Städten gefällt mir Wien am ___.|besten,gutesten,besser|Of all cities I like Vienna best.|gut → am besten
~ Mein Bruder ist größer als ich|My brother is taller than me
! better than yesterday|besser als gestern
! He is older than me|Er ist älter als ich
w alt,jung,groß,klein,schnell,langsam,stark,schwach

# 21|A2.1|Der rote Mantel|adjective endings|describe things properly|adj_03|Bolzano A1.2–A2.1
> After der, die, das: -e or -en
The article already shows the case, so the ending is lazy: -e in these five spots, -en everywhere else.
| | doer | object
| masculine | der rote Mantel | den roten Mantel
| feminine | die rote Tasche | die rote Tasche
| neuter | das rote Kleid | das rote Kleid
| plural | die roten Schuhe | die roten Schuhe
> After ein: show the gender
ein doesn't say if it's der or das, so the adjective does.
| | doer | object
| masculine | ein roter Mantel | einen roten Mantel
| feminine | eine rote Tasche | eine rote Tasche
| neuter | ein rotes Kleid | ein rotes Kleid
> Dative is always -en
* mit dem _neuen_ Auto = with the new car
* in einer _kleinen_ Stadt = in a small town
? Der ___ Mann wohnt hier.|alte,alter,alten|The old man lives here.|After der as doer → -e
? Das ist ein ___ Haus.|großes,große,großer|That's a big house.|ein + das word → -es
? Ich kaufe den ___ Tisch.|kleinen,kleine,kleiner|I'm buying the small table.|Masculine object → -en
? Ein ___ Hund spielt im Garten.|junger,junge,junges|A young dog is playing in the garden.|ein + der word → -er
? Sie hat eine ___ Tasche.|neue,neuen,neues|She has a new bag.|eine → -e
? Wir fahren mit dem ___ Auto.|neuen,neue,neues|We're taking the new car.|Dative → always -en
? Die ___ Schuhe gefallen mir.|roten,rote,roter|I like the red shoes.|die in the plural → -en
? Ich möchte einen ___ Kaffee.|heißen,heißer,heiße|I'd like a hot coffee.|Masculine object → -en
~ Ich möchte einen neuen Computer kaufen|I want to buy a new computer
! a big dog|ein großer Hund
! the new car|das neue Auto
w Farbe,süß,sauer,sauber,schmutzig,leicht,schwer,Preis

# 22|A2.2|Als ich klein war|simple past|follow and tell stories|vsp_02|Bolzano A2.1–A2.2
> The storytelling past
In writing, Germans use the Präteritum. In speech, you mainly need it for war, hatte and the modals.
| | regular: -te | irregular: vowel change
| ich / er | machte | ging
| du | machtest | gingst
| wir / sie | machten | gingen
> Modals lose their dots
| now | past
| ich kann | ich konnte
| ich muss | ich musste
| ich will | ich wollte
| ich darf | ich durfte
> als or wenn for "when"?
als = once, or one period in the past. wenn = every time, or now and in future.
* _Als_ ich klein war, … = When I was little, …
* _Wenn_ ich Zeit habe, … = When I have time, …
? Als Kind ___ ich nicht schwimmen.|konnte,könnte,kann|As a child I couldn't swim.|können → konnte, no umlaut
? Wir ___ früh aufstehen.|mussten,müssten,musste|We had to get up early.|müssen → mussten
? Er ___ die Tür.|öffnete,öffnet hat,geöffnet|He opened the door.|Regular: stem + -te
? Sie ___ nach Hause.|ging,gehte,gang|She went home.|gehen → ging
? ___ ich zehn war, hatte ich einen Hund.|Als,Wenn,Wann|When I was ten, I had a dog.|One period in the past → als
? ___ ich müde bin, trinke ich Kaffee.|Wenn,Als,Wann|When I'm tired, I drink coffee.|Every time → wenn
? Ich ___ dich anrufen.|wollte,will hat,wölte|I wanted to call you.|wollen → wollte
? Es ___ einmal ein König.|war,ist,hatte|Once upon a time there was a king.|sein → war
~ Als ich ankam war niemand da|When I arrived, nobody was there
! I could not come|Ich konnte nicht kommen
! When I was a child|Als ich ein Kind war/Als ich Kind war
w Traum,Geist,Schatz,Feuer,Insel,Berg,Dorf,Himmel

# 23|A2.2|Wenn das Wetter schön ist|wenn and conditions|make plans that depend on something|con_04|Bolzano A2.2
> wenn = if and whenever
It sends the verb to the end, just like weil.
* _Wenn_ es _regnet_, bleiben wir hier. = If it rains, we stay here.
* Ich komme, _wenn_ ich Zeit _habe_. = I'll come if I have time.
> wenn first? Verb next
| wenn part | main part
| Wenn ich Zeit habe, | komme ich.
| Wenn du willst, | (dann) gehen wir.
> wenn or ob?
Test: can you say "whether"? Then it's ob.
* Ich frage, _ob_ er kommt. = I'm asking if/whether he's coming.
? ___ es regnet, nehmen wir den Bus.|Wenn,Ob,Als|If it rains, we'll take the bus.|A condition → wenn
? Ich frage ihn, ___ er Hunger hat.|ob,wenn,als|I'll ask him if he's hungry.|You can say whether → ob
? Wenn ich Zeit habe, ___ dich.|besuche ich,ich besuche,besuchen ich|If I have time, I'll visit you.|After the clause, the verb comes first
? Ich komme, wenn ich ___.|kann,können,kann ich|I'll come if I can.|wenn sends the verb to the end
? Wenn du willst, ___ wir ins Kino.|gehen,geht,wir gehen|If you want, we'll go to the cinema.|wir → gehen
? Ruf mich an, wenn du Hilfe ___.|brauchst,brauchen,brauche|Call me if you need help.|du → brauchst, at the end
? Wenn das Wetter schön ___, grillen wir.|ist,sein,sind|If the weather's nice, we'll barbecue.|das Wetter → ist, at the end
? Weißt du, ___ morgen Schule ist?|ob,wenn,dass|Do you know if there's school tomorrow?|You can say whether → ob
~ Wenn ich Zeit habe rufe ich an|When I have time, I'll call
! if you want|wenn du willst/wenn Sie wollen/wenn ihr wollt
! if it rains|wenn es regnet
w möglich,plötzlich,überall,manchmal,draußen,versuchen,entscheiden,Ziel

# 24|A2.2|Ich warte auf dich|verbs with prepositions|talk about interests, thoughts and plans|cas_01|Bolzano A2.1–A2.2
> The verb picks the preposition
You can't translate it from English, so learn verb, preposition and case as one block.
| verb | English
| warten auf + acc. | wait for
| denken an + acc. | think of
| sprechen über + acc. | talk about
| träumen von + dat. | dream of
| Angst haben vor + dat. | be afraid of
> Asking about things: wo(r)-
Use wo + preposition for things, and add an r before a vowel. For people, use preposition + wen or wem.
* _Worauf_ wartest du? Auf den Bus. = What are you waiting for? The bus.
* _Auf wen_ wartest du? Auf Lea. = Who are you waiting for? Lea.
> about it, for it: da(r)-
* Ich denke _daran_. = I'm thinking of it.
? Ich warte ___ den Bus.|auf,für,an|I'm waiting for the bus.|warten auf
? Er denkt oft ___ seine Mutter.|an,über,auf|He often thinks of his mother.|denken an
? Wir sprechen ___ den Film.|über,an,für|We're talking about the film.|sprechen über
? Sie hat Angst ___ Hunden.|vor,von,für|She's afraid of dogs.|Angst haben vor
? ___ wartest du? Auf den Zug.|Worauf,Wofür,Auf was für|What are you waiting for? The train.|A thing: wo + r + auf
? ___ denkst du? An Paul.|An wen,Woran,Wen an|Who are you thinking of? Paul.|A person: preposition + wen
? Ich träume ___ einem Haus am Meer.|von,über,an|I dream of a house by the sea.|träumen von
? ___ sprecht ihr? Über Musik.|Worüber,Über wen,Wofür|What are you talking about? Music.|A thing: wo + r + über
~ Worauf wartest du denn noch|What are you still waiting for?
! I am waiting for you|Ich warte auf dich/Ich warte auf euch/Ich warte auf Sie
! I am thinking of you|Ich denke an dich
w warten,träumen,Angst,Hoffnung,Zukunft,Gefahr,Schlange,mutig

# 25|A2.2|Um Deutsch zu lernen|um … zu and damit|explain your goals|con_04|Bolzano A2.2
> In order to
um goes at the start of the clause, zu + verb at the end.
* Ich spare, _um_ ein Auto _zu kaufen_. = I'm saving to buy a car.
* Sie steht früh auf, _um_ den Zug _zu erreichen_. = She gets up early to catch the train.
> Two different people? damit
um … zu only works if both halves share the same person.
* Ich spreche laut, _damit_ du mich hörst. = I speak loudly so that you can hear me.
> Where zu goes
Separable verbs swallow it: einkaufen → um ein_zu_kaufen.
? Ich lerne Deutsch, ___ in Wien zu arbeiten.|um,damit,für|I'm learning German to work in Vienna.|Same person + zu → um
? Ich helfe dir, ___ du schneller fertig bist.|damit,um,ohne|I'm helping you so that you finish faster.|Two people → damit
? Sie spart, um eine Reise ___.|zu machen,machen,macht|She's saving to go on a trip.|um … zu + infinitive
? Er geht in die Stadt, um ___.|einzukaufen,zu einkaufen,einkaufen|He's going to town to shop.|Separable: ein + zu + kaufen
? Wir beeilen uns, um den Zug ___ erreichen.|zu,um,für|We're hurrying to catch the train.|um … zu
? Mach das Licht aus, ___ das Baby schläft.|damit,um,dass du|Turn off the light so that the baby sleeps.|Two people → damit
? Ich rufe an, um einen Termin ___.|zu machen,machen zu,mache|I'm calling to make an appointment.|zu comes right before the verb
? Ich trage eine Brille, um besser ___.|zu sehen,sehen,sehe|I wear glasses to see better.|zu + infinitive
~ Ich lerne um die Prüfung zu bestehen|I'm studying to pass the exam
! to buy a car (in order to)|um ein Auto zu kaufen
w Prüfung,Ergebnis,Beruf,Bewerbung,Gehalt,Erfahrung,erklären,versprechen

# 26|A2.2|Das Haus wird gebaut|the passive|say what is done, not who does it|vi_14|Bolzano A2.2
> werden + participle
Use it when the action matters more than the person.
| | active | passive
| now | Man baut das Haus. | Das Haus wird gebaut.
| past | Man baute das Haus. | Das Haus wurde gebaut.
> werden, now and then
| | now | past
| ich | werde | wurde
| du | wirst | wurdest
| er / sie / es | wird | wurde
| wir / sie | werden | wurden
> Who did it? von
* Das Buch wurde _von_ einer Frau geschrieben. = The book was written by a woman.
? Das Auto ___ repariert.|wird,ist,hat|The car is being repaired.|Passive = werden + participle
? Die Briefe ___ heute geschrieben.|werden,wird,sind|The letters are being written today.|Plural → werden
? Das Haus ___ 1950 gebaut.|wurde,wird,war|The house was built in 1950.|Past passive → wurde
? Hier wird Deutsch ___.|gesprochen,sprechen,spricht|German is spoken here.|Participle at the end
? Das Buch wurde ___ einer Frau geschrieben.|von,für,bei|The book was written by a woman.|by = von + dative
? Die Fenster ___ gestern geputzt.|wurden,werden,wurde|The windows were cleaned yesterday.|Past, plural → wurden
? Der Kuchen wird ___.|gegessen,essen,geesst|The cake is being eaten.|essen → gegessen
? Ich ___ oft gefragt.|werde,wird,bin|I'm often asked.|ich → werde
~ Das Auto wird morgen repariert|The car will be repaired tomorrow
! The house is being built|Das Haus wird gebaut
w reparieren,öffnen,schließen,stehlen,Unfall,Gericht,Firma,Müll

# 27|A2.2|Der Mann, der …|relative clauses|describe which one you mean|pro_05|Bolzano A2.1–A2.2
> Glue two sentences together
The little word matches the noun's gender. The verb goes to the end, with commas around it.
* Das ist der Mann. Er wohnt hier. → Das ist der Mann, _der_ hier _wohnt_. = That's the man who lives here.
> Its case comes from its job
| | doer | object | dative
| masculine | der | den | dem
| feminine | die | die | der
| neuter | das | das | dem
| plural | die | die | denen
> Test it
* Der Film, _den_ ich _sehe_ … (I see him → den) = The film I'm watching …
* Die Frau, _der_ ich _helfe_ … (helfen + dative → der) = The woman I'm helping …
? Das ist der Mann, ___ hier arbeitet.|der,den,dem|That's the man who works here.|He does it → der
? Der Film, ___ ich gesehen habe, war gut.|den,der,dem|The film that I saw was good.|I saw it: object → den
? Die Frau, ___ dort steht, ist meine Lehrerin.|die,der,den|The woman standing there is my teacher.|She does it → die
? Das ist das Buch, ___ ich suche.|das,dem,den|That's the book I'm looking for.|das Buch as object → das
? Der Freund, ___ ich helfe, heißt Tim.|dem,den,der|The friend I'm helping is called Tim.|helfen + dative → dem
? Die Kinder, ___ hier spielen, sind laut.|die,denen,der|The children playing here are loud.|Plural doer → die
? Die Leute, mit ___ ich arbeite, sind nett.|denen,die,den|The people I work with are nice.|mit + dative plural → denen
? Kennst du jemanden, der Deutsch ___?|spricht,sprechen,sprecht|Do you know someone who speaks German?|der → spricht, at the end
~ Das ist der Mann der hier wohnt|That is the man who lives here
! the man who lives here|der Mann, der hier wohnt
w Nachbar,Gast,Lehrer,Kunde,Chef,Richter,berühmt,höflich

# 28|A2.2|Trotz des Regens|the genitive|link things and give formal reasons|cas_08|Goethe A1 ch. 9; Bolzano A2.1–A2.2
> of the
The genitive shows belonging. der and das nouns also add -s or -es.
| | the | a
| masculine | des Mannes | eines Mannes
| feminine | der Frau | einer Frau
| neuter | des Kindes | eines Kindes
| plural | der Kinder | meiner Kinder
> Names just add -s
No apostrophe, unlike English.
* _Annas_ Auto = Anna's car
> Formal prepositions
wegen (because of), trotz (despite), während (during). In speech you'll often hear von + dative instead.
* _Wegen des_ Regens bleiben wir hier. = Because of the rain we're staying here.
? Das ist das Auto ___ Mannes.|des,der,dem|That's the man's car.|Masculine genitive → des … -es
? Die Farbe ___ Tasche ist schön.|der,des,die|The colour of the bag is lovely.|Feminine genitive → der
? ___ Bruder wohnt in Köln.|Annas,Anna's,Annas'|Anna's brother lives in Cologne.|Names add -s without an apostrophe
? Wegen ___ Wetters bleiben wir hier.|des,dem,das|We're staying here because of the weather.|wegen + genitive → des
? Trotz ___ Regens gehen wir raus.|des,der,den|We're going out despite the rain.|trotz + genitive → des
? Am Ende ___ Woche fahre ich weg.|der,des,die|At the end of the week I'm going away.|Feminine genitive → der
? Das Haus meiner ___ ist alt.|Eltern,Elterns,Elternen|My parents' house is old.|Plural nouns don't add -s
? Während ___ Sommers arbeite ich viel.|des,dem,der|During the summer I work a lot.|während + genitive → des
~ Das ist das Haus meiner Eltern|That is my parents' house
! Anna's car|Annas Auto/das Auto von Anna
! the end of the week|das Ende der Woche
w Vertrag,Miete,Umwelt,Verkehr,Erinnerung,Unterschied,Beispiel,Möglichkeit
''';
