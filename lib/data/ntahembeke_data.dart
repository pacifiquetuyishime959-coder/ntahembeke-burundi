class AssistancePlace {
  final String nameFr;
  final String nameRn;
  final String typeFr;
  final String typeRn;
  final String addressFr;
  final String addressRn;
  final String phone;
  final String hoursFr;
  final String hoursRn;
  final String servicesFr;
  final String servicesRn;

  const AssistancePlace({
    required this.nameFr,
    required this.nameRn,
    required this.typeFr,
    required this.typeRn,
    required this.addressFr,
    required this.addressRn,
    required this.phone,
    required this.hoursFr,
    required this.hoursRn,
    required this.servicesFr,
    required this.servicesRn,
  });
}

class ReportedZone {
  final String id;
  final String typeFr;
  final String typeRn;
  final String locationFr;
  final String locationRn;
  final String descriptionFr;
  final String descriptionRn;
  final String statusFr;
  final String statusRn;
  final String date;

  const ReportedZone({
    required this.id,
    required this.typeFr,
    required this.typeRn,
    required this.locationFr,
    required this.locationRn,
    required this.descriptionFr,
    required this.descriptionRn,
    required this.statusFr,
    required this.statusRn,
    required this.date,
  });
}

class SafetyTip {
  final String titleFr;
  final String titleRn;
  final List<String> pointsFr;
  final List<String> pointsRn;

  const SafetyTip({
    required this.titleFr,
    required this.titleRn,
    required this.pointsFr,
    required this.pointsRn,
  });
}

const List<AssistancePlace> verifiedAssistancePlaces = [
  AssistancePlace(
    nameFr: 'Police Nationale — Numéro d’urgence',
    nameRn: 'Igipolisi c’igihugu — Inomero y’ivyihutirwa',
    typeFr: 'Poste de police / Secours',
    typeRn: 'Igipolisi / Ubutabazi',
    addressFr: 'Disponible dans tout le Burundi',
    addressRn: 'Iboneka mu gihugu cose',
    phone: '117',
    hoursFr: '24h / 24 — 7j / 7',
    hoursRn: '24h / 24 — Iminsi yose',
    servicesFr: 'Urgence sécuritaire et orientation.',
    servicesRn: 'Umutekano n’ubutabazi bwihuta.',
  ),
  AssistancePlace(
    nameFr: 'Centre Hospitalo-Universitaire de Kamenge (CHUK)',
    nameRn: 'Ibitaro CHUK (Kamenge)',
    typeFr: 'Hôpital vérifié',
    typeRn: 'Ibitaro vyemewe',
    addressFr: 'Bujumbura Mairie — Kamenge',
    addressRn: 'Bujumbura Mairie — Kamenge',
    phone: '+257 22 23 21 51',
    hoursFr: 'Urgences 24h / 24',
    hoursRn: 'Ubutabazi 24h / 24',
    servicesFr: 'Soins d’urgence médicaux.',
    servicesRn: 'Ubuvuzi bwihuta.',
  ),
  AssistancePlace(
    nameFr: 'Centre Seruka (Accompagnement VBG)',
    nameRn: 'Ikigo Seruka (Ubufasha ku bahohotewe)',
    typeFr: 'Centre d’écoute et d’accompagnement',
    typeRn: 'Ikigo co gutega amatwi no gufasha',
    addressFr: 'Bujumbura Mairie',
    addressRn: 'Bujumbura Mairie',
    phone: '+257 22 24 91 12',
    hoursFr: 'Service d’écoute et prise en charge',
    hoursRn: 'Gutega amatwi no gufasha',
    servicesFr: 'Accompagnement médical, psychosocial et juridique confidentiel.',
    servicesRn: 'Ubufasha mu vy’ubuvuzi, inyifato n’amategeko mu ibanga.',
  ),
  AssistancePlace(
    nameFr: 'Hôpital Prince Régent Charles',
    nameRn: 'Ibitaro Prince Régent Charles',
    typeFr: 'Hôpital vérifié',
    typeRn: 'Ibitaro vyemewe',
    addressFr: 'Bujumbura Mairie — Rohero',
    addressRn: 'Bujumbura Mairie — Rohero',
    phone: '+257 22 22 23 11',
    hoursFr: 'Urgences 24h / 24',
    hoursRn: 'Ubutabazi 24h / 24',
    servicesFr: 'Urgences médicales et premiers secours.',
    servicesRn: 'Ubuvuzi bwihuta.',
  ),
];

const List<ReportedZone> initialReportedZones = [
  ReportedZone(
    id: 'R1',
    typeFr: 'Absence d’éclairage public',
    typeRn: 'Ahadafise amatara yo ku mabarabara',
    locationFr: 'Musaga — Avenue vers les arrêts du soir',
    locationRn: 'Musaga — Ibarabara rija aho abantu bururukira mw’ijoro',
    descriptionFr: 'Tronçon très sombre après 19h00, plusieurs lampadaires éteints.',
    descriptionRn: 'Igice kirabura cane inyuma ya saa moya z’ijoro.',
    statusFr: 'Confirmé',
    statusRn: 'Vyemejwe',
    date: 'Hier · 20:15',
  ),
  ReportedZone(
    id: 'R2',
    typeFr: 'Lampadaire en panne',
    typeRn: 'Itara ryo kw’ibarabara ryapfuye',
    locationFr: 'Kamenge — Carrefour principal',
    locationRn: 'Kamenge — Aho amabarabara ahurira',
    descriptionFr: 'Trois lampadaires consécutifs hors service.',
    descriptionRn: 'Amatara atatu akurikirana ntayaka.',
    statusFr: 'Transmis au service compétent',
    statusRn: 'Vyarungitswe mu babijejwe',
    date: 'Il y a 2 jours',
  ),
  ReportedZone(
    id: 'R3',
    typeFr: 'Route ou passage isolé',
    typeRn: 'Inzira iri yonyene kandi itekanye nabi',
    locationFr: 'Mutanga — Sentier derrière les bâtiments',
    locationRn: 'Mutanga — Akayira kari inyuma y’amazu',
    descriptionFr: 'Passage peu fréquenté le soir, recommandé d’éviter seul.',
    descriptionRn: 'Akayira kadafise abantu benshi mw’ijoro.',
    statusFr: 'En cours de vérification',
    statusRn: 'Biriko birasuzumwa',
    date: 'Aujourd’hui · 07:40',
  ),
];

const List<SafetyTip> safetyTipsList = [
  SafetyTip(
    titleFr: '1. Préparer son déplacement nocturne',
    titleRn: '1. Gutegura urugendo rwo mw’ijoro',
    pointsFr: [
      'Informez toujours un proche de confiance avant de partir (départ, destination, heure prévue).',
      'Privilégiez les axes fréquentés et éclairés, même si le trajet est un peu plus long.',
      'Gardez votre téléphone chargé et le bouton SOS facilement accessible.',
    ],
    pointsRn: [
      'Banza umenyeshe umuntu wizewe imbere yo kugenda (aho uva, aho uja n’isaha uza gushikira).',
      'Hitamwo amabarabara acamwo abantu benshi kandi afise umuco.',
      'Raba ko terefone yawe ifise umuriro ukwiye.',
    ],
  ),
  SafetyTip(
    titleFr: '2. Utiliser le partage de position',
    titleRn: '2. Gusangira aho uri n’abo wizera',
    pointsFr: [
      'Le partage de position est volontaire et temporaire : il s’arrête dès votre arrivée.',
      'Ne partagez jamais votre position publiquement ou avec des inconnus.',
      'Confirmez toujours votre arrivée dès que vous êtes en sécurité.',
    ],
    pointsRn: [
      'Gusangira aho uri biva ku bushake bwawe kandi bihagarara igihe ushitse.',
      'Ntukigere usangira aho uri n’abo utazi.',
      'Emeza ko washitse igihe ugeze muhira mu mutekano.',
    ],
  ),
  SafetyTip(
    titleFr: '3. En cas de danger ou d’agression',
    titleRn: '3. Igihe uri mu kaga canke utewe',
    pointsFr: [
      'Déclenchez le bouton SOS pour alerter immédiatement vos contacts de confiance.',
      'Éloignez-vous vers un lieu éclairé, habité ou un service d’assistance vérifié.',
      'Appelez le 117 si vous pouvez parler en toute sécurité.',
    ],
    pointsRn: [
      'Fyonda kuri SOS kugira umenyeshe abo wizera ubwo nyene.',
      'Genda ahantu hari umuco n’abantu canke hafi y’igipolisi.',
      'Hamagara 117 nimba bishoboka.',
    ],
  ),
  SafetyTip(
    titleFr: '4. Prévention des violences & accompagnement',
    titleRn: '4. Gukinga amabi no gufasha abahohotewe',
    pointsFr: [
      'Toute personne victime de harcèlement ou de violence a droit au respect, au soin et à la protection.',
      'Conservez la confidentialité : ne publiez jamais l’identité d’une victime sur la carte.',
      'Orientez les survivantes vers les centres d’écoute vérifiés (ex. Centre Seruka) et les hôpitaux.',
    ],
    pointsRn: [
      'Umuntu wese ahohotewe afise uburenganzira bwo gufashwa no gukingirwa.',
      'Ntukigere ushira izina ry’uwahohotewe ku karata.',
      'Rungika abahohotewe mu bigo vyo gufasha vyemewe (nka Seruka) canke mu bitaro.',
    ],
  ),
];
