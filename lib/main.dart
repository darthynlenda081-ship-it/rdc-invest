
import 'package:flutter/material.dart';

void main() {
  runApp(const AppRDC());
}

class Projet {
  final String titre;
  final String rendement;
  final String montant;
  final String description;
  const Projet({required this.titre, required this.rendement, required this.montant, required this.description});
}

final List<Projet> projets = [
  Projet(titre: 'Agriculture - Kongo Central', rendement: '18% / an', montant: '50 000 CDF', description: 'Projet agricole pour cultiver et vendre du manioc et du maïs au Kongo Central. Revenus partagés chaque mois.'),
  Projet(titre: 'Immobilier - Kinshasa', rendement: '15% / an', montant: '100 000 CDF', description: 'Construction et location de maisons à Kinshasa. Loyer mensuel partagé avec les investisseurs.'),
  Projet(titre: 'Transport - Lubumbashi', rendement: '22% / an', montant: '25 000 CDF', description: 'Achat de motos et bus pour le transport à Lubumbashi. Tu gagnes sur chaque course.'),
  Projet(titre: 'Énergie solaire - Goma', rendement: '20% / an', montant: '75 000 CDF', description: 'Installation de panneaux solaires à Goma. Les familles paient l’électricité chaque mois.'),
  Projet(titre: 'Commerce - Matadi', rendement: '16% / an', montant: '30 000 CDF', description: 'Commerce de produits importés à Matadi. Vente et bénéfice partagé.'),
];

class AppRDC extends StatelessWidget {
  const AppRDC({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'RDC Invest',
      theme: ThemeData(primarySwatch: Colors.green, useMaterial3: true),
      home: const AccueilPage(),
    );
  }
}

class AccueilPage extends StatefulWidget {
  const AccueilPage({super.key});
  @override
  State<AccueilPage> createState() => _AccueilPageState();
}

class _AccueilPageState extends State<AccueilPage> {
  int _index = 0;
  double solde = 0;
  List<String> mesInvests = [];

  void deposer() async {
    final ctrl = TextEditingController();
    final val = await showDialog<String>(
      context: context,
      builder: (c) => AlertDialog(
        title: const Text('Déposer'),
        content: TextField(controller: ctrl, keyboardType: TextInputType.number, decoration: const InputDecoration(hintText: 'Ex: 50000', border: OutlineInputBorder())),
        actions: [
          TextButton(onPressed: () => Navigator.pop(c), child: const Text('Annuler')),
          ElevatedButton(onPressed: () => Navigator.pop(c, ctrl.text), child: const Text('Valider')),
        ],
      ),
    );
    if (val != null && val.isNotEmpty) {
      setState(() => solde += double.tryParse(val) ?? 0);
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Tu as déposé $val CDF')));
    }
  }

  void investirDans(Projet p, double montant) {
    if (solde < montant) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Solde insuffisant, dépose d’abord !')));
      return;
    }
    setState(() {
      solde -= montant;
      mesInvests.add('${p.titre} - ${montant.toInt()} CDF');
    });
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Investi ${montant.toInt()} CDF dans ${p.titre} !')));
  }

  @override
  Widget build(BuildContext context) {
    final pages = [HomeTab(solde: solde, onDeposer: deposer, onInvestir: investirDans), InvestirPage(solde: solde, onInvestir: investirDans), ProjetsPage(onInvestir: investirDans), ProfilPage(mesInvests: mesInvests, solde: solde)];
    return Scaffold(
      appBar: AppBar(title: const Text('RDC Invest'), backgroundColor: Colors.green, foregroundColor: Colors.white),
      body: pages[_index],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _index,
        selectedItemColor: Colors.green,
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,
        onTap: (i) => setState(() => _index = i),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Accueil'),
          BottomNavigationBarItem(icon: Icon(Icons.trending_up), label: 'Investir'),
          BottomNavigationBarItem(icon: Icon(Icons.business), label: 'Projets'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profil'),
        ],
      ),
    );
  }
}

class HomeTab extends StatelessWidget {
  final double solde;
  final VoidCallback onDeposer;
  final Function(Projet, double) onInvestir;
  const HomeTab({super.key, required this.solde, required this.onDeposer, required this.onInvestir});
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(color: Colors.green, borderRadius: BorderRadius.circular(16)),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Bienvenue sur RDC Invest', style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
                SizedBox(height: 8),
                Text('Investis dans les projets congolais en toute confiance.', style: TextStyle(color: Colors.white)),
              ],
            ),
          ),
          const SizedBox(height: 20),
          const Text('Solde', style: TextStyle(fontSize: 16, color: Colors.grey)),
          Text('${solde.toInt()} CDF', style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(child: ElevatedButton(onPressed: onDeposer, child: const Text('Déposer'))),
              const SizedBox(width: 12),
              Expanded(child: OutlinedButton(onPressed: () { ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Retrait bientôt disponible'))); }, child: const Text('Retirer'))),
            ],
          ),
          const SizedBox(height: 20),
          const Text('Projets populaires', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          ...projets.take(3).map((p) => ProjetCard(projet: p, onInvestir: onInvestir)),
        ],
      ),
    );
  }
}

class ProjetCard extends StatelessWidget {
  final Projet projet;
  final Function(Projet, double) onInvestir;
  const ProjetCard({super.key, required this.projet, required this.onInvestir});
  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: const CircleAvatar(backgroundColor: Colors.green, child: Icon(Icons.business, color: Colors.white)),
        title: Text(projet.titre, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text('${projet.rendement}\nÀ partir de ${projet.montant}'),
        isThreeLine: true,
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: () {
          Navigator.push(context, MaterialPageRoute(builder: (_) => DetailProjetPage(projet: projet, onInvestir: onInvestir)));
        },
      ),
    );
  }
}

class DetailProjetPage extends StatelessWidget {
  final Projet projet;
  final Function(Projet, double) onInvestir;
  const DetailProjetPage({super.key, required this.projet, required this.onInvestir});
  @override
  Widget build(BuildContext context) {
    double montant = double.tryParse(projet.montant.replaceAll(' CDF', '').replaceAll(' ', '')) ?? 50000;
    return Scaffold(
      appBar: AppBar(title: Text(projet.titre), backgroundColor: Colors.green, foregroundColor: Colors.white),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(projet.titre, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Text('Rendement: ${projet.rendement}', style: const TextStyle(fontSize: 18, color: Colors.green, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Text('Minimum: ${projet.montant}', style: const TextStyle(fontSize: 16)),
            const SizedBox(height: 16),
            Text(projet.description, style: const TextStyle(fontSize: 16)),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  onInvestir(projet, montant);
                  Navigator.pop(context);
                },
                child: Text('Investir ${montant.toInt()} CDF'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class InvestirPage extends StatefulWidget {
  final double solde;
  final Function(Projet, double) onInvestir;
  const InvestirPage({super.key, required this.solde, required this.onInvestir});
  @override
  State<InvestirPage> createState() => _InvestirPageState();
}

class _InvestirPageState extends State<InvestirPage> {
  double _montant = 50000;
  int _projetIndex = 0;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Investir', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
          Text('Ton solde: ${widget.solde.toInt()} CDF', style: const TextStyle(color: Colors.green)),
          const SizedBox(height: 20),
          DropdownButtonFormField<int>(
            value: _projetIndex,
            decoration: const InputDecoration(border: OutlineInputBorder(), labelText: 'Projet'),
            items: List.generate(projets.length, (i) => DropdownMenuItem(value: i, child: Text(projets[i].titre))),
            onChanged: (v) { if (v != null) setState(() => _projetIndex = v); },
          ),
          const SizedBox(height: 20),
          Text('Montant: ${_montant.toInt()} CDF', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          Slider(min: 10000, max: 500000, divisions: 49, value: _montant, onChanged: (v) => setState(() => _montant = v)),
          const Spacer(),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () => widget.onInvestir(projets[_projetIndex], _montant),
              child: const Text('Investir maintenant'),
            ),
          ),
        ],
      ),
    );
  }
}

class ProjetsPage extends StatelessWidget {
  final Function(Projet, double) onInvestir;
  const ProjetsPage({super.key, required this.onInvestir});
  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text('Tous les projets', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
        const SizedBox(height: 12),
        ...projets.map((p) => ProjetCard(projet: p, onInvestir: onInvestir)),
      ],
    );
  }
}

class ProfilPage extends StatelessWidget {
  final List<String> mesInvests;
  final double solde;
  const ProfilPage({super.key, required this.mesInvests, required this.solde});
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          const CircleAvatar(radius: 40, backgroundColor: Colors.green, child: Icon(Icons.person, size: 50, color: Colors.white)),
          const SizedBox(height: 12),
          const Text('Utilisateur RDC Invest', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          Text('Solde: ${solde.toInt()} CDF'),
          const SizedBox(height: 20),
          const Align(alignment: Alignment.centerLeft, child: Text('Mes investissements', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold))),
          const SizedBox(height: 8),
          if (mesInvests.isEmpty) const Text('Aucun investissement pour l’instant. Dépose et investis !'),
          ...mesInvests.map((m) => ListTile(leading: const Icon(Icons.check_circle, color: Colors.green), title: Text(m))),
        ],
      ),
    );
  }
}
