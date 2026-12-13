import 'package:flutter/material.dart';

void main() {
  runApp(const AppRDC());
}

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
  final List<Widget> _pages = const [HomeTab(), InvestirPage(), ProjetsPage(), ProfilPage()];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('RDC Invest'), backgroundColor: Colors.green, foregroundColor: Colors.white),
      body: _pages[_index],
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
  const HomeTab({super.key});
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
          const Text('0 CDF', style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(child: ElevatedButton(onPressed: () {}, child: const Text('Déposer'))),
              const SizedBox(width: 12),
              Expanded(child: OutlinedButton(onPressed: () {}, child: const Text('Retirer'))),
            ],
          ),
          const SizedBox(height: 20),
          const Text('Projets populaires', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          const ProjetCard(titre: 'Agriculture - Kongo Central', rendement: '18% / an', montant: 'À partir de 50 000 CDF'),
          const ProjetCard(titre: 'Immobilier - Kinshasa', rendement: '15% / an', montant: 'À partir de 100 000 CDF'),
          const ProjetCard(titre: 'Transport - Lubumbashi', rendement: '22% / an', montant: 'À partir de 25 000 CDF'),
        ],
      ),
    );
  }
}

class ProjetCard extends StatelessWidget {
  final String titre;
  final String rendement;
  final String montant;
  const ProjetCard({super.key, required this.titre, required this.rendement, required this.montant});
  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: const CircleAvatar(backgroundColor: Colors.green, child: Icon(Icons.business, color: Colors.white)),
        title: Text(titre, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text('$rendement\n$montant'),
        isThreeLine: true,
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      ),
    );
  }
}

class InvestirPage extends StatefulWidget {
  const InvestirPage({super.key});
  @override
  State<InvestirPage> createState() => _InvestirPageState();
}

class _InvestirPageState extends State<InvestirPage> {
  double _montant = 50000;
  String _projet = 'Agriculture - Kongo Central';
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Investir', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          const Text('Choisis un projet et un montant.'),
          const SizedBox(height: 20),
          DropdownButtonFormField<String>(
            value: _projet,
            decoration: const InputDecoration(border: OutlineInputBorder(), labelText: 'Projet'),
            items: const [
              DropdownMenuItem(value: 'Agriculture - Kongo Central', child: Text('Agriculture - Kongo Central')),
              DropdownMenuItem(value: 'Immobilier - Kinshasa', child: Text('Immobilier - Kinshasa')),
              DropdownMenuItem(value: 'Transport - Lubumbashi', child: Text('Transport - Lubumbashi')),
            ],
            onChanged: (v) { if (v != null) setState(() => _projet = v); },
          ),
          const SizedBox(height: 20),
          Text('Montant: ${_montant.toInt()} CDF', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          Slider(min: 10000, max: 1000000, divisions: 99, value: _montant, onChanged: (v) => setState(() => _montant = v)),
          const Spacer(),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Investissement enregistré !'))),
              child: const Text('Investir maintenant'),
            ),
          ),
        ],
      ),
    );
  }
}

class ProjetsPage extends StatelessWidget {
  const ProjetsPage({super.key});
  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: const [
        Text('Tous les projets', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
        SizedBox(height: 12),
        ProjetCard(titre: 'Agriculture - Kongo Central', rendement: '18% / an', montant: 'À partir de 50 000 CDF'),
        ProjetCard(titre: 'Immobilier - Kinshasa', rendement: '15% / an', montant: 'À partir de 100 000 CDF'),
        ProjetCard(titre: 'Transport - Lubumbashi', rendement: '22% / an', montant: 'À partir de 25 000 CDF'),
        ProjetCard(titre: 'Énergie solaire - Goma', rendement: '20% / an', montant: 'À partir de 75 000 CDF'),
        ProjetCard(titre: 'Commerce - Matadi', rendement: '16% / an', montant: 'À partir de 30 000 CDF'),
      ],
    );
  }
}

class ProfilPage extends StatelessWidget {
  const ProfilPage({super.key});
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: const [
          CircleAvatar(radius: 40, backgroundColor: Colors.green, child: Icon(Icons.person, size: 50, color: Colors.white)),
          SizedBox(height: 12),
          Text('Utilisateur RDC Invest', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          Text('Kinshasa, RDC'),
          SizedBox(height: 20),
          ListTile(leading: Icon(Icons.account_balance_wallet), title: Text('Mon portefeuille')),
          ListTile(leading: Icon(Icons.history), title: Text('Historique')),
          ListTile(leading: Icon(Icons.settings), title: Text('Paramètres')),
          ListTile(leading: Icon(Icons.help), title: Text('Aide')),
        ],
      ),
    );
  }
}
