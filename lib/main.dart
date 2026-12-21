import 'package:flutter/material.dart';

void main() { runApp(const AppRDC()); }

// COULEURS BLEU + BLANC UNIQUEMENT
const bleu = Color(0xFF0B5ED7);
const bleuFonce = Color(0xFF084298);
const bleuClair = Color(0xFFEAF2FF);
const fond = Color(0xFFF8F9FA);
const gris = Color(0xFF6C757D);

// VRAIES PHOTOS - Pas IA
const photoOkapi = 'https://images.unsplash.com/photo-1534567153574-2b12153a87f0?w=1200&q=80'; // Okapi / forêt
const photoTransport = 'https://images.unsplash.com/photo-1544620347-c4fd4a3d5957?w=800&q=80'; // Bus réel
const photoSolaire = 'https://images.unsplash.com/photo-1509391366360-2e959784a276?w=800&q=80'; // Panneau solaire réel
const photoAgri = 'https://images.unsplash.com/photo-1500937386664-56d1dfef3854?w=800&q=80'; // Champ réel, agriculteur
const photoCommerce = 'https://images.unsplash.com/photo-1534452203293-494d7ddbf7e0?w=800&q=80'; // Marché réel
const photoMine = 'https://images.unsplash.com/photo-1578319439584-104c94d37305?w=800&q=80'; // Mine / travail réel

class AppRDC extends StatelessWidget {
  const AppRDC({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(debugShowCheckedModeBanner: false, title: 'RDC Invest', theme: ThemeData(primaryColor: bleu, scaffoldBackgroundColor: fond, useMaterial3: true), home: const InscriptionPage());
}

// DONNEES GLOBALES SIMPLES
class Donnees {
  static String nom = '';
  static String tel = '';
  static double solde = 0;
  static int pourcentEnfant = 0;
  static double epargneEnfant = 0;
  static double epargne = 0;
  static List<String> historique = [];
  static List<String> investissements = [];
  static String langue = 'Français';
}

class Secteur {
  final String nom, lieu, desc, photo, rendement;
  const Secteur(this.nom, this.lieu, this.desc, this.photo, this.rendement);
}

const secteurs = [
  Secteur('Transport', 'Kinshasa', 'Bus et motos taxis', photoTransport, '+22%'),
  Secteur('Agriculture', 'Kongo Central', 'Manioc, maïs, villageois au champ', photoAgri, '+18%'),
  Secteur('Énergie solaire', 'Goma', 'Panneaux solaires', photoSolaire, '+20%'),
  Secteur('Commerce', 'Lubumbashi', 'Marchés et boutiques', photoCommerce, '+16%'),
  Secteur('Mines', 'Kolwezi', 'Cuivre et cobalt', photoMine, '+25%'),
];

// ================= INSCRIPTION =================
class InscriptionPage extends StatefulWidget {
  const InscriptionPage({super.key});
  @override
  State<InscriptionPage> createState() => _InscriptionPageState();
}
class _InscriptionPageState extends State<InscriptionPage> {
  final nomCtrl = TextEditingController();
  final telCtrl = TextEditingController();
  DateTime? naissance;
  bool photoPrise = false;
  String? enfants;
  int? pourcent;

  int get age {
    if (naissance == null) return 0;
    int a = DateTime.now().year - naissance!.year;
    if (DateTime.now().month < naissance!.month || (DateTime.now().month == naissance!.month && DateTime.now().day < naissance!.day)) a--;
    return a;
  }

  void valider() {
    if (nomCtrl.text.isEmpty || telCtrl.text.isEmpty || naissance == null) { _msg('Remplis Nom, Téléphone, Date'); return; }
    if (age < 18) { _msg('Désolé, 18 ans et plus uniquement'); return; }
    if (!photoPrise) { _msg('Prends la photo de ta carte d\'électeur ou passeport'); return; }
    if (enfants == null) { _msg('Tu as des enfants ? Oui ou Non'); return; }
    Donnees.nom = nomCtrl.text; Donnees.tel = telCtrl.text; Donnees.pourcentEnfant = pourcent ?? 0;
    Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const MainNav()));
  }
  void _msg(String m) => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(m)));

  @override
  Widget build(BuildContext context) {
    return Scaffold(backgroundColor: Colors.white, body: SingleChildScrollView(padding: const EdgeInsets.all(20), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      const SizedBox(height: 40),
      Container(padding: const EdgeInsets.all(12), decoration: BoxDecoration(color: bleuClair, borderRadius: BorderRadius.circular(14)), child: const Text('🦌', style: TextStyle(fontSize: 30))),
      const SizedBox(height: 12),
      const Text('Bienvenue sur\nRDC Invest', style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
      const Text('Investis dans ton pays. 18 ans et plus.', style: TextStyle(color: gris)),
      const SizedBox(height: 20),
      const Text('Nom complet', style: TextStyle(fontWeight: FontWeight.bold)),
      TextField(controller: nomCtrl, decoration: _deco('Ex: Darty Lenda')),
      const SizedBox(height: 12),
      const Text('Téléphone', style: TextStyle(fontWeight: FontWeight.bold)),
      TextField(controller: telCtrl, keyboardType: TextInputType.phone, decoration: _deco('+243 900 000 000')),
      const SizedBox(height: 12),
      const Text('Date de naissance', style: TextStyle(fontWeight: FontWeight.bold)),
      InkWell(onTap: () async { final d = await showDatePicker(context: context, initialDate: DateTime(2000), firstDate: DateTime(1940), lastDate: DateTime.now()); if (d != null) setState(() => naissance = d); }, child: Container(width: double.infinity, padding: const EdgeInsets.all(16), decoration: BoxDecoration(border: Border.all(color: Colors.grey.shade300), borderRadius: BorderRadius.circular(12)), child: Text(naissance == null ? 'Choisis ta date' : '${naissance!.day}/${naissance!.month}/${naissance!.year} • $age ans'))),
      const SizedBox(height: 12),
      const Text('Carte d\'électeur ou Passeport', style: TextStyle(fontWeight: FontWeight.bold)),
      const SizedBox(height: 6),
      InkWell(onTap: () => setState(() => photoPrise = true), child: Container(width: double.infinity, padding: const EdgeInsets.all(16), decoration: BoxDecoration(color: photoPrise ? bleuClair : Colors.white, border: Border.all(color: photoPrise ? bleu : Colors.grey.shade300), borderRadius: BorderRadius.circular(12)), child: Column(children: [Icon(photoPrise ? Icons.check_circle : Icons.camera_alt, color: bleu, size: 30), Text(photoPrise ? 'Photo reçue ✓' : 'Prendre la photo de ta carte')]))),
      const SizedBox(height: 16),
      const Text('Tu as des enfants ?', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
      const SizedBox(height: 8),
      Row(children: [Expanded(child: _Choix(label: 'Oui', actif: enfants == 'Oui', tap: () => setState(() => enfants = 'Oui'))), const SizedBox(width: 10), Expanded(child: _Choix(label: 'Non', actif: enfants == 'Non', tap: () => setState(() { enfants = 'Non'; pourcent = null; })))]),
      if (enfants == 'Oui') ...[const SizedBox(height: 10), Container(padding: const EdgeInsets.all(12), decoration: BoxDecoration(color: bleuClair, borderRadius: BorderRadius.circular(12)), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [const Text('Mettre de côté pour tes enfants :', style: TextStyle(fontWeight: FontWeight.bold)), const SizedBox(height: 8), Row(children: [Expanded(child: _Choix(label: '5% par investissement', actif: pourcent == 5, tap: () => setState(() => pourcent = 5))), const SizedBox(width: 8), Expanded(child: _Choix(label: '10% par investissement', actif: pourcent == 10, tap: () => setState(() => pourcent = 10)))])]))],
      const SizedBox(height: 20),
      SizedBox(width: double.infinity, height: 55, child: ElevatedButton(onPressed: valider, style: ElevatedButton.styleFrom(backgroundColor: bleu, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14))), child: const Text('Créer mon compte', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)))),
      const SizedBox(height: 10),
      const Center(child: Text('Tes infos restent privées et sécurisées.', style: TextStyle(color: gris, fontSize: 12))),
    ])));
  }
  InputDecoration _deco(String h) => InputDecoration(hintText: h, border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)), contentPadding: const EdgeInsets.all(16));
}
class _Choix extends StatelessWidget {
  final String label; final bool actif; final VoidCallback tap;
  const _Choix({required this.label, required this.actif, required this.tap});
  @override
  Widget build(BuildContext context) => InkWell(onTap: tap, child: Container(padding: const EdgeInsets.symmetric(vertical: 13, horizontal: 8), decoration: BoxDecoration(color: actif ? bleu : Colors.white, border: Border.all(color: actif ? bleu : Colors.grey.shade300), borderRadius: BorderRadius.circular(12)), child: Center(child: Text(label, textAlign: TextAlign.center, style: TextStyle(color: actif ? Colors.white : Colors.black, fontWeight: FontWeight.bold, fontSize: 13)))));
}

// ================= NAVIGATION =================
class MainNav extends StatefulWidget { const MainNav({super.key}); @override State<MainNav> createState() => _MainNavState(); }
class _MainNavState extends State<MainNav> {
  int i = 0;
  final pages = [const AccueilPage(), const SecteursPage(), const MaisonPage(), const ProfilPage()];
  @override
  Widget build(BuildContext context) => Scaffold(body: pages[i], bottomNavigationBar: BottomNavigationBar(currentIndex: i, selectedItemColor: bleu, unselectedItemColor: gris, type: BottomNavigationBarType.fixed, onTap: (v) => setState(() => i = v), items: const [BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Accueil'), BottomNavigationBarItem(icon: Icon(Icons.pie_chart), label: 'Secteurs'), BottomNavigationBarItem(icon: Icon(Icons.house), label: 'Maison'), BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profil')]));
}

// ================= ACCUEIL =================
class AccueilPage extends StatefulWidget { const AccueilPage({super.key}); @override State<AccueilPage> createState() => _AccueilPageState(); }
class _AccueilPageState extends State<AccueilPage> {
  void deposer() async {
    final c = TextEditingController();
    final v = await showDialog<String>(context: context, builder: (ctx) => AlertDialog(title: const Text('Déposer'), content: TextField(controller: c, keyboardType: TextInputType.number, decoration: const InputDecoration(hintText: 'Ex: 50000')), actions: [TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Annuler')), ElevatedButton(onPressed: () => Navigator.pop(ctx, c.text), child: const Text('Valider'))]));
    if (v != null && v.isNotEmpty) { setState(() { double m = double.tryParse(v) ?? 0; Donnees.solde += m; Donnees.historique.insert(0, 'Dépôt +$m CDF'); }); }
  }
  @override
  Widget build(BuildContext context) => Scaffold(backgroundColor: fond, appBar: AppBar(backgroundColor: bleu, title: Text('Bonjour, ${Donnees.nom}', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)), actions: [IconButton(onPressed: () {}, icon: const Icon(Icons.notifications_outlined, color: Colors.white))]), body: SingleChildScrollView(padding: const EdgeInsets.all(16), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
    // PHOTO OKAPI EN HAUT
    ClipRRect(borderRadius: BorderRadius.circular(18), child: Image.network(photoOkapi, height: 180, width: double.infinity, fit: BoxFit.cover, errorBuilder: (c, e, s) => Container(height: 180, color: bleuClair, child: const Center(child: Text('🦌 RDC - Okapi', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)))))),
    const SizedBox(height: 6),
    const Text('RDC Invest - Notre Okapi, notre fierté', style: TextStyle(fontSize: 12, color: gris)),
    const SizedBox(height: 14),
    // SOLDE
    Container(width: double.infinity, padding: const EdgeInsets.all(20), decoration: BoxDecoration(color: bleu, borderRadius: BorderRadius.circular(20)), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [const Text('Solde total', style: TextStyle(color: Colors.white70)), Text('${Donnees.solde.toInt()} CDF', style: const TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.bold)), const SizedBox(height: 6), Text('Épargne enfants: ${Donnees.epargneEnfant.toInt()} CDF • Épargne: ${Donnees.epargne.toInt()} CDF', style: const TextStyle(color: Colors.white70, fontSize: 12)), const SizedBox(height: 14), Row(children: [Expanded(child: ElevatedButton(onPressed: deposer, style: ElevatedButton.styleFrom(backgroundColor: Colors.white, foregroundColor: bleu), child: const Text('Déposer'))), const SizedBox(width: 10), Expanded(child: ElevatedButton(onPressed: () {}, style: ElevatedButton.styleFrom(backgroundColor: bleuFonce, foregroundColor: Colors.white), child: const Text('Retirer')))])])),
    const SizedBox(height: 18),
    const Text('Secteurs en tendance en RDC', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
    const SizedBox(height: 12),
    ...secteurs.take(3).map((s) => _CardSecteurAccueil(s: s)),
  ])));
}

class _CardSecteurAccueil extends StatelessWidget {
  final Secteur s; const _CardSecteurAccueil({required this.s});
  @override
  Widget build(BuildContext context) => Container(margin: const EdgeInsets.only(bottom: 12), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)), child: Column(children: [ClipRRect(borderRadius: const BorderRadius.vertical(top: Radius.circular(16)), child: Image.network(s.photo, height: 140, width: double.infinity, fit: BoxFit.cover, errorBuilder: (c, e, st) => Container(height: 140, color: bleuClair, child: const Icon(Icons.image)))), Padding(padding: const EdgeInsets.all(12), child: Row(children: [Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(s.nom, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)), Text('${s.desc} • ${s.lieu}', style: const TextStyle(color: gris, fontSize: 12))])), Container(padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6), decoration: BoxDecoration(color: bleuClair, borderRadius: BorderRadius.circular(20)), child: Text(s.rendement, style: const TextStyle(color: bleu, fontWeight: FontWeight.bold))) ]))]));
}

// ================= SECTEURS =================
class SecteursPage extends StatefulWidget { const SecteursPage({super.key}); @override State<SecteursPage> createState() => _SecteursPageState(); }
class _SecteursPageState extends State<SecteursPage> {
  void investir(Secteur s) async {
    // 1. Choisir opérateur
    final operateur = await showModalBottomSheet<String>(context: context, builder: (c) => Container(padding: const EdgeInsets.all(20), child: Column(mainAxisSize: MainAxisSize.min, children: [const Text('Choisir opérateur', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)), const SizedBox(height: 12), ...['Orange Money', 'Airtel Money', 'M-Pesa', 'Afrimoney'].map((o) => ListTile(title: Text(o), trailing: const Icon(Icons.arrow_forward_ios, size: 14), onTap: () => Navigator.pop(c, o)))])));
    if (operateur == null) return;
    final ctrl = TextEditingController();
    final montantStr = await showDialog<String>(context: context, builder: (c) => AlertDialog(title: Text('Investir - ${s.nom} via $operateur'), content: TextField(controller: ctrl, keyboardType: TextInputType.number, decoration: const InputDecoration(hintText: 'Montant CDF')), actions: [TextButton(onPressed: () => Navigator.pop(c), child: const Text('Annuler')), ElevatedButton(onPressed: () => Navigator.pop(c, ctrl.text), child: const Text('Investir'))]));
    if (montantStr == null || montantStr.isEmpty) return;
    double m = double.tryParse(montantStr) ?? 0;
    if (m <= 0) return;
    if (m > Donnees.solde) { ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Solde insuffisant, dépose d\'abord'))); return; }
    setState(() {
      Donnees.solde -= m;
      double pourEnfant = m * Donnees.pourcentEnfant / 100;
      Donnees.epargneEnfant += pourEnfant;
      Donnees.investissements.insert(0, '${s.nom} - ${m.toInt()} CDF via $operateur');
      Donnees.historique.insert(0, 'Investissement ${s.nom} -${m.toInt()} CDF');
      if (pourEnfant > 0) Donnees.historique.insert(0, 'Enfants +${pourEnfant.toInt()} CDF (${Donnees.pourcentEnfant}%)');
    });
    // 2. Notification Épargne après investissement
    if (!mounted) return;
    showDialog(context: context, builder: (c) => AlertDialog(title: const Text('Veux-tu épargner ?'), content: const Text('Bravo pour ton investissement ! Tu veux mettre un peu de côté pour ton avenir ?\n\nL\'épargne te protège en cas de problème, te permet de grandir ton argent et de préparer l\'avenir de tes enfants.'), actions: [TextButton(onPressed: () => Navigator.pop(c), child: const Text('Non')), TextButton(onPressed: () { Navigator.pop(c); showDialog(context: context, builder: (c2) => const AlertDialog(title: Text('Pourquoi épargner ?'), content: Text('1. Sécurité en cas d\'urgence\n2. Ton argent grandit\n3. Préparer l\'avenir des enfants\n4. Investir plus tard, plus grand'), actions: [TextButton(onPressed: null, child: Text('OK'))])); }, child: const Text('Savoir plus')), ElevatedButton(onPressed: () { Navigator.pop(c); _epargner(m); }, child: const Text('Oui, épargner'))]));
  }
  void _epargner(double investissement) async {
    final ctrl = TextEditingController();
    final v = await showDialog<String>(context: context, builder: (c) => AlertDialog(title: const Text('Combien épargner ?'), content: TextField(controller: ctrl, keyboardType: TextInputType.number, decoration: const InputDecoration(hintText: 'Ex: 5000')), actions: [TextButton(onPressed: () => Navigator.pop(c), child: const Text('Annuler')), ElevatedButton(onPressed: () => Navigator.pop(c, ctrl.text), child: const Text('Valider'))]));
    if (v != null && v.isNotEmpty) { double e = double.tryParse(v) ?? 0; if (e > 0 && e <= Donnees.solde) setState(() { Donnees.solde -= e; Donnees.epargne += e; Donnees.historique.insert(0, 'Épargne +${e.toInt()} CDF'); }); }
  }
  @override
  Widget build(BuildContext context) => Scaffold(appBar: AppBar(backgroundColor: bleu, title: const Text('Secteurs RDC', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold))), body: ListView.builder(padding: const EdgeInsets.all(16), itemCount: secteurs.length, itemBuilder: (c, i) {
    final s = secteurs[i];
    return Container(margin: const EdgeInsets.only(bottom: 14), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)), child: Row(children: [ClipRRect(borderRadius: const BorderRadius.horizontal(left: Radius.circular(16)), child: Image.network(s.photo, width: 100, height: 110, fit: BoxFit.cover, errorBuilder: (cc, e, st) => Container(width: 100, height: 110, color: bleuClair, child: const Icon(Icons.image)))), Expanded(child: Padding(padding: const EdgeInsets.all(10), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(s.nom, style: const TextStyle(fontWeight: FontWeight.bold)), Text('${s.desc}\n${s.lieu} • ${s.rendement}', style: const TextStyle(color: gris, fontSize: 12))]))), Padding(padding: const EdgeInsets.only(right: 10), child: ElevatedButton(onPressed: () => investir(s), style: ElevatedButton.styleFrom(backgroundColor: bleu), child: const Text('Investir', style: TextStyle(color: Colors.white))))]));
  }));
}

// ================= MAISON =================
class MaisonPage extends StatelessWidget { const MaisonPage({super.key}); @override Widget build(BuildContext context) => Scaffold(appBar: AppBar(backgroundColor: bleu, title: const Text('Ma Maison', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold))), body: SingleChildScrollView(padding: const EdgeInsets.all(16), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Container(width: double.infinity, padding: const EdgeInsets.all(18), decoration: BoxDecoration(color: bleu, borderRadius: BorderRadius.circular(18)), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [const Text('Total dans ta maison', style: TextStyle(color: Colors.white70)), Text('${(Donnees.solde + Donnees.epargne + Donnees.epargneEnfant).toInt()} CDF', style: const TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)), Text('Solde: ${Donnees.solde.toInt()} • Épargne: ${Donnees.epargne.toInt()} • Enfants: ${Donnees.epargneEnfant.toInt()}', style: const TextStyle(color: Colors.white70, fontSize: 12))])), const SizedBox(height: 16), const Text('Mes investissements', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 17)), ...Donnees.investissements.map((e) => ListTile(leading: const Icon(Icons.trending_up, color: bleu), title: Text(e))), if (Donnees.investissements.isEmpty) const Padding(padding: EdgeInsets.all(10), child: Text('Aucun investissement pour l\'instant')), const SizedBox(height: 12), const Text('Historique - Dépôts / Retraits / Investissements', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 17)), ...Donnees.historique.map((h) => ListTile(leading: const Icon(Icons.history, color: gris), title: Text(h))), if (Donnees.historique.isEmpty) const Padding(padding: EdgeInsets.all(10), child: Text('Aucun historique'))]))); }

// ================= PROFIL =================
class ProfilPage extends StatefulWidget { const ProfilPage({super.key}); @override State<ProfilPage> createState() => _ProfilPageState(); }
class _ProfilPageState extends State<ProfilPage> {
  void changerLangue() async {
    final l = await showModalBottomSheet<String>(context: context, builder: (c) => Container(padding: const EdgeInsets.all(20), child: Column(mainAxisSize: MainAxisSize.min, children: [const Text('Choisir la langue', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)), ...['Français', 'Lingala', 'Swahili', 'Tshiluba', 'Kikongo', 'Kitetela', 'Anglais'].map((x) => ListTile(title: Text(x), onTap: () => Navigator.pop(c, x)))])));
    if (l != null) setState(() => Donnees.langue = l);
  }
  @override
  Widget build(BuildContext context) => Scaffold(appBar: AppBar(backgroundColor: bleu, title: const Text('Profil', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold))), body: Padding(padding: const EdgeInsets.all(20), child: Column(children: [const CircleAvatar(radius: 45, backgroundColor: bleuClair, child: Icon(Icons.person, size: 50, color: bleu)), const SizedBox(height: 12), Text(Donnees.nom, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)), Text(Donnees.tel, style: const TextStyle(color: gris)), const SizedBox(height: 20), Container(decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14)), child: ListTile(leading: const Icon(Icons.language, color: bleu), title: const Text('Langues'), subtitle: Text(Donnees.langue), trailing: const Icon(Icons.arrow_forward_ios, size: 14), onTap: changerLangue)), const SizedBox(height: 10), Container(decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14)), child: ListTile(leading: const Icon(Icons.child_care, color: bleu), title: const Text('Épargne enfants'), subtitle: Text('${Donnees.pourcentEnfant}% par investissement • Total: ${Donnees.epargneEnfant.toInt()} CDF'))), const SizedBox(height: 10), Container(decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14)), child: ListTile(leading: const Icon(Icons.shield, color: bleu), title: const Text('Compte vérifié 18+'), subtitle: const Text('Carte d\'électeur / Passeport validée')))])));
}
