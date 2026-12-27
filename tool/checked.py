ALIAS = {
    'immer': 'at all times', 'Kühlschrank': 'refrigerator', 'anrufen': 'to call',
    'Bewerbung': 'application', 'Prüfung': 'examination', 'umziehen': 'to move',
    'Hilfe': 'assistance', 'mutig': 'courageous', 'inzwischen': 'in the meantime',
    'gemeinsam': 'jointly', 'betonen': 'emphasize',
}
# Read by a person and rejected: odd German, a typo, or a poor example.
SKIP_SENTENCE = set('Fenster Schule Vater Bier Ereignis Bildung Freude Bedürfnis kalt'.split())
# Plurals that exist on paper but nobody needs to learn.
SKIP_PLURAL = set('''Sonne Musik Geld Kaffee Wetter Regen Umwelt Verkehr Sicherheit Hilfe Zukunft
Werbung Verantwortung Verhalten Verständnis Gewissen Wirtschaft Bildung Umgebung Forschung
Aufwand Gerechtigkeit Einsamkeit Gleichgewicht Würde Ehre Himmel Käse Umfang Sehnsucht
Frühstück'''.split())
