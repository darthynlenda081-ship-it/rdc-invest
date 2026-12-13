
import 'package:flutter/material.dart';

void main() { runApp(const AppRDC()); }

const rouge = Color(0xFFCE1126);
const jaune = Color(0xFFFCD116);
const bleu = Color(0xFF007FFF);

class Secteur {
  final String nom;
  final String emoji;
  final double evolution;
  final String rendement;
  final Color couleur;
  final String description;
  const Secteur({required this.nom, required this.emoji, required this.evolution, required this.rendement, required this.couleur, required this.description});
}

final List<Secteur> secteurs = [
  Secteur(nom: 'Transport', emoji: '🚌', evolution: 22, rendement: '22% / an', couleur: rouge, description: 'Bus et motos à Lubumbashi. Tu gagnes sur chaque course.'),
  Secteur(nom: 'Énergie solaire', emoji: '☀️', evolution: 20, rendement: '20% / an', couleur: jaune, description: 'Panneaux solaires à Goma. Les familles paient chaque mois.'),
  Secteur(nom: 'Agriculture', emoji: '🌾', evolution: 18, rendement: '18% / an', couleur: Colors.green, description: 'Manioc et maïs au Kongo Central. Récolte et vente.'),
  Secteur(nom: 'Commerce', emoji: '🛍️', evolution: 16, rendement: '16% / an', couleur: bleu, description: 'Commerce à Matadi. Achat et revente.'),
  Secteur(nom: 'Immobilier', emoji: '🏠', evolution: -4, rendement: '15% / an', couleur: Colors.grey, description: 'Maisons à Kinshasa. Loyer mensuel partagé.'),
];

class AppRDC extends StatelessWidget {
  const AppRDC({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, title: 'RDC Invest', theme: ThemeData(primaryColor: rouge, useMaterial3: true), home: const AuthPage());
  }
}

class AuthPage extends StatefulWidget {
  const AuthPage({super.key});
  @override
  State<AuthPage> createState() => _AuthPageState();
}

class _AuthPageState extends State<AuthPage> {
  bool inscription = true;
  final nomCtrl = TextEditingController();
  final telCtrl = TextEditingController();
  final mdpCtrl = TextEditingController();
  void entrer() {
    if (nomCtrl.text.isEmpty && inscription) { ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Mets ton nom d’abord'))); return; }
    Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => AccueilPage(nom: nomCtrl.text.isEmpty ? 'Investisseur' : nomCtrl.text)));
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(backgroundColor: Colors.white, body: SingleChildScrollView(padding: const EdgeInsets.all(20), child: Column(children: [
      const SizedBox(height: 40),
      Container(padding: const EdgeInsets.all(8), decoration: BoxDecoration(color: bleu, borderRadius: BorderRadius.circular(100)), child: Container(padding: const EdgeInsets.all(8), decoration: BoxDecoration(color: jaune, borderRadius: BorderRadius.circular(100)), child: Container(padding: const EdgeInsets.all(16), decoration: BoxDecoration(color: rouge, borderRadius: BorderRadius.circular(100)), child: const Text('🦌', style: TextStyle(fontSize: 60))))),
      const SizedBox(height: 12),
      const Text('RDC INVEST', style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold, color: rouge)),
      const Text('Avec Okapi, investis dans ton pays 🇨🇩'),
      const SizedBox(height: 24),
      Row(children: [Expanded(child: ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: inscription ? rouge : Colors.grey.shade300, foregroundColor: inscription ? Colors.white : Colors.black), onPressed: () => setState(() => inscription = true), child: const Text('S’inscrire'))), const SizedBox(width: 10), Expanded(child: ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: !inscription ? bleu : Colors.grey.shade300, foregroundColor: !inscription ? Colors.white : Colors.black), onPressed: () => setState(() => inscription = false), child: const Text('Se connecter')))]),
      const SizedBox(height: 20),
      if (inscription) TextField(controller: nomCtrl, decoration: const InputDecoration(labelText: 'Ton nom complet', border: OutlineInputBorder(), prefixIcon: Icon(Icons.person))),
      if (inscription) const SizedBox(height: 12),
      TextField(controller: telCtrl, keyboardType: TextInputType.phone, decoration: const InputDecoration(labelText: 'Numéro téléphone', border: OutlineInputBorder(), prefixIcon: Icon(Icons.phone))),
      const SizedBox(height: 12),
      TextField(controller: mdpCtrl, obscureText: true, decoration: const InputDecoration(labelText: 'Mot de passe', border: OutlineInputBorder(), prefixIcon: Icon(Icons.lock))),
      const SizedBox(height: 20),
      SizedBox(width: double.infinity, height: 50, child: ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: jaune, foregroundColor: Colors.black), onPressed: entrer, child: Text(inscription ? 'CRÉER MON COMPTE' : 'ENTRER', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)))),
    ])));
  }
}

class AccueilPage extends StatefulWidget {
  final String nom;
  const AccueilPage({super.key, required this.nom});
  @override
  State<AccueilPage> createState() => _AccueilPageState();
}

class _AccueilPageState extends State<AccueilPage> {
  int _index = 0;
  double solde = 0;
  String langue = 'Français';
  List<String> mesInvests = [];
  void deposer() async {
    final ctrl = TextEditingController();
    final v = await showDialog<String>(context: context, builder: (c) => AlertDialog(title: const Text('Déposer'), content: TextField(controller: ctrl, keyboardType: TextInputType.number, decoration: const InputDecoration(hintText: 'Ex: 50000', border: OutlineInputBorder())), actions: [TextButton(onPressed: () => Navigator.pop(c), child: const Text('Annuler')), ElevatedButton(onPressed: () => Navigator.pop(c, ctrl.text), child: const Text('Valider'))]));
    if (v != null && v.isNotEmpty) { setState(() => solde += double.tryParse(v) ?? 0); if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Déposé $v CDF'))); }
  }
  void faireInvest(Secteur s, double m, String operateur) {
    if (solde < m) { ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Solde insuffisant, dépose d’abord !'))); return; }
    setState(() { solde -= m; mesInvests.add('${s.nom} - ${m.toInt()} CDF via $operateur'); });
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Investi ${m.toInt()} CDF dans ${s.nom} avec $operateur !')));
  }
  @override
  Widget build(BuildContext context) {
    final pages = [HomeTab(solde: solde, onDeposer: deposer, onVoirSecteur: (s) => Navigator.push(context, MaterialPageRoute(builder: (_) => DetailSecteurPage(secteur: s, solde: solde, onInvestir: faireInvest)))), SecteursPage(onVoir: (s) => Navigator.push(context, MaterialPageRoute(builder: (_) => DetailSecteurPage(secteur: s, solde: solde, onInvestir: faireInvest)))), ProfilPage(nom: widget.nom, solde: solde, mesInvests: mesInvests, langue: langue, onLangue: (l) => setState(() => langue = l))];
    return Scaffold(appBar: AppBar(title: Row(children: [const Text('🦌 ', style: TextStyle(fontSize: 22)), Text('RDC Invest - ${widget.nom}')]), backgroundColor: rouge, foregroundColor: Colors.white), body: pages[_index], bottomNavigationBar: BottomNavigationBar(currentIndex: _index, selectedItemColor: rouge, unselectedItemColor: Colors.grey, type: BottomNavigationBarType.fixed, onTap: (i) => setState(() => _index = i), items: const [BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Accueil'), BottomNavigationBarItem(icon: Icon(Icons.pie_chart), label: 'Secteurs'), BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profil')]));
  }
}

class HomeTab extends StatelessWidget {
  final double solde;
  final VoidCallback onDeposer;
  final Function(Secteur) onVoirSecteur;
  const HomeTab({super.key, required this.solde, required this.onDeposer, required this.onVoirSecteur});
  @override
  Widget build(BuildContext context) {
    final top = secteurs.where((s) => s.evolution > 0).toList()..sort((a, b) => b.evolution.compareTo(a.evolution));
    return SingleChildScrollView(padding: const EdgeInsets.all(16), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Container(width: double.infinity, padding: const EdgeInsets.all(20), decoration: BoxDecoration(gradient: const LinearGradient(colors: [rouge, jaune, bleu]), borderRadius: BorderRadius.circular(16)), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [const Text('🦌 Bienvenue !', style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)), const Text('Investis dans les secteurs qui montent', style: TextStyle(color: Colors.white)), const SizedBox(height: 12), Text('Solde: ${solde.toInt()} CDF', style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold))])),
      const SizedBox(height: 16),
      Row(children: [Expanded(child: ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: rouge), onPressed: onDeposer, child: const Text('Déposer', style: TextStyle(color: Colors.white)))), const SizedBox(width: 10), Expanded(child: ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: bleu), onPressed: () {}, child: const Text('Retirer', style: TextStyle(color: Colors.white))))]),
      const SizedBox(height: 20),
      const Text('🔥 Secteurs en Tendance', style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold)),
      const SizedBox(height: 12),
      SizedBox(height: 150, child: ListView(scrollDirection: Axis.horizontal, children: top.map((s) => GestureDetector(onTap: () => onVoirSecteur(s), child: Container(width: 140, margin: const EdgeInsets.only(right: 12), padding: const EdgeInsets.all(12), decoration: BoxDecoration(color: s.couleur, borderRadius: BorderRadius.circular(16)), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(s.emoji, style: const TextStyle(fontSize: 40)), const Spacer(), Text(s.nom, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)), Text('+${s.evolution.toInt()}% 📈', style: const TextStyle(color: Colors.white))])))).toList())),
      const SizedBox(height: 20),
      const Text('Tous les secteurs - Appuie pour investir', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
      ...secteurs.map((s) => Card(child: ListTile(leading: Text(s.emoji, style: const TextStyle(fontSize: 28)), title: Text(s.nom), subtitle: Text(s.rendement), trailing: Text(s.evolution > 0 ? '+${s.evolution.toInt()}% ⬆️' : '${s.evolution.toInt()}% ⬇️', style: TextStyle(color: s.evolution > 0 ? Colors.green : Colors.red, fontWeight: FontWeight.bold)), onTap: () => onVoirSecteur(s)))),
    ]));
  }
}

class SecteursPage extends StatelessWidget {
  final Function(Secteur) onVoir;
  const SecteursPage({super.key, required this.onVoir});
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(padding: const EdgeInsets.all(16), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      const Text('📊 Secteurs', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
      const SizedBox(height: 8),
      Container(padding: const EdgeInsets.all(12), decoration: BoxDecoration(color: Colors.green.shade50, borderRadius: BorderRadius.circular(12), border: Border.all(color: Colors.green)), child: const Row(children: [Text('🏆 ', style: TextStyle(fontSize: 24)), Expanded(child: Text('TOP : Transport +22% - Le meilleur en ce moment !', style: TextStyle(fontWeight: FontWeight.bold)))])),
      const SizedBox(height: 10),
      Container(padding: const EdgeInsets.all(12), decoration: BoxDecoration(color: Colors.red.shade50, borderRadius: BorderRadius.circular(12), border: Border.all(color: Colors.red)), child: const Row(children: [Text('📉 ', style: TextStyle(fontSize: 24)), Expanded(child: Text('EN BAISSE : Immobilier -4% - Attention', style: TextStyle(fontWeight: FontWeight.bold)))])),
      const SizedBox(height: 20),
      const Text('Graphique des secteurs', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
      const SizedBox(height: 16),
      ...secteurs.map((s) {
        final largeur = (s.evolution.abs() / 22 * 200).clamp(20.0, 200.0);
        return GestureDetector(onTap: () => onVoir(s), child: Padding(padding: const EdgeInsets.only(bottom: 14), child: Row(children: [SizedBox(width: 110, child: Text('${s.emoji} ${s.nom}', style: const TextStyle(fontWeight: FontWeight.bold))), Container(width: largeur, height: 28, decoration: BoxDecoration(color: s.evolution >= 0 ? Colors.green : Colors.red, borderRadius: BorderRadius.circular(8))), const SizedBox(width: 8), Text(s.evolution >= 0 ? '+${s.evolution.toInt()}%' : '${s.evolution.toInt()}%', style: const TextStyle(fontWeight: FontWeight.bold))])));
      }),
      const SizedBox(height: 10),
      const Text('Appuie sur un secteur pour investir 👆', style: TextStyle(color: Colors.grey)),
    ]));
  }
}

class DetailSecteurPage extends StatefulWidget {
  final Secteur secteur;
  final double solde;
  final Function(Secteur, double, String) onInvestir;
  const DetailSecteurPage({super.key, required this.secteur, required this.solde, required this.onInvestir});
  @override
  State<DetailSecteurPage> createState() => _DetailSecteurPageState();
}

class _DetailSecteurPageState extends State<DetailSecteurPage> {
  double montant = 50000;
  String operateur = 'Orange Money 🟠';
  final operateurs = ['Orange Money 🟠', 'Airtel Money 🔴', 'M-Pesa 🟢', 'Afrimoney 🔵'];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.secteur.nom), backgroundColor: widget.secteur.couleur, foregroundColor: Colors.white),
      body: SingleChildScrollView(padding: const EdgeInsets.all(16), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Center(child: Text(widget.secteur.emoji, style: const TextStyle(fontSize: 80))),
        Center(child: Text(widget.secteur.nom, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold))),
        const SizedBox(height: 8),
        Center(child: Text('${widget.secteur.rendement} - ${widget.secteur.evolution >= 0 ? '+${widget.secteur.evolution.toInt()}% ⬆️' : '${widget.secteur.evolution.toInt()}% ⬇️'}', style: const TextStyle(fontSize: 18, color: Colors.green, fontWeight: FontWeight.bold))),
        const SizedBox(height: 12),
        Text(widget.secteur.description, style: const TextStyle(fontSize: 16)),
        const SizedBox(height: 20),
        Text('Ton solde: ${widget.solde.toInt()} CDF'),
        const SizedBox(height: 10),
        Text('Montant: ${montant.toInt()} CDF', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        Slider(min: 10000, max: 500000, divisions: 49, value: montant, onChanged: (v) => setState(() => montant = v)),
        const SizedBox(height: 10),
        const Text('Choisis ton mode de paiement :', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        ...operateurs.map((op) => Card(color: operateur == op ? jaune : Colors.white, child: RadioListTile<String>(title: Text(op, style: const TextStyle(fontWeight: FontWeight.bold)), value: op, groupValue: operateur, onChanged: (v) { if (v != null) setState(() => operateur = v); }))),
        const SizedBox(height: 20),
        SizedBox(width: double.infinity, height: 50, child: ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: rouge), onPressed: () { widget.onInvestir(widget.secteur, montant, operateur); Navigator.pop(context); }, child: Text('Investir ${montant.toInt()} CDF avec $operateur', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)))),
      ])),
    );
  }
}

class ProfilPage extends StatelessWidget {
  final String nom;
  final double solde;
  final List<String> mesInvests;
  final String langue;
  final Function(String) onLangue;
  const ProfilPage({super.key, required this.nom, required this.solde, required this.mesInvests, required this.langue, required this.onLangue});
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(padding: const EdgeInsets.all(16), child: Column(children: [
      const Text('🦌', style: TextStyle(fontSize: 70)),
      Text(nom, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
      Text('Solde: ${solde.toInt()} CDF', style: const TextStyle(color: rouge)),
      const SizedBox(height: 20),
      const Align(alignment: Alignment.centerLeft, child: Text('Langue / Langue na yo', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16))),
      const SizedBox(height: 8),
      Row(children: [ChoiceChip(label: const Text('Français'), selected: langue == 'Français', onSelected: (_) => onLangue('Français')), const SizedBox(width: 8), ChoiceChip(label: const Text('Lingala'), selected: langue == 'Lingala', onSelected: (_) => onLangue('Lingala'))]),
      const SizedBox(height: 20),
      const Align(alignment: Alignment.centerLeft, child: Text('Mes investissements', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16))),
      if (mesInvests.isEmpty) const Padding(padding: EdgeInsets.only(top: 8), child: Text('Aucun investissement pour l’instant')),
      ...mesInvests.map((m) => ListTile(leading: const Icon(Icons.check_circle, color: Colors.green), title: Text(m))),
      const SizedBox(height: 20),
      const Text('RDC Invest - Rouge Jaune Bleu 🇨🇩', style: TextStyle(color: Colors.grey)),
    ]));
  }
}
