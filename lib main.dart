import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(debugShowCheckedModeBanner: false, home: AppRDC()));
}

class AppRDC extends StatefulWidget {
  @override
  _AppRDCState createState() => _AppRDCState();
}

class _AppRDCState extends State<AppRDC> {
  int index = 0;
  String nomUser = "";
  bool inscrit = false;
  @override
  Widget build(BuildContext context) {
    List<Widget> pages = [
      AccueilPage(),
      InvestirPage(),
      GraphPage(),
      InscrirePage(onInscrire: (nom) { setState(() { nomUser = nom; inscrit = true; index = 0; }); }),
    ];
    return Scaffold(
      backgroundColor: Color(0xFFF6F8FB),
      body: pages[index],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: index,
        selectedItemColor: Color(0xFF002395),
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,
        onTap: (i) => setState(() => index = i),
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home_rounded), label: "Accueil"),
          BottomNavigationBarItem(icon: Icon(Icons.monetization_on_rounded), label: "Investir"),
          BottomNavigationBarItem(icon: Icon(Icons.show_chart_rounded), label: "Graphiques"),
          BottomNavigationBarItem(icon: Icon(Icons.person_rounded), label: "Compte"),
        ],
      ),
    );
  }
}

class Projet {
  final String nom; final String secteur; final String rendement; final String min; final String lieu; final IconData icon; final Color couleur; final String desc;
  Projet(this.nom, this.secteur, this.rendement, this.min, this.lieu, this.icon, this.couleur, this.desc);
}

List<Projet> tousProjets = [
  Projet("Cobalt", "Mines", "18%", "50\$", "Kolwezi", Icons.landscape, Color(0xFF8D6E63), "Le cobalt de Kolwezi alimente les batteries du monde entier."),
  Projet("Or", "Mines", "22%", "100\$", "Ituri", Icons.star, Color(0xFFFFB300), "Or artisanal certifié, suivi chaque semaine."),
  Projet("Solaire", "Électricité", "14%", "20\$", "Kinshasa", Icons.solar_power, Color(0xFFFF9800), "Panneaux solaires pour 500 maisons à Kinshasa."),
  Projet("Hydro Inga", "Électricité", "16%", "50\$", "Kongo Central", Icons.flash_on, Color(0xFF1565C0), "Énergie propre du fleuve Congo."),
  Projet("Eau Potable", "Eau", "11%", "15\$", "Goma", Icons.water_drop, Color(0xFF00ACC1), "Eau propre pour 2000 familles à Goma."),
  Projet("Forage", "Eau", "13%", "20\$", "Kananga", Icons.water, Color(0xFF00897B), "Forages pour les villages du Kasaï."),
  Projet("Maïs", "Agricole", "20%", "25\$", "Kongo Central", Icons.grass, Color(0xFF43A047), "100 hectares de maïs pour nourrir Kinshasa."),
  Projet("Café Kivu", "Agricole", "24%", "30\$", "Kivu", Icons.coffee, Color(0xFF6D4C41), "Café premium du Kivu exporté en Europe."),
  Projet("Riz", "Agricole", "19%", "20\$", "Équateur", Icons.spa, Color(0xFF7CB342), "Rizières modernes pour réduire les importations."),
];

class AccueilPage extends StatefulWidget {
  @override
  _AccueilPageState createState() => _AccueilPageState();
}
class _AccueilPageState extends State<AccueilPage> {
  String filtre = "Tous";
  @override
  Widget build(BuildContext context) {
    List<Projet> affiches = filtre == "Tous" ? tousProjets : tousProjets.where((p) => p.secteur == filtre).toList();
    return SingleChildScrollView(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Container(
        width: double.infinity,
        padding: EdgeInsets.fromLTRB(20, 50, 20, 20),
        decoration: BoxDecoration(
          gradient: LinearGradient(colors: [Color(0xFF002395), Color(0xFF0057FF)], begin: Alignment.topLeft, end: Alignment.bottomRight),
          borderRadius: BorderRadius.only(bottomLeft: Radius.circular(30), bottomRight: Radius.circular(30)),
        ),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            Container(padding: EdgeInsets.all(10), decoration: BoxDecoration(color: Color(0xFFFFD600), borderRadius: BorderRadius.circular(12)), child: Text("🇨🇩", style: TextStyle(fontSize: 24))),
            SizedBox(width: 10),
            Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text("RDC INVEST", style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
              Text("Investis dans ton pays", style: TextStyle(color: Colors.white70, fontSize: 13)),
            ]),
          ]),
          SizedBox(height: 20),
          Container(padding: EdgeInsets.all(16), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)), child: Row(children: [
            Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text("Solde total", style: TextStyle(color: Colors.grey, fontSize: 12)),
              Text("1 250 \$", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
              Text("+ 180 \$ ce mois", style: TextStyle(color: Colors.green, fontSize: 12)),
            ]),
            Spacer(),
            Container(padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8), decoration: BoxDecoration(color: Color(0xFFFFD600), borderRadius: BorderRadius.circular(20)), child: Text("+ Investir", style: TextStyle(fontWeight: FontWeight.bold))),
          ])),
        ]),
      ),
      SizedBox(height: 16),
      Padding(padding: EdgeInsets.symmetric(horizontal: 16), child: Text("Secteurs", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold))),
      Container(height: 48, child: ListView(scrollDirection: Axis.horizontal, padding: EdgeInsets.symmetric(horizontal: 12), children: ["Tous", "Mines", "Électricité", "Eau", "Agricole"].map((s) {
        bool sel = filtre == s;
        return Padding(padding: EdgeInsets.symmetric(horizontal: 4), child: ChoiceChip(label: Text(s, style: TextStyle(color: sel ? Colors.white : Colors.black, fontWeight: FontWeight.bold)), selected: sel, selectedColor: Color(0xFF002395), backgroundColor: Colors.white, onSelected: (_) => setState(() => filtre = s)));
      }).toList())),
      ...affiches.map((p) => Container(margin: EdgeInsets.symmetric(horizontal: 16, vertical: 6), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 8)]), child: ListTile(
        leading: Container(width: 55, height: 55, decoration: BoxDecoration(color: p.couleur.withOpacity(0.15), borderRadius: BorderRadius.circular(12)), child: Icon(p.icon, color: p.couleur, size: 30)),
        title: Text("${p.nom} - ${p.lieu}", style: TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text("${p.rendement} / an - Min ${p.min}"),
        trailing: Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
      ))).toList(),
    ]));
  }
}

class InvestirPage extends StatefulWidget {
  @override
  _InvestirPageState createState() => _InvestirPageState();
}
class _InvestirPageState extends State<InvestirPage> {
  String projet = "Café Kivu - Kivu";
  String paiement = "Orange Money";
  double montant = 100;
  @override
  Widget build(BuildContext context) {
    return Padding(padding: EdgeInsets.fromLTRB(20, 50, 20, 20), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text("Investir", style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
      Text("Choisis ton projet et ton montant", style: TextStyle(color: Colors.grey)),
      SizedBox(height: 20),
      Container(padding: EdgeInsets.all(16), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text("Projet", style: TextStyle(fontWeight: FontWeight.bold)),
        DropdownButton<String>(value: projet, isExpanded: true, underline: SizedBox(), items: tousProjets.map((e) => DropdownMenuItem(value: "${e.nom} - ${e.lieu}", child: Text("${e.nom} - ${e.lieu}"))).toList(), onChanged: (v) => setState(() => projet = v!)),
        Text("Montant : ${montant.toInt()} \$", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Color(0xFF002395))),
        Slider(value: montant, min: 10, max: 1000, divisions: 99, activeColor: Color(0xFF002395), onChanged: (v) => setState(() => montant = v)),
      ])),
      SizedBox(height: 16),
      ...["Orange Money", "Airtel Money", "M-Pesa"].map((m) => Container(margin: EdgeInsets.only(bottom: 8), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)), child: RadioListTile(value: m, groupValue: paiement, title: Text(m), onChanged: (v) => setState(() => paiement = v.toString())))).toList(),
      Spacer(),
      SizedBox(width: double.infinity, height: 55, child: ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: Color(0xFFFFD600), foregroundColor: Colors.black, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14))), onPressed: () {
        showDialog(context: context, builder: (_) => AlertDialog(title: Text("Félicitations !"), content: Text("Tu as investi ${montant.toInt()} \$ dans $projet via $paiement"), actions: [TextButton(onPressed: () => Navigator.pop(context), child: Text("OK"))]));
      }, child: Text("CONFIRMER - ${montant.toInt()} \$", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)))),
    ]));
  }
}

class GraphPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ListView(padding: EdgeInsets.fromLTRB(20, 50, 20, 20), children: [
      Text("Graphiques", style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
      _GraphCard("Cobalt - Mines", [28, 30, 29, 33, 32, 35, 33, 38], Colors.brown, "+35%"),
      _GraphCard("Solaire - Électricité", [10, 15, 22, 30, 45, 60, 75, 90], Colors.orange, "+800%"),
      _GraphCard("Maïs - Agricole", [20, 25, 23, 30, 38, 42, 50, 65], Colors.green, "+225%"),
    ]);
  }
  Widget _GraphCard(String titre, List<double> data, Color c, String pct) {
    return Container(margin: EdgeInsets.only(bottom: 12), padding: EdgeInsets.all(16), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Row(children: [Expanded(child: Text(titre, style: TextStyle(fontWeight: FontWeight.bold))), Text(pct, style: TextStyle(color: Colors.green, fontWeight: FontWeight.bold))]),
      SizedBox(height: 10),
      Container(height: 100, child: CustomPaint(painter: GraphPainter(data, c), size: Size(double.infinity, 100))),
    ]));
  }
}
class GraphPainter extends CustomPainter {
  final List<double> data; final Color couleur;
  GraphPainter(this.data, this.couleur);
  @override
  void paint(Canvas canvas, Size size) {
    var paint = Paint()..color = couleur..strokeWidth = 3..style = PaintingStyle.stroke..strokeCap = StrokeCap.round;
    double maxVal = data.reduce((a, b) => a > b ? a : b);
    double minVal = data.reduce((a, b) => a < b ? a : b);
    var points = <Offset>[];
    for (int i = 0; i < data.length; i++) {
      double x = size.width * i / (data.length - 1);
      double y = size.height - (data[i] - minVal) / (maxVal - minVal + 1) * (size.height - 20) - 10;
      points.add(Offset(x, y));
    }
    for (int i = 0; i < points.length - 1; i++) canvas.drawLine(points[i], points[i+1], paint);
    for (var p in points) canvas.drawCircle(p, 4, Paint()..color = couleur);
  }
  @override
  bool shouldRepaint(covariant CustomPainter old) => true;
}

class InscrirePage extends StatefulWidget {
  final Function(String) onInscrire;
  InscrirePage({required this.onInscrire});
  @override
  _InscrirePageState createState() => _InscrirePageState();
}
class _InscrirePageState extends State<InscrirePage> {
  var nomCtrl = TextEditingController();
  var telCtrl = TextEditingController();
  var passCtrl = TextEditingController();
  String secteurPref = "Agricole";
  @override
  Widget build(BuildContext context) {
    return Padding(padding: EdgeInsets.fromLTRB(20, 60, 20, 20), child: Column(children: [
      Container(padding: EdgeInsets.all(18), decoration: BoxDecoration(color: Color(0xFF002395), borderRadius: BorderRadius.circular(20)), child: Column(children: [Text("🇨🇩", style: TextStyle(fontSize: 40)), Text("Bienvenue sur RDC INVEST", style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)), Text("Investis dans l'avenir du Congo", style: TextStyle(color: Colors.white70))])),
      SizedBox(height: 20),
      TextField(controller: nomCtrl, decoration: InputDecoration(labelText: "Nom complet", prefixIcon: Icon(Icons.person), border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)), filled: true, fillColor: Colors.white)),
      SizedBox(height: 12),
      TextField(controller: telCtrl, keyboardType: TextInputType.phone, decoration: InputDecoration(labelText: "Téléphone +243...", prefixIcon: Icon(Icons.phone), border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)), filled: true, fillColor: Colors.white)),
      SizedBox(height: 12),
      TextField(controller: passCtrl, obscureText: true, decoration: InputDecoration(labelText: "Mot de passe", prefixIcon: Icon(Icons.lock), border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)), filled: true, fillColor: Colors.white)),
      SizedBox(height: 20),
      SizedBox(width: double.infinity, height: 55, child: ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: Color(0xFFFFD600), foregroundColor: Colors.black, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14))), onPressed: () {
        if (nomCtrl.text.isNotEmpty) { widget.onInscrire(nomCtrl.text); ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Bienvenue ${nomCtrl.text} !"))); }
      }, child: Text("S'INSCRIRE", style: TextStyle(fontWeight: FontWeight.bold)))),
    ]));
  }
}
