/// The course, unit by unit. Order follows the Goethe-Institut's Deutsch
/// Online A1 course and the University of Bolzano's A1 to B1 syllabi. Lessons are
/// written for this app, with Grimm Grammar (UT Austin, CC BY) as reference.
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

# 29|B1.1|Könntest du mir helfen?|polite requests and advice|ask politely and give advice|vsub_02|Bolzano B1.1a
> Softer than können
Take the past form and add an umlaut. That turns a demand into a polite question. sollte keeps its o.
| now | past | polite / careful
| ich kann | ich konnte | ich könnte
| ich muss | ich musste | ich müsste
| ich darf | ich durfte | ich dürfte
| ich soll | ich sollte | ich sollte
> würde + infinitive
Use it for wishes and polite requests with every other verb.
* _Könnten Sie_ das bitte wiederholen? = Could you repeat that, please?
* _Würdest du_ das Fenster öffnen? = Would you open the window?
> Giving advice
* Du _solltest_ mehr schlafen. = You should sleep more.
* An deiner Stelle _würde_ ich warten. = If I were you, I'd wait.
? ___ Sie mir bitte helfen?|Könnten,Konnten,Gekonnt|Could you help me, please?|Polite request → könnten, with an umlaut
? Du ___ zum Arzt gehen.|solltest,sölltest,sollst du|You should see a doctor.|Advice → solltest, never an umlaut
? An deiner Stelle ___ ich das nicht machen.|würde,wurde,werde|If I were you, I wouldn't do that.|would → würde, with an umlaut
? ___ du kurz warten?|Würdest,Wurdest,Wirst|Would you wait a moment?|Polite request → würdest
? Wir ___ morgen ins Museum gehen.|könnten,konnten,gekonnt|We could go to the museum tomorrow.|A suggestion → könnten. konnten would be the past
? ___ ich Sie etwas fragen?|Dürfte,Durfte,Dürfe|Might I ask you something?|Very polite → dürfte
? Eigentlich ___ ich jetzt lernen.|müsste,musste,gemusst|I really ought to be studying now.|Should, but maybe won't → müsste
? Ich würde gern nach Wien ___.|reisen,reise,gereist|I'd like to travel to Vienna.|würde + infinitive at the end
~ Könnten Sie mir bitte das Salz geben|Could you pass me the salt, please?
! You should sleep more|Du solltest mehr schlafen/Sie sollten mehr schlafen/Ihr solltet mehr schlafen
! Could you help me?|Könntest du mir helfen/Könnten Sie mir helfen/Könntet ihr mir helfen
w Vorschlag,empfehlen,bitten,stören,fragen,antworten,Gespräch,Regel

# 30|B1.1|Wenn ich reich wäre|unreal conditions|dream about what could be|vsub_02|Bolzano B1.1a
> Not real, just imagined
haben and sein have their own forms. For other verbs, use würde + infinitive.
| | sein | haben | others
| ich / er | wäre | hätte | würde
| du | wärst | hättest | würdest
| wir / sie | wären | hätten | würden
| ihr | wärt | hättet | würdet
> Both halves change
The wenn part still sends its verb to the end.
* Wenn ich Zeit _hätte_, _würde_ ich kommen. = If I had time, I would come.
* Wenn ich du _wäre_, _würde_ ich warten. = If I were you, I would wait.
> Real or not?
* Wenn ich Zeit _habe_, komme ich. = If I have time, I'll come. (possible)
* Wenn ich Zeit _hätte_, … = If I had time, … (but I don't)
? Wenn ich reich ___, würde ich weniger arbeiten.|wäre,war,bin|If I were rich, I'd work less.|Imagined → wäre
? Wenn wir ein Auto ___, würden wir ans Meer fahren.|hätten,hatten,haben|If we had a car, we'd drive to the sea.|Imagined → hätten, with an umlaut
? Wenn du hier wärst, ___ ich glücklich.|wäre,war,bin|If you were here, I'd be happy.|The main part is imagined too → wäre
? Was ___ du mit einer Million Euro machen?|würdest,wirst,wurdest|What would you do with a million euros?|would → würdest
? Ich ___ gern mehr Zeit.|hätte,hatte,habe|I'd like to have more time.|A wish → hätte gern
? Wenn es nicht regnen ___, würden wir grillen.|würde,wurde,wird|If it weren't raining, we'd have a barbecue.|Imagined → würde
? Wenn das Wetter morgen schön ___, gehen wir schwimmen.|ist,wäre,war|If the weather is nice tomorrow, we'll go swimming.|Really possible → normal present
? Wenn ihr mehr üben würdet, ___ ihr besser.|wärt,wart,seid|If you all practised more, you'd be better.|Imagined, ihr → wärt
~ Wenn ich Zeit hätte würde ich kommen|If I had time, I would come
! If I had time|wenn ich Zeit hätte
! I would be happy|Ich wäre glücklich/Ich würde glücklich sein
w reich,arm,Schicksal,Freiheit,reisen,gewinnen,genießen,zufrieden

# 31|B1.1|Ich versuche, zu lernen|infinitive with zu|talk about plans, tries and habits|vinf_01|Bolzano B1.1a
> The second verb gets zu
After most verbs, the second verb waits at the end with zu in front.
* Ich versuche, mehr _zu schlafen_. = I'm trying to sleep more.
* Es ist schön, dich _zu sehen_. = It's nice to see you.
> What triggers it
| trigger | example
| versuchen, anfangen, aufhören | Ich fange an, zu kochen.
| vergessen, vorhaben, hoffen | Ich habe vor, zu kommen.
| Lust, Zeit, Angst haben | Hast du Lust, zu tanzen?
| es ist schön, wichtig, schwer | Es ist wichtig, zu üben.
> When there is no zu
Modals and würde never take it. Neither do gehen, sehen, hören and lassen.
* Ich _muss_ heute _arbeiten_. = I have to work today.
* Wir _gehen_ morgen _schwimmen_. = We're going swimming tomorrow.
> Separable verbs hide it
* Ich vergesse immer, dich _anzurufen_. = I always forget to call you.
? Hast du Lust, ins Kino ___?|zu gehen,gehen,gehst|Do you feel like going to the cinema?|Lust haben → zu + infinitive
? Ich muss heute lange ___.|arbeiten,zu arbeiten,gearbeitet|I have to work late today.|After a modal there is no zu
? Vergiss nicht, mich ___!|anzurufen,zu anrufen,anrufen zu|Don't forget to call me!|Separable: an + zu + rufen
? Es ist wichtig, genug ___.|zu trinken,trinken,trinkt|It's important to drink enough.|es ist wichtig → zu + infinitive
? Wir gehen am Samstag ___.|tanzen,zu tanzen,getanzt|We're going dancing on Saturday.|After gehen there is no zu
? Er hat aufgehört ___.|zu rauchen,rauchen,geraucht|He has stopped smoking.|aufhören → zu + infinitive
? Ich habe keine Zeit, das jetzt ___.|zu erklären,erklären,erzuklären|I have no time to explain that now.|erklären doesn't split, so zu stays in front
? Sie hofft, bald eine Wohnung ___.|zu finden,finden,findet|She hopes to find a flat soon.|hoffen → zu + infinitive
~ Ich versuche jeden Tag Deutsch zu lernen|I try to learn German every day
! It is important to practise|Es ist wichtig, zu üben
! I am trying to sleep|Ich versuche, zu schlafen
w Gewohnheit,sich gewöhnen,vermeiden,verbessern,erreichen,Geduld,schwierig,stolz

# 32|B1.1|Deshalb, darum, trotzdem|linking sentences|show causes and contrasts|con_06|Bolzano B1.1a, B1.2b
> These count as position 1
So the verb comes straight after them, then the subject.
| 1 | 2 | rest
| Deshalb | bleibe | ich zu Hause.
| Trotzdem | gehe | ich raus.
> Expected or surprising?
| word | use it for
| deshalb, darum, deswegen | the logical result
| trotzdem | the opposite of what you'd expect
* Es regnet. _Deshalb_ bleibe ich hier. = It's raining, so I'm staying here.
* Es regnet. _Trotzdem_ gehe ich raus. = It's raining. I'm going out anyway.
> weil gives the cause, deshalb the result
* Ich schlafe, _weil_ ich müde bin. = I'm sleeping because I'm tired.
* Ich bin müde, _deshalb_ schlafe ich. = I'm tired, so I'm sleeping.
? Ich bin krank. ___ bleibe ich im Bett.|Deshalb,Trotzdem,Weil|I'm ill. That's why I'm staying in bed.|The logical result → deshalb
? Es ist kalt. ___ trägt er keine Jacke.|Trotzdem,Deshalb,Darum|It's cold. He's not wearing a jacket anyway.|Unexpected → trotzdem
? Der Zug war voll, deshalb ___ den Bus.|nehmen wir,wir nehmen,wir den nehmen|The train was full, so we're taking the bus.|deshalb is position 1, so the verb is next
? Sie lernt viel, ___ sie die Prüfung bestehen will.|weil,deshalb,trotzdem|She studies a lot because she wants to pass the exam.|Verb at the end → weil
? Er hatte wenig Zeit. Trotzdem ___ mir geholfen.|hat er,er hat,er|He had little time. He helped me anyway.|trotzdem is position 1, so the verb is next
? Das Essen war schlecht, ___ gehen wir nie wieder hin.|darum,weil,trotzdem|The food was bad, so we're never going back.|The logical result, verb second → darum
? Ich habe Angst vor Hunden. ___ habe ich eine Katze.|Deswegen,Trotzdem,Denn|I'm afraid of dogs. That's why I have a cat.|The logical result → deswegen
? Ich war müde, ___ bin ich früh ins Bett gegangen.|deshalb,weil,denn|I was tired, so I went to bed early.|Followed directly by the verb → deshalb
~ Deshalb lerne ich jeden Tag Deutsch|That is why I learn German every day
! That is why I am tired|Deshalb bin ich müde/Darum bin ich müde/Deswegen bin ich müde
! I am going anyway|Ich gehe trotzdem/Trotzdem gehe ich
w trotzdem,Ursache,Auswirkung,Lösung,Streit,verzeihen,ablehnen,ehrlich

# 33|B1.1|Obwohl es regnet|obwohl, während, bevor|connect events and contradictions|con_04|Bolzano B1.1a–B1.1b
> Three more verb-kickers
Like weil, they send the verb to the end.
| word | English
| obwohl | although
| während | while
| bevor | before
| bis | until
* _Obwohl_ es _regnet_, gehen wir raus. = Although it's raining, we're going out.
* Ruf an, _bevor_ du _kommst_. = Call before you come.
> obwohl or trotzdem?
Same idea, different word order.
* _Obwohl_ ich müde _bin_, lese ich. = Although I'm tired, I'm reading.
* Ich bin müde. _Trotzdem lese_ ich. = I'm tired. I'm reading anyway.
> vor or bevor?
vor goes with a noun, bevor with a whole clause.
* _vor_ dem Essen / _bevor_ wir essen = before the meal / before we eat
? ___ er krank ist, geht er zur Arbeit.|Obwohl,Trotzdem,Weil|Although he's ill, he's going to work.|Contradiction, verb at the end → obwohl
? Wasch dir die Hände, ___ du isst.|bevor,vor,während|Wash your hands before you eat.|Before a whole clause → bevor
? ___ ich koche, höre ich Musik.|Während,Bevor,Obwohl|While I'm cooking, I listen to music.|At the same time → während
? Warte hier, ___ ich zurückkomme.|bis,bevor,während|Wait here until I come back.|until → bis
? Obwohl sie wenig Geld ___, reist sie viel.|hat,haben,hat sie|Although she has little money, she travels a lot.|sie → hat, at the end
? ___ dem Schlafen lese ich.|Vor,Bevor,Während|Before going to sleep I read.|Before a noun → vor + dative
? Es ist spät. ___ bleibe ich noch.|Trotzdem,Obwohl,Während|It's late. I'm staying a bit longer anyway.|The verb comes right after → trotzdem
? Bevor wir gehen, ___ die Fenster.|schließe ich,ich schließe,schließen ich|Before we leave, I'll close the windows.|Clause first → then the verb right away
~ Obwohl er müde ist arbeitet er|Although he is tired, he is working
! before we eat|bevor wir essen
! although it is raining|obwohl es regnet
w pünktlich,spät,bald,endlich,inzwischen,feiern,Hochzeit,Überraschung

# 34|B1.1|Gib es mir!|two objects|say who gives what to whom|pro_04|Bolzano B1.1b
> Two nouns: person first
The receiver (dative) stands before the thing (accusative).
* Ich gebe _dem Mann_ _das Buch_. = I give the man the book.
> One pronoun: pronoun first
Short words want to be near the verb.
* Ich gebe _es_ dem Mann. = I give it to the man.
* Ich gebe _ihm_ das Buch. = I give him the book.
> Two pronouns: thing first
Now it flips: accusative, then dative.
| objects | order | example
| two nouns | person, thing | Ich gebe dem Mann das Buch.
| one pronoun | pronoun first | Ich gebe es dem Mann.
| two pronouns | thing, person | Ich gebe es ihm.
? Ich zeige ___ mein Zimmer.|dir,dich,du|I'll show you my room.|The receiver → dative dir
? Kannst du ___ geben?|es mir,mir es,es mich|Can you give it to me?|Two pronouns: thing first, then person
? Er schenkt ___ Blumen.|seiner Frau,seine Frau,seinen Frau|He gives his wife flowers.|The receiver → dative seiner Frau
? Den Schlüssel? Ich bringe ___ morgen.|ihn dir,dir ihn,dich ihm|The key? I'll bring it to you tomorrow.|der Schlüssel → ihn, before dir
? Wir erklären ___ die Regel.|den Kindern,die Kinder,den Kinder|We explain the rule to the children.|Receiver in the dative plural → den Kindern
? Sie hat ___ die Wahrheit gesagt.|uns,wir,unser|She told us the truth.|The receiver → uns
? Die Fotos? Ich schicke ___.|sie euch,euch sie,ihr euch|The photos? I'll send them to you all.|Two pronouns: thing first
? Er kauft ___ ein Eis.|dem Mädchen,das Mädchen,der Mädchen|He buys the girl an ice cream.|The receiver → das Mädchen becomes dem Mädchen
~ Ich gebe dem Kind einen Apfel|I give the child an apple
! I will give it to you|Ich gebe es dir/Ich gebe es Ihnen/Ich gebe es euch
! He shows me the house|Er zeigt mir das Haus
w Brief,Karte,Angebot,Rechnung,bezahlen,Geheimnis,Lüge,lügen

# 35|B1.1|Alles, was ich brauche|relative clauses with was and wo|describe places, things and ideas|pro_05|Bolzano B1.1b
> was after vague words
After alles, etwas, nichts, das and vieles, use was instead of das.
* _Alles, was_ er sagt, stimmt. = Everything he says is true.
* Es gibt _nichts, was_ mir gefällt. = There's nothing I like.
> was for a whole sentence
* Er kommt nicht, _was_ ich schade finde. = He isn't coming, which I find a pity.
> wo for places
* Die Stadt, _wo_ ich wohne, ist klein. = The town where I live is small.
* Die Stadt, _in der_ ich wohne, ist klein. = The town in which I live is small.
> A clause in the middle
The verb closes it, then the main sentence carries on.
* Der Film, den ich gestern _gesehen habe_, war toll. = The film I saw yesterday was great.
? Das ist alles, ___ ich weiß.|was,das,dass|That's everything I know.|After alles → was
? Der Ort, ___ ich geboren bin, liegt am Meer.|wo,was,wer|The place where I was born is by the sea.|A place → wo
? Sie hat gewonnen, ___ mich sehr freut.|was,das,die|She won, which makes me very happy.|It refers to the whole sentence → was
? Das Haus, ___ dort steht, ist alt.|das,was,wo|The house standing there is old.|A real noun, das Haus → das
? Es gibt etwas, ___ ich dir sagen muss.|was,dass,wo|There's something I have to tell you.|After etwas → was
? Das Restaurant, ___ wir gegessen haben, war teuer.|in dem,in das,was|The restaurant we ate in was expensive.|wo? → in + dative: das becomes dem
? Der Mann, den ich gestern ___, ist Arzt.|getroffen habe,habe getroffen,treffe ich|The man I met yesterday is a doctor.|The conjugated verb goes last
? Ich habe nichts gefunden, ___ mir gefällt.|was,das,den|I found nothing that I like.|After nichts → was
~ Das ist alles was ich brauche|That is all I need
! the town where I live|die Stadt, wo ich wohne/die Stadt, in der ich wohne
! everything I know|alles, was ich weiß
w Strand,Meer,Fluss,Gegend,Umgebung,entdecken,Eindruck,fremd

# 36|B1.1|Während des langen Winters|adjectives in the genitive|use während, wegen and trotz with adjectives|adj_01|Bolzano B1.1b, B1.2a
> Good news: after an article it is always -en
| | article | example
| masculine | des / eines | des langen Winters
| feminine | der / einer | einer guten Freundin
| neuter | des / eines | des kleinen Kindes
| plural | der / meiner | meiner alten Freunde
> The usual triggers
* _Während der_ langen Reise habe ich geschlafen. = During the long journey I slept.
* _Wegen des_ schlechten Wetters bleiben wir hier. = Because of the bad weather we're staying here.
* _Trotz der_ hohen Kosten kaufen wir es. = Despite the high costs we're buying it.
> während has two lives
With a noun it means during. With a clause it means while.
* _während des Essens_ / _während wir essen_ = during the meal / while we eat
? Während des ___ Winters bleiben wir zu Hause.|langen,lange,langes|During the long winter we stay at home.|Genitive after an article → -en
? Wegen ___ schlechten Wetters fällt das Spiel aus.|des,dem,der|Because of the bad weather the game is cancelled.|das Wetter in the genitive → des
? Das ist das Auto meiner ___ Schwester.|älteren,ältere,älterer|That's my older sister's car.|Genitive after an article → -en
? Trotz ___ langen Reise ist sie wach.|der,des,die|Despite the long journey she's awake.|die Reise in the genitive → der
? Der Preis eines ___ Autos ist hoch.|neuen,neues,neue|The price of a new car is high.|Genitive after an article → -en
? Er ist der Sohn eines berühmten ___.|Mannes,Mann,Männer|He's the son of a famous man.|Masculine genitive adds -es
? Während der ___ Woche war ich krank.|letzten,letzte,letzter|During the last week I was ill.|Genitive after an article → -en
? ___ ich arbeite, höre ich Musik.|Während,Während des,Wegen|While I work, I listen to music.|With a clause, während means while
~ Wegen des schlechten Wetters bleiben wir hier|Because of the bad weather we are staying here
! because of the bad weather|wegen des schlechten Wetters
! during the summer|während des Sommers/während dem Sommer
w Vergangenheit,Hindernis,Mangel,leiden,Gesundheit,gefährlich,langweilig,verhindern

# 37|B1.2|Nachdem ich gegessen hatte|past perfect|put past events in order|vpp_01|Bolzano B1.2a
> One step further back
Two things are past. The earlier one takes hatte or war + participle.
| | Perfekt | Plusquamperfekt
| with haben | ich habe gegessen | ich hatte gegessen
| with sein | ich bin gegangen | ich war gegangen
> nachdem needs it
nachdem (after) sends the verb to the end. The tense steps back once.
* _Nachdem_ ich _gegessen hatte_, ging ich schlafen. = After I had eaten, I went to sleep.
* Als wir kamen, _war_ der Zug schon _abgefahren_. = When we came, the train had already left.
> nach, nachdem, danach
| word | goes with
| nach | a noun: nach dem Essen
| nachdem | a clause: nachdem ich gegessen hatte
| danach | a new sentence: Danach schlief ich.
? Nachdem ich gegessen ___, ging ich schlafen.|hatte,habe,war|After I had eaten, I went to sleep.|One step before the past → hatte
? Der Zug ___ schon abgefahren, als wir kamen.|war,hatte,ist|The train had already left when we came.|abfahren takes sein → war
? ___ er geduscht hatte, frühstückte er.|Nachdem,Nach,Danach|After he had showered, he had breakfast.|Before a clause → nachdem
? ___ dem Essen gingen wir spazieren.|Nach,Nachdem,Danach|After the meal we went for a walk.|Before a noun → nach
? Zuerst aßen wir. ___ tranken wir Kaffee.|Danach,Nachdem,Nach|First we ate. After that we drank coffee.|A new sentence, verb second → danach
? Ich war müde, weil ich schlecht geschlafen ___.|hatte,war,habe|I was tired because I had slept badly.|Earlier than being tired → hatte
? Sie ___ nie geflogen, bevor sie nach Rom reiste.|war,hatte,wurde|She had never flown before she travelled to Rome.|fliegen takes sein → war
? Als ich ankam, hatten sie schon alles ___.|gegessen,essen,aßen|When I arrived, they had already eaten everything.|hatten + participle
~ Nachdem er gegangen war weinte sie|After he had gone, she cried
! I had forgotten it|Ich hatte es vergessen
! after the meal|nach dem Essen
w Ereignis,Zeuge,Verbrechen,verschwinden,fallen,brechen,schreien,Schatten

# 38|B1.2|Entweder … oder|paired connectors|weigh up options|con_03|Bolzano B1.2a
> Words that come in twos
| pair | English
| entweder … oder | either … or
| weder … noch | neither … nor
| sowohl … als auch | both … and
| nicht nur …, sondern auch | not only … but also
| zwar …, aber | it's true …, but
* Ich trinke _weder_ Kaffee _noch_ Tee. = I drink neither coffee nor tea.
* Sie spricht _sowohl_ Deutsch _als auch_ Türkisch. = She speaks both German and Turkish.
> weder … noch is already negative
Don't add nicht or kein.
* Er hat _weder_ Zeit _noch_ Geld. = He has neither time nor money.
> zwar … aber admits something first
* Es ist _zwar_ teuer, _aber_ gut. = It is expensive, but good.
? Wir fahren entweder heute ___ morgen.|oder,noch,und|We're leaving either today or tomorrow.|entweder … oder
? Er hat weder angerufen ___ geschrieben.|noch,oder,und|He neither called nor wrote.|weder … noch
? Sie kann sowohl singen ___ tanzen.|als auch,sondern auch,noch|She can both sing and dance.|sowohl … als auch
? Das Hotel war nicht nur teuer, ___ laut.|sondern auch,als auch,aber noch|The hotel was not only expensive but also loud.|nicht nur … sondern auch
? Die Wohnung ist ___ klein, aber schön.|zwar,weder,sowohl|The flat is small, admittedly, but lovely.|zwar … aber
? Ich mag ___ Fisch noch Fleisch.|weder,entweder,sowohl|I like neither fish nor meat.|… noch → weder
? ___ du kommst jetzt, oder ich gehe allein.|Entweder,Weder,Sowohl|Either you come now or I'm going alone.|… oder → entweder
? Er ist nicht Arzt, ___ Lehrer.|sondern,aber,noch|He's not a doctor but a teacher.|Correcting a no → sondern
~ Ich habe weder Zeit noch Geld|I have neither time nor money
! either today or tomorrow|entweder heute oder morgen
! neither coffee nor tea|weder Kaffee noch Tee
w Entscheidung,Vorteil,Nachteil,vergleichen,wählen,zögern,überzeugen,Widerspruch

# 39|B1.2|Je mehr, desto besser|je … desto and sodass|show how one thing leads to another|con_04|Bolzano B1.2a
> The more, the better
Both halves use the comparative. The je part sends its verb to the end. After desto + comparative comes the verb.
| je part | desto part
| Je mehr ich übe, | desto besser werde ich.
| Je älter er wird, | desto ruhiger ist er.
> sodass = with the result that
* Es war laut, _sodass_ ich nicht schlafen _konnte_. = It was loud, so I couldn't sleep.
* Es war _so_ laut, _dass_ ich nicht schlafen _konnte_. = It was so loud that I couldn't sleep.
> sodass or damit?
sodass = what happened. damit = what you want to happen.
* Ich spreche laut, _damit_ du mich hörst. = I speak loudly so that you can hear me.
? Je mehr ich lerne, ___ besser verstehe ich.|desto,als,so|The more I learn, the better I understand.|je … desto
? Je ___ es wird, desto mehr Eis essen wir.|wärmer,warm,am wärmsten|The warmer it gets, the more ice cream we eat.|je + comparative
? Je länger ich warte, desto ___.|müder werde ich,müder ich werde,ich werde müder|The longer I wait, the more tired I get.|desto + comparative, then the verb
? Der Film war so langweilig, ___ ich eingeschlafen bin.|dass,damit,als|The film was so boring that I fell asleep.|so … dass
? Er war krank, ___ er nicht kommen konnte.|sodass,damit,obwohl|He was ill, so he couldn't come.|A result → sodass
? Ich schreibe es auf, ___ ich es nicht vergesse.|damit,sodass,dass|I'm writing it down so that I don't forget it.|A goal → damit
? Je mehr du ___, desto weniger Zeit hast du.|arbeitest,arbeiten,arbeitest du|The more you work, the less time you have.|du → arbeitest, at the end
? Je früher, desto ___.|besser,gut,am besten|The earlier the better.|desto + comparative
~ Je mehr ich übe desto besser werde ich|The more I practise, the better I get
! the more, the better|je mehr, desto besser/je mehr, umso besser
! the longer, the better|je länger, desto besser/je länger, umso besser
w Entwicklung,Fortschritt,Einfluss,beeinflussen,wachsen,steigen,Zusammenhang,Ehrgeiz

# 40|B1.2|arbeitslos und humorvoll|building words|understand new words by their parts|mis_02|Bolzano B1.2a
> Endings that make adjectives
| ending | meaning | example
| -los | without | arbeitslos
| -frei | free of | zuckerfrei
| -voll | full of | humorvoll
| -reich | rich in | erfolgreich
| -bar | can be done | essbar
> Endings that make nouns
All of these are die.
| from | ending | noun
| frei | -heit | die Freiheit
| möglich | -keit | die Möglichkeit
| wohnen | -ung | die Wohnung
| der Freund | -schaft | die Freundschaft
> un- turns it around
* möglich → _un_möglich, bekannt → _un_bekannt = possible → impossible, known → unknown
> The last part decides
In long nouns, the last word gives the gender.
* die Arbeit + _der_ Platz → _der_ Arbeitsplatz = work + place → workplace
? Er hat keine Arbeit. Er ist ___.|arbeitslos,arbeitsvoll,arbeitsfrei|He has no job. He's unemployed.|Without → -los
? Dieser Tee hat keinen Zucker. Er ist ___.|zuckerfrei,zuckervoll,zuckerbar|This tea has no sugar. It's sugar-free.|Free of something unwanted → -frei
? Man kann das Wasser trinken. Es ist ___.|trinkbar,trinklos,trinkvoll|You can drink the water. It's drinkable.|It can be done → -bar
? Sie hat viel Erfolg. Sie ist ___.|erfolgreich,erfolglos,erfolgbar|She has a lot of success. She's successful.|Rich in → -reich
? ___ Möglichkeit ist interessant.|Diese,Dieser,Dieses|This possibility is interesting.|-keit is always die
? Das ist nicht möglich. Es ist ___.|unmöglich,möglichlos,möglichfrei|That's not possible. It's impossible.|The opposite → un-
? Mein Arbeitsplatz ist neu. ___ ist im Zentrum.|Er,Sie,Es|My workplace is new. It's in the centre.|The last part decides: der Platz → er
? Gesund sein ist wichtig. ___ ist wichtig.|Die Gesundheit,Das Gesundheit,Die Gesundkeit|Being healthy is important. Health is important.|gesund → die Gesundheit
~ Dieses alte Auto ist leider völlig wertlos|This old car is unfortunately completely worthless
! That is impossible|Das ist unmöglich
! My friend is unemployed|Mein Freund ist arbeitslos/Meine Freundin ist arbeitslos
w Fähigkeit,Leidenschaft,Einsamkeit,Verantwortung,verantwortlich,großzügig,zuverlässig,neugierig

# 41|B1.2|Das gekochte Ei|participles as adjectives|pack more into one phrase|adj_01|Bolzano B1.2b
> Done to it: participle 2
Take the past participle and add a normal adjective ending.
* das _gekochte_ Ei = the boiled egg
* ein _repariertes_ Auto = a repaired car
> Doing it: participle 1
Infinitive + d, plus the ending.
* das _schlafende_ Kind = the sleeping child
* ein _lachender_ Mann = a laughing man
> Side by side
| | built from | meaning
| kochendes Wasser | kochen + d | boiling right now
| gekochtes Wasser | gekocht | already boiled
> The endings are the ones you know
* Ich esse ein _gekochtes_ Ei. = I'm eating a boiled egg.
* Ich sehe den _schlafenden_ Hund. = I see the sleeping dog.
? Weck das ___ Kind nicht!|schlafende,geschlafene,schlafenes|Don't wake the sleeping child!|Doing it right now → infinitive + d
? Wir essen ___ Eier.|gekochte,kochende,gekochten|We're eating boiled eggs.|Already done → gekocht + ending
? Das ___ Auto steht draußen.|reparierte,reparierende,repariertes|The repaired car is outside.|Done to it → repariert + -e
? Vorsicht, ___ Wasser!|kochendes,gekochtes,kochende|Careful, boiling water!|Boiling right now → kochend + -es
? Ich suche meinen ___ Schlüssel.|verlorenen,verlierenden,verlorener|I'm looking for my lost key.|verloren + -en, masculine object
? Der Zug mit den ___ Fenstern ist alt.|geschlossenen,schließenden,geschlossene|The train with the closed windows is old.|Dative → always -en
? Ein ___ Hund beißt nicht.|bellender,gebellter,bellendes|A barking dog doesn't bite.|Doing it → bellend + -er
? Die ___ Menschen feiern auf der Straße.|tanzenden,getanzten,tanzende|The dancing people are celebrating in the street.|Doing it, plural with die → -en
~ Das schlafende Kind liegt im Bett|The sleeping child is lying in bed
! a boiled egg|ein gekochtes Ei
! the sleeping dog|der schlafende Hund
w erfinden,Gegenstand,Werkzeug,Gerät,zerstören,schützen,Wissenschaft,Forschung

# 42|B1.2|Die Frau, deren Hund bellt|whose: dessen and deren|describe people through what they have|pro_05|Bolzano B1.2b
> whose = dessen or deren
Look back at the owner, not at the thing owned.
| owner | whose
| der Mann | dessen
| die Frau | deren
| das Kind | dessen
| die Leute | deren
* Der Mann, _dessen_ Auto kaputt ist, … = The man whose car is broken …
* Die Frau, _deren_ Hund bellt, … = The woman whose dog is barking …
> No article after it
dessen and deren never change, and they replace the article.
* das Kind, _dessen Mutter_ hier arbeitet = the child whose mother works here
? Der Mann, ___ Auto kaputt ist, wartet.|dessen,deren,der|The man whose car is broken is waiting.|Owner der Mann → dessen
? Die Frau, ___ Hund bellt, wohnt oben.|deren,dessen,die|The woman whose dog is barking lives upstairs.|Owner die Frau → deren
? Das Kind, ___ Mutter Ärztin ist, ist krank.|dessen,deren,das|The child whose mother is a doctor is ill.|Owner das Kind → dessen
? Die Leute, ___ Haus brennt, rufen um Hilfe.|deren,dessen,denen|The people whose house is burning call for help.|Owner in the plural → deren
? Ich kenne einen Autor, dessen ___ sehr gut sind.|Bücher,die Bücher,Büchern|I know an author whose books are very good.|No article after dessen
? Eine Firma, ___ Chef niemand kennt?|deren,dessen,der|A company whose boss nobody knows?|Owner die Firma → deren
? Der Nachbar, ___ ich helfe, ist alt.|dem,dessen,den|The neighbour I'm helping is old.|No owner here: helfen + dative → dem
? Der Film, ___ Ende ich vergessen habe, war lang.|dessen,deren,den|The film whose ending I've forgotten was long.|Owner der Film → dessen
~ Das ist der Mann dessen Auto kaputt ist|That is the man whose car is broken
! the woman whose dog is barking|die Frau, deren Hund bellt
! the man whose car is broken|der Mann, dessen Auto kaputt ist
w Beziehung,Vorurteil,Verdacht,eifersüchtig,Stimme,ähnlich,bewundern,verraten

# 43|B1.2|Du brauchst nicht zu warten|brauchen + zu, da, worin|say what isn't necessary and explain formally|vinf_01|Bolzano B1.2b
> nicht brauchen … zu = nicht müssen
It only works with nicht, kein or nur.
* Du _brauchst nicht zu_ warten. = You don't need to wait.
* Du _brauchst nur_ anzurufen. = You only need to call.
> da = since, as
It means weil but sounds more formal. It often starts the sentence.
* _Da_ es spät war, gingen wir nach Hause. = As it was late, we went home.
> worin, darin: in what, in it
| question | answer
| Worin liegt das Problem? | Das Problem liegt darin, dass …
| Worum geht es? | Es geht darum, dass …
* Der Vorteil liegt _darin_, _dass_ es billig ist. = The advantage is that it's cheap.
? Du brauchst nicht ___.|zu kommen,kommen zu,gekommen|You don't need to come.|brauchen … zu + infinitive
? Sie ___ nur zu fragen.|brauchen,müssen,sollen|You only need to ask.|With zu → brauchen. Modals take no zu
? ___ das Geschäft geschlossen war, gingen wir wieder.|Da,Deshalb,Denn|As the shop was closed, we left again.|Cause at the start, verb at the end → da
? ___ liegt der Unterschied?|Worin,Wohin,Woran|What does the difference consist in?|liegen in → worin
? Der Vorteil liegt ___, dass es schnell geht.|darin,daran,damit|The advantage is that it's quick.|liegen in → darin, dass
? Ich brauche heute nicht ___.|einzukaufen,zu einkaufen,einkaufen|I don't need to shop today.|Separable: ein + zu + kaufen
? Da ich morgen früh aufstehen ___, gehe ich ins Bett.|muss,müssen,muss ich|As I have to get up early tomorrow, I'm going to bed.|da sends the verb to the end
? ___ geht es in dem Buch?|Worum,Worin,Darum|What is the book about?|es geht um → worum
~ Du brauchst keine Angst zu haben|You don't need to be afraid
! You don't need to wait|Du brauchst nicht zu warten/Sie brauchen nicht zu warten/Ihr braucht nicht zu warten
! What is it about?|Worum geht es
w Voraussetzung,Bedeutung,Zweifel,Ausnahme,Gesetz,Behörde,unterschreiben,offensichtlich

# 44|B1.2|Was wird morgen sein?|the future|predict, promise and guess|vf_01|Bolzano B1.2b
> werden + infinitive
The infinitive goes to the end.
| who | werden
| ich | werde
| du | wirst
| er / sie / es | wird
| wir / sie | werden
| ihr | werdet
* Ich _werde_ dich nie _vergessen_. = I will never forget you.
> Often you don't need it
With a time word, the present is enough.
* Morgen _fahre_ ich nach Köln. = Tomorrow I'm going to Cologne.
> So when do you use it?
| use | example
| prediction | Es wird regnen.
| promise | Ich werde dir helfen.
| guess about now | Er wird wohl krank sein.
> werden has three jobs
* Ich _werde_ Lehrer. = I'm becoming a teacher.
* Ich _werde_ anrufen. = I will call.
* Ich _werde_ gefragt. = I'm being asked.
? Ich ___ dir morgen helfen.|werde,wird,will werden|I will help you tomorrow.|ich → werde
? Es wird bald ___.|regnen,geregnet,regnet|It will rain soon.|werden + infinitive
? Du ___ das schon schaffen.|wirst,wird,würdest|You'll manage it.|du → wirst
? Er ist nicht da. Er wird wohl krank ___.|sein,ist,gewesen|He's not here. He's probably ill.|A guess: wird wohl + infinitive
? In zwanzig Jahren ___ alle Autos elektrisch fahren.|werden,wird,wurden|In twenty years all cars will be electric.|Plural → werden
? Sie möchte Ärztin ___.|werden,sein werden,geworden|She wants to become a doctor.|Alone, werden means become
? Das Haus wird nächstes Jahr ___.|gebaut,bauen,baut|The house will be built next year.|A house is built: passive → participle
? ___ ihr uns besuchen?|Werdet,Werden,Wird|Will you all visit us?|ihr → werdet
~ Ich werde dich nie vergessen|I will never forget you
! It will rain|Es wird regnen
! I will help you|Ich werde dir helfen/Ich werde Ihnen helfen/Ich werde euch helfen
w Herausforderung,Nachhaltigkeit,Regierung,Gesellschaft,Wirtschaft,verschwenden,ersetzen,erwarten
''';
