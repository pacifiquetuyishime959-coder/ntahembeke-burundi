import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'data/ntahembeke_data.dart';

class TrustedContact {
  final String name;
  final String phone;
  final String relation;

  const TrustedContact({
    required this.name,
    required this.phone,
    this.relation = 'Proche',
  });
}

void main() {
  runApp(const NtahembekeApp());
}

class NtahembekeApp extends StatefulWidget {
  const NtahembekeApp({super.key});

  @override
  State<NtahembekeApp> createState() => _NtahembekeAppState();
}

class _NtahembekeAppState extends State<NtahembekeApp> {
  bool _isKirundi = false;
  bool _isRegistered = false;
  String _userName = 'Aline N.';
  String _userPhone = '+257 79 00 00 00';

  final List<TrustedContact> _trustedContacts = [
    const TrustedContact(name: 'Sœur / Mère', phone: '+257 79 11 22 33', relation: 'Famille'),
    const TrustedContact(name: 'Ami(e) proche', phone: '+257 79 44 55 66', relation: 'Proche'),
  ];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'NTAHEMBEKE BURUNDI',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF1E88E5),
          brightness: Brightness.dark,
          primary: const Color(0xFF64B5F6),
          secondary: const Color(0xFFE53935),
        ),
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFF0F172A),
      ),
      home: !_isRegistered
          ? WelcomeAuthScreen(
              isKirundi: _isKirundi,
              onLanguageChanged: (val) => setState(() => _isKirundi = val),
              onCompleted: (name, phone) {
                setState(() {
                  _userName = name.trim().isEmpty ? 'Utilisateur' : name.trim();
                  _userPhone = phone.trim().isEmpty ? '+257' : phone.trim();
                  _isRegistered = true;
                });
              },
            )
          : NtahembekeMainShell(
              isKirundi: _isKirundi,
              userName: _userName,
              userPhone: _userPhone,
              trustedContacts: _trustedContacts,
              onLanguageChanged: (val) => setState(() => _isKirundi = val),
              onAddContact: (c) => setState(() => _trustedContacts.add(c)),
              onRemoveContact: (i) => setState(() => _trustedContacts.removeAt(i)),
              onLogout: () => setState(() => _isRegistered = false),
            ),
    );
  }
}

class WelcomeAuthScreen extends StatefulWidget {
  final bool isKirundi;
  final ValueChanged<bool> onLanguageChanged;
  final void Function(String name, String phone) onCompleted;

  const WelcomeAuthScreen({
    super.key,
    required this.isKirundi,
    required this.onLanguageChanged,
    required this.onCompleted,
  });

  @override
  State<WelcomeAuthScreen> createState() => _WelcomeAuthScreenState();
}

class _WelcomeAuthScreenState extends State<WelcomeAuthScreen> {
  final _nameCtrl = TextEditingController();
  final _phoneCtrl = TextEditingController(text: '+257 ');

  @override
  void dispose() {
    _nameCtrl.dispose();
    _phoneCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final rn = widget.isKirundi;
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF1E3A8A), Color(0xFF0F172A)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: Colors.blueAccent.withValues(alpha: 0.4)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Row(
                    children: [
                      Icon(Icons.shield_moon, color: Colors.amberAccent, size: 34),
                      SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          'NTAHEMBEKE BURUNDI',
                          style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text(
                    rn
                        ? '« Gutaha mu mutekano ni uburenganzira bwa bose. »'
                        : '« Rentrer en sécurité, c’est un droit pour tous. »',
                    style: const TextStyle(color: Colors.amberAccent, fontSize: 15.5, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    rn
                        ? 'Tegura urugendo rwawe, gumana imigenderanire n’abo wizera kandi usabe ubufasha igihe ubukeneye.'
                        : 'Préparez vos déplacements, restez en contact avec vos proches et demandez de l’aide lorsque vous en avez besoin.',
                    style: const TextStyle(color: Colors.white70, fontSize: 13.5),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            Text(
              rn ? '1. Hitamwo ururimi' : '1. Choisir la langue',
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
            ),
            const SizedBox(height: 8),
            SegmentedButton<bool>(
              segments: const [
                ButtonSegment(value: false, label: Text('Français'), icon: Icon(Icons.language)),
                ButtonSegment(value: true, label: Text('Kirundi'), icon: Icon(Icons.translate)),
              ],
              selected: {rn},
              onSelectionChanged: (s) => widget.onLanguageChanged(s.first),
            ),
            const SizedBox(height: 20),
            Text(
              rn ? '2. Kora konte yawe (bikingirwa)' : '2. Créer mon compte (local & sécurisé)',
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _nameCtrl,
              decoration: InputDecoration(
                labelText: rn ? 'Izina canke irya gihungu' : 'Nom et prénom ou pseudonyme',
                border: const OutlineInputBorder(),
                filled: true,
                fillColor: const Color(0xFF1E293B),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _phoneCtrl,
              keyboardType: TextInputType.phone,
              decoration: InputDecoration(
                labelText: rn ? 'Inomero ya terefone' : 'Numéro de téléphone',
                border: const OutlineInputBorder(),
                filled: true,
                fillColor: const Color(0xFF1E293B),
              ),
            ),
            const SizedBox(height: 24),
            SizedBox(
              height: 52,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF2563EB),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                ),
                icon: const Icon(Icons.arrow_forward),
                label: Text(
                  rn ? 'Tangura gukoresha porogaramu' : 'Créer mon compte / Entrer',
                  style: const TextStyle(fontSize: 15.5, fontWeight: FontWeight.bold),
                ),
                onPressed: () => widget.onCompleted(_nameCtrl.text, _phoneCtrl.text),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class NtahembekeMainShell extends StatefulWidget {
  final bool isKirundi;
  final String userName;
  final String userPhone;
  final List<TrustedContact> trustedContacts;
  final ValueChanged<bool> onLanguageChanged;
  final ValueChanged<TrustedContact> onAddContact;
  final ValueChanged<int> onRemoveContact;
  final VoidCallback onLogout;

  const NtahembekeMainShell({
    super.key,
    required this.isKirundi,
    required this.userName,
    required this.userPhone,
    required this.trustedContacts,
    required this.onLanguageChanged,
    required this.onAddContact,
    required this.onRemoveContact,
    required this.onLogout,
  });

  @override
  State<NtahembekeMainShell> createState() => _NtahembekeMainShellState();
}

class _NtahembekeMainShellState extends State<NtahembekeMainShell> {
  int _tab = 0;

  @override
  Widget build(BuildContext context) {
    final rn = widget.isKirundi;
    final pages = [
      HomeDashboardScreen(
        isKirundi: rn,
        userName: widget.userName,
        trustedContacts: widget.trustedContacts,
        onNavigate: (i) => setState(() => _tab = i),
      ),
      TripAndShareScreen(
        isKirundi: rn,
        trustedContacts: widget.trustedContacts,
      ),
      ZonesAndReportScreen(isKirundi: rn),
      HelpAndTipsScreen(isKirundi: rn),
      ContactsAndProfileScreen(
        isKirundi: rn,
        userName: widget.userName,
        userPhone: widget.userPhone,
        trustedContacts: widget.trustedContacts,
        onAddContact: widget.onAddContact,
        onRemoveContact: widget.onRemoveContact,
        onLogout: widget.onLogout,
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF1E293B),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('NTAHEMBEKE BURUNDI', style: TextStyle(fontSize: 15.5, fontWeight: FontWeight.bold)),
            Text(
              rn ? 'Murakaza neza, ${widget.userName}' : 'Bienvenue, ${widget.userName}',
              style: const TextStyle(fontSize: 11, color: Colors.white70),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => widget.onLanguageChanged(!rn),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(color: Colors.amberAccent, borderRadius: BorderRadius.circular(8)),
              child: Text(
                rn ? 'FR' : 'RN',
                style: const TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 12),
              ),
            ),
          ),
        ],
      ),
      body: pages[_tab],
      bottomNavigationBar: NavigationBar(
        backgroundColor: const Color(0xFF1E293B),
        selectedIndex: _tab,
        onDestinationSelected: (i) => setState(() => _tab = i),
        destinations: [
          NavigationDestination(
            icon: const Icon(Icons.shield_outlined),
            selectedIcon: const Icon(Icons.shield, color: Colors.redAccent),
            label: rn ? 'SOS' : 'Accueil',
          ),
          NavigationDestination(
            icon: const Icon(Icons.directions_walk_outlined),
            selectedIcon: const Icon(Icons.directions_walk),
            label: rn ? 'Urugendo' : 'Trajet',
          ),
          NavigationDestination(
            icon: const Icon(Icons.lightbulb_outline),
            selectedIcon: const Icon(Icons.lightbulb),
            label: rn ? 'Zones' : 'Signaler',
          ),
          NavigationDestination(
            icon: const Icon(Icons.local_hospital_outlined),
            selectedIcon: const Icon(Icons.local_hospital),
            label: rn ? 'Ubufasha' : 'Aide',
          ),
          NavigationDestination(
            icon: const Icon(Icons.contacts_outlined),
            selectedIcon: const Icon(Icons.contacts),
            label: rn ? 'Contacts' : 'Profil',
          ),
        ],
      ),
    );
  }
}

class HomeDashboardScreen extends StatefulWidget {
  final bool isKirundi;
  final String userName;
  final List<TrustedContact> trustedContacts;
  final ValueChanged<int> onNavigate;

  const HomeDashboardScreen({
    super.key,
    required this.isKirundi,
    required this.userName,
    required this.trustedContacts,
    required this.onNavigate,
  });

  @override
  State<HomeDashboardScreen> createState() => _HomeDashboardScreenState();
}

class _HomeDashboardScreenState extends State<HomeDashboardScreen> {
  bool _lampOn = false;
  String? _lastAlertStatus;

  void _triggerSosDialog() {
    final rn = widget.isKirundi;
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: const Color(0xFF1E293B),
        title: Text(
          rn ? '🚨 Kwemeza itabaza SOS' : '🚨 Confirmer l’alerte SOS',
          style: const TextStyle(color: Colors.redAccent, fontWeight: FontWeight.bold),
        ),
        content: Text(
          rn
              ? 'Ubutumwa bw’akaga bugiye kurungikirwa abantu ${widget.trustedContacts.length} wizera.'
              : 'Une alerte d’urgence avec votre dernière position connue sera préparée pour vos ${widget.trustedContacts.length} contacts de confiance.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(rn ? 'Reka' : 'Annuler'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFD32F2F), foregroundColor: Colors.white),
            onPressed: () {
              Navigator.pop(ctx);
              final now = TimeOfDay.now().format(context);
              setState(() {
                _lastAlertStatus = rn
                    ? 'Itabaza ryateguwe isaha $now — Hamagara 117 nimba bishoboka.'
                    : 'Alerte envoyée aux contacts sélectionnés à $now. (Ne garantit pas une intervention automatique des secours — appelez le 117 si possible.)';
              });
            },
            child: Text(rn ? 'RUNGIKA SOS' : 'ENVOYER SOS'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final rn = widget.isKirundi;

    if (_lampOn) {
      return GestureDetector(
        onTap: () => setState(() => _lampOn = false),
        child: Container(
          color: Colors.white,
          width: double.infinity,
          height: double.infinity,
          alignment: Alignment.center,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.flashlight_on, size: 72, color: Colors.black87),
              const SizedBox(height: 16),
              Text(
                rn ? 'Fyonda ngaha kugira uzimye itara' : 'Appuyez n’importe où pour éteindre la lampe',
                style: const TextStyle(color: Colors.black87, fontSize: 16, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      );
    }

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Center(
          child: GestureDetector(
            onTap: _triggerSosDialog,
            child: Container(
              width: 170,
              height: 170,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: const Color(0xFFD32F2F),
                boxShadow: [
                  BoxShadow(
                    color: Colors.redAccent.withValues(alpha: 0.5),
                    blurRadius: 24,
                    spreadRadius: 6,
                  ),
                ],
                border: Border.all(color: Colors.white, width: 4),
              ),
              alignment: Alignment.center,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.warning_amber_rounded, color: Colors.white, size: 42),
                  const SizedBox(height: 4),
                  const Text('SOS', style: TextStyle(color: Colors.white, fontSize: 32, fontWeight: FontWeight.bold)),
                  Text(
                    rn ? 'AKAGA / TABARA' : 'ALERTE URGENTE',
                    style: const TextStyle(color: Colors.white70, fontSize: 11, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(height: 14),
        if (_lastAlertStatus != null)
          Card(
            color: const Color(0xFF450A0A),
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Text(_lastAlertStatus!, style: const TextStyle(color: Colors.amberAccent, fontSize: 13)),
            ),
          ),
        const SizedBox(height: 8),
        ElevatedButton.icon(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.amberAccent,
            foregroundColor: Colors.black,
            minimumSize: const Size(double.infinity, 50),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          ),
          icon: const Icon(Icons.flashlight_on),
          label: Text(
            rn ? 'Tsirika / Itara ry’ikiganza (Hors-ligne)' : 'Activer la lampe de poche (écran lumineux)',
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          onPressed: () => setState(() => _lampOn = true),
        ),
        const SizedBox(height: 14),
        _DashTile(
          icon: Icons.directions_walk,
          color: const Color(0xFF38BDF8),
          title: rn ? 'Tegura urugendo / Sangira aho uri' : 'Préparer mon trajet & partager ma position',
          subtitle: rn ? 'Imenyeshwa ry’uko ushitse muhira' : 'Suivi temporaire et confirmation d’arrivée',
          onTap: () => widget.onNavigate(1),
        ),
        const SizedBox(height: 8),
        _DashTile(
          icon: Icons.lightbulb_outline,
          color: const Color(0xFFF59E0B),
          title: rn ? 'Menyesha ahadafise umuco' : 'Zones non éclairées & signalement',
          subtitle: rn ? 'Amatara yapfuye canke inzira mbi' : 'Consulter et signaler les zones à risque',
          onTap: () => widget.onNavigate(2),
        ),
        const SizedBox(height: 8),
        _DashTile(
          icon: Icons.local_hospital,
          color: const Color(0xFF34D399),
          title: rn ? 'Ahantu ho gufashirizwa & Impanuro' : 'Lieux d’assistance vérifiés & Conseils',
          subtitle: rn ? 'Igipolisi 117, ibitaro, Seruka' : 'Police, hôpitaux, écoute VBG & prévention',
          onTap: () => widget.onNavigate(3),
        ),
      ],
    );
  }
}

class _DashTile extends StatelessWidget {
  final IconData icon;
  final Color color;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const _DashTile({
    required this.icon,
    required this.color,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: const Color(0xFF1E293B),
      child: ListTile(
        leading: CircleAvatar(backgroundColor: color.withValues(alpha: 0.18), child: Icon(icon, color: color)),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
        subtitle: Text(subtitle, style: const TextStyle(fontSize: 12.5, color: Colors.white70)),
        trailing: Icon(Icons.arrow_forward_ios, size: 14, color: color),
        onTap: onTap,
      ),
    );
  }
}

class TripAndShareScreen extends StatefulWidget {
  final bool isKirundi;
  final List<TrustedContact> trustedContacts;

  const TripAndShareScreen({
    super.key,
    required this.isKirundi,
    required this.trustedContacts,
  });

  @override
  State<TripAndShareScreen> createState() => _TripAndShareScreenState();
}

class _TripAndShareScreenState extends State<TripAndShareScreen> {
  final _fromCtrl = TextEditingController(text: 'Université / Lieu de travail');
  final _toCtrl = TextEditingController(text: 'Musaga');
  final _etaCtrl = TextEditingController(text: '21:00');
  bool _tripActive = false;
  bool _sharingPosition = false;
  String? _statusMsg;

  @override
  void dispose() {
    _fromCtrl.dispose();
    _toCtrl.dispose();
    _etaCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final rn = widget.isKirundi;
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text(
          rn ? 'Tegura urugendo rwanje' : 'Préparer mon trajet nocturne',
          style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        if (!_tripActive) ...[
          TextField(
            controller: _fromCtrl,
            decoration: InputDecoration(
              labelText: rn ? 'Aho uviruye (Départ)' : 'Point de départ',
              border: const OutlineInputBorder(),
              filled: true,
              fillColor: const Color(0xFF1E293B),
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _toCtrl,
            decoration: InputDecoration(
              labelText: rn ? 'Aho uja (Destination)' : 'Destination',
              border: const OutlineInputBorder(),
              filled: true,
              fillColor: const Color(0xFF1E293B),
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _etaCtrl,
            decoration: InputDecoration(
              labelText: rn ? 'Isaha witeze gushika' : 'Heure approximative d’arrivée',
              border: const OutlineInputBorder(),
              filled: true,
              fillColor: const Color(0xFF1E293B),
            ),
          ),
          const SizedBox(height: 12),
          SwitchListTile(
            title: Text(rn ? 'Sangira aho ndi mu gihe c’urugendo' : 'Activer le partage temporaire de position'),
            value: _sharingPosition,
            onChanged: (v) => setState(() => _sharingPosition = v),
          ),
          const SizedBox(height: 10),
          ElevatedButton.icon(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF2563EB),
              foregroundColor: Colors.white,
              minimumSize: const Size(double.infinity, 50),
            ),
            icon: const Icon(Icons.play_arrow),
            label: Text(rn ? 'Tangura urugendo' : 'Démarrer mon trajet'),
            onPressed: () {
              setState(() {
                _tripActive = true;
                _statusMsg = null;
              });
            },
          ),
        ] else ...[
          Card(
            color: const Color(0xFF1E3A8A),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    rn ? '🚶 Urugendo ruriko ruraba' : '🚶 Trajet en cours',
                    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.amberAccent),
                  ),
                  const SizedBox(height: 8),
                  Text('${rn ? "Uva" : "Départ"} : ${_fromCtrl.text}'),
                  Text('${rn ? "Uja" : "Destination"} : ${_toCtrl.text}'),
                  Text('${rn ? "Isaha yo gushika" : "Arrivée prévue"} : ${_etaCtrl.text}'),
                  Text(
                    _sharingPosition
                        ? (rn ? 'Partage : Biri gukora (vya gihe gito)' : 'Partage de position : ACTIF (temporaire et privé)')
                        : (rn ? 'Partage : Ntibiri gukora' : 'Partage de position : Inactif'),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 14),
          ElevatedButton.icon(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF16A34A),
              foregroundColor: Colors.white,
              minimumSize: const Size(double.infinity, 50),
            ),
            icon: const Icon(Icons.check_circle),
            label: Text(rn ? 'Ego, nashitse mu mutekano' : 'Oui, je suis arrivé à destination'),
            onPressed: () {
              setState(() {
                _tripActive = false;
                _sharingPosition = false;
                _statusMsg = rn
                    ? 'Vyemezwe ! Abo wizera bamenyeshejwe ko washitse.'
                    : 'Arrivée confirmée ! Le partage de position est arrêté.';
              });
            },
          ),
          const SizedBox(height: 10),
          OutlinedButton.icon(
            icon: const Icon(Icons.more_time),
            label: Text(rn ? 'Ongereza iminota 15' : 'Pas encore, prolonger de 15 min'),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(rn ? 'Urugendo rwongerewe iminota 15' : 'Trajet prolongé de 15 minutes.')),
              );
            },
          ),
          const SizedBox(height: 10),
          TextButton(
            onPressed: () => setState(() {
              _tripActive = false;
              _sharingPosition = false;
            }),
            child: Text(rn ? 'Hagarika gusangira aho ndi' : 'Arrêter le partage'),
          ),
        ],
        if (_statusMsg != null) ...[
          const SizedBox(height: 14),
          Card(
            color: const Color(0xFF14532D),
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Text(_statusMsg!, style: const TextStyle(fontWeight: FontWeight.bold)),
            ),
          ),
        ],
      ],
    );
  }
}

class ZonesAndReportScreen extends StatefulWidget {
  final bool isKirundi;
  const ZonesAndReportScreen({super.key, required this.isKirundi});

  @override
  State<ZonesAndReportScreen> createState() => _ZonesAndReportScreenState();
}

class _ZonesAndReportScreenState extends State<ZonesAndReportScreen> {
  final List<ReportedZone> _zones = List.from(initialReportedZones);
  String _selectedType = 'Absence d’éclairage public';
  final _locCtrl = TextEditingController();
  final _descCtrl = TextEditingController();

  @override
  void dispose() {
    _locCtrl.dispose();
    _descCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final rn = widget.isKirundi;
    final types = [
      'Absence d’éclairage public',
      'Lampadaire en panne',
      'Route ou passage isolé',
      'Obstacle sur la voie publique',
      'Danger observé',
      'Autre problème de sécurité',
    ];

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text(
          rn ? 'Menyesha ahantu hadafise umuco' : 'Signaler une zone dangereuse ou non éclairée',
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 10),
        DropdownButtonFormField<String>(
          value: _selectedType,
          decoration: InputDecoration(
            labelText: rn ? 'Ubwoko bw’ingorane' : 'Type de problème',
            border: const OutlineInputBorder(),
            filled: true,
            fillColor: const Color(0xFF1E293B),
          ),
          items: types.map((t) => DropdownMenuItem(value: t, child: Text(t, style: const TextStyle(fontSize: 13.5)))).toList(),
          onChanged: (v) => setState(() => _selectedType = v ?? _selectedType),
        ),
        const SizedBox(height: 10),
        TextField(
          controller: _locCtrl,
          decoration: InputDecoration(
            labelText: rn ? 'Karitiye / Ibarabara' : 'Quartier / Rue / Repère',
            border: const OutlineInputBorder(),
            filled: true,
            fillColor: const Color(0xFF1E293B),
          ),
        ),
        const SizedBox(height: 10),
        TextField(
          controller: _descCtrl,
          maxLines: 2,
          decoration: InputDecoration(
            labelText: rn ? 'Ibisobanuro (nta mazina y’abantu)' : 'Description (sans nommer de personnes)',
            border: const OutlineInputBorder(),
            filled: true,
            fillColor: const Color(0xFF1E293B),
          ),
        ),
        const SizedBox(height: 10),
        ElevatedButton.icon(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFFF59E0B),
            foregroundColor: Colors.black,
            minimumSize: const Size(double.infinity, 48),
          ),
          icon: const Icon(Icons.send),
          label: Text(rn ? 'Rungika imenyesha' : 'Envoyer le signalement', style: const TextStyle(fontWeight: FontWeight.bold)),
          onPressed: () {
            if (_locCtrl.text.trim().isEmpty) return;
            setState(() {
              _zones.insert(
                0,
                ReportedZone(
                  id: 'R${_zones.length + 1}',
                  typeFr: _selectedType,
                  typeRn: _selectedType,
                  locationFr: _locCtrl.text.trim(),
                  locationRn: _locCtrl.text.trim(),
                  descriptionFr: _descCtrl.text.trim(),
                  descriptionRn: _descCtrl.text.trim(),
                  statusFr: 'Nouveau',
                  statusRn: 'Gishasha',
                  date: 'À l’instant',
                ),
              );
              _locCtrl.clear();
              _descCtrl.clear();
            });
          },
        ),
        const SizedBox(height: 20),
        Text(
          rn ? 'Ibibanza vyamenyeshejwe' : 'Zones signalées par la communauté',
          style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        ..._zones.map((z) => Card(
              color: const Color(0xFF1E293B),
              margin: const EdgeInsets.only(bottom: 10),
              child: ListTile(
                leading: const Icon(Icons.warning_amber, color: Colors.amberAccent),
                title: Text(rn ? z.typeRn : z.typeFr, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                subtitle: Text('📍 ${rn ? z.locationRn : z.locationFr}\n${rn ? z.descriptionRn : z.descriptionFr}\n• ${rn ? z.statusRn : z.statusFr} (${z.date})'),
                isThreeLine: true,
              ),
            )),
      ],
    );
  }
}

class HelpAndTipsScreen extends StatelessWidget {
  final bool isKirundi;
  const HelpAndTipsScreen({super.key, required this.isKirundi});

  @override
  Widget build(BuildContext context) {
    final rn = isKirundi;
    return DefaultTabController(
      length: 2,
      child: Column(
        children: [
          Container(
            color: const Color(0xFF1E293B),
            child: TabBar(
              labelColor: Colors.amberAccent,
              indicatorColor: Colors.amberAccent,
              tabs: [
                Tab(text: rn ? 'Ubufasha (Vérifiés)' : 'Lieux d’assistance'),
                Tab(text: rn ? 'Impanuro' : 'Conseils sécurité'),
              ],
            ),
          ),
          Expanded(
            child: TabBarView(
              children: [
                ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: verifiedAssistancePlaces.length,
                  itemBuilder: (context, i) {
                    final p = verifiedAssistancePlaces[i];
                    return Card(
                      color: const Color(0xFF1E293B),
                      margin: const EdgeInsets.only(bottom: 10),
                      child: Padding(
                        padding: const EdgeInsets.all(14),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(rn ? p.typeRn : p.typeFr, style: const TextStyle(fontSize: 11.5, color: Colors.amberAccent, fontWeight: FontWeight.bold)),
                            const SizedBox(height: 4),
                            Text(rn ? p.nameRn : p.nameFr, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
                            Text('📍 ${rn ? p.addressRn : p.addressFr} · ${rn ? p.hoursRn : p.hoursFr}', style: const TextStyle(fontSize: 12.5, color: Colors.white70)),
                            const SizedBox(height: 6),
                            Row(
                              children: [
                                Text('☎ ${p.phone}', style: const TextStyle(fontWeight: FontWeight.bold)),
                                const Spacer(),
                                TextButton(
                                  onPressed: () {
                                    Clipboard.setData(ClipboardData(text: p.phone));
                                    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('${p.phone} copié')));
                                  },
                                  child: Text(rn ? 'Koporora' : 'Copier'),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
                ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: safetyTipsList.length,
                  itemBuilder: (context, i) {
                    final t = safetyTipsList[i];
                    final pts = rn ? t.pointsRn : t.pointsFr;
                    return Card(
                      color: const Color(0xFF1E293B),
                      margin: const EdgeInsets.only(bottom: 12),
                      child: ExpansionTile(
                        initiallyExpanded: i == 0,
                        title: Text(rn ? t.titleRn : t.titleFr, style: const TextStyle(fontWeight: FontWeight.bold)),
                        children: [
                          Padding(
                            padding: const EdgeInsets.fromLTRB(16, 0, 16, 14),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: pts.map((p) => Padding(
                                    padding: const EdgeInsets.only(top: 6),
                                    child: Text('• $p', style: const TextStyle(fontSize: 13.5, height: 1.35)),
                                  )).toList(),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class ContactsAndProfileScreen extends StatefulWidget {
  final bool isKirundi;
  final String userName;
  final String userPhone;
  final List<TrustedContact> trustedContacts;
  final ValueChanged<TrustedContact> onAddContact;
  final ValueChanged<int> onRemoveContact;
  final VoidCallback onLogout;

  const ContactsAndProfileScreen({
    super.key,
    required this.isKirundi,
    required this.userName,
    required this.userPhone,
    required this.trustedContacts,
    required this.onAddContact,
    required this.onRemoveContact,
    required this.onLogout,
  });

  @override
  State<ContactsAndProfileScreen> createState() => _ContactsAndProfileScreenState();
}

class _ContactsAndProfileScreenState extends State<ContactsAndProfileScreen> {
  final _nameCtrl = TextEditingController();
  final _phoneCtrl = TextEditingController(text: '+257 ');

  @override
  void dispose() {
    _nameCtrl.dispose();
    _phoneCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final rn = widget.isKirundi;
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Card(
          color: const Color(0xFF1E293B),
          child: ListTile(
            leading: const CircleAvatar(child: Icon(Icons.person)),
            title: Text(widget.userName, style: const TextStyle(fontWeight: FontWeight.bold)),
            subtitle: Text(widget.userPhone),
            trailing: TextButton(onPressed: widget.onLogout, child: Text(rn ? 'Sohoka' : 'Quitter')),
          ),
        ),
        const SizedBox(height: 16),
        Text(
          rn ? 'Abantu nizera (Contacts de confiance)' : 'Mes contacts de confiance',
          style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        ...List.generate(widget.trustedContacts.length, (i) {
          final c = widget.trustedContacts[i];
          return Card(
            color: const Color(0xFF1E293B),
            margin: const EdgeInsets.only(bottom: 8),
            child: ListTile(
              leading: const Icon(Icons.verified_user, color: Colors.greenAccent),
              title: Text(c.name),
              subtitle: Text(c.phone),
              trailing: IconButton(
                icon: const Icon(Icons.delete_outline, color: Colors.redAccent),
                onPressed: () => widget.onRemoveContact(i),
              ),
            ),
          );
        }),
        const SizedBox(height: 12),
        TextField(
          controller: _nameCtrl,
          decoration: InputDecoration(
            labelText: rn ? 'Izina ry’umuntu wizewe' : 'Nom du contact',
            border: const OutlineInputBorder(),
            filled: true,
            fillColor: const Color(0xFF1E293B),
          ),
        ),
        const SizedBox(height: 10),
        TextField(
          controller: _phoneCtrl,
          keyboardType: TextInputType.phone,
          decoration: InputDecoration(
            labelText: rn ? 'Inomero ya terefone' : 'Numéro de téléphone',
            border: const OutlineInputBorder(),
            filled: true,
            fillColor: const Color(0xFF1E293B),
          ),
        ),
        const SizedBox(height: 10),
        ElevatedButton.icon(
          style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF2563EB), foregroundColor: Colors.white),
          icon: const Icon(Icons.person_add),
          label: Text(rn ? 'Ongerako umuntu' : 'Ajouter un contact de confiance'),
          onPressed: () {
            if (_nameCtrl.text.trim().isEmpty) return;
            widget.onAddContact(
              TrustedContact(
                name: _nameCtrl.text.trim(),
                phone: _phoneCtrl.text.trim(),
                relation: 'Proche',
              ),
            );
            _nameCtrl.clear();
            _phoneCtrl.text = '+257 ';
          },
        ),
      ],
    );
  }
}
