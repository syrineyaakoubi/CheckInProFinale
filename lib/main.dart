<<<<<<< HEAD

import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:geolocator/geolocator.dart';
import 'package:http/http.dart' as http;

// ---------------------------------------------------------------------------
// Modèle
// ---------------------------------------------------------------------------
class Travailleur {
  int id;
  String nom;
  String prenom;
  String poste;
  String date;
  String heureDebut;
  String heureFin;

  String get nomComplet => '$prenom $nom'.trim();

  Travailleur({
    required this.id,
    required this.nom,
    required this.prenom,
    required this.poste,
    required this.date,
    required this.heureDebut,
    required this.heureFin,
  });

  factory Travailleur.fromJson(Map<String, dynamic> json) {
    final id = int.tryParse(
          (json['utilisateur_id'] ?? json['id'] ?? '0').toString(),
        ) ??
        0;

    final nom = (json['nom'] ?? '').toString();
    final prenom = (json['prenom'] ?? '').toString();
    final poste = (json['poste'] ?? '').toString();
    final date = (json['date'] ?? '').toString();
    final heureDebut = (json['heure_debut'] ?? '').toString();
    final heureFin = (json['heure_fin'] ?? '').toString();

    final retard = _calculerRetard(heureDebut);

    if (retard >= 10) {
      return TravailleurRetard(
        id: id,
        nom: nom.isEmpty ? 'Utilisateur $id' : nom,
        prenom: prenom,
        poste: poste.isEmpty ? 'Agent de terrain' : poste,
        date: date,
        heureDebut: heureDebut,
        heureFin: heureFin,
        retardMin: retard,
      );
    }

    return Travailleur(
      id: id,
      nom: nom.isEmpty ? 'Utilisateur $id' : nom,
      prenom: prenom,
      poste: poste.isEmpty ? 'Agent de terrain' : poste,
      date: date,
      heureDebut: heureDebut,
      heureFin: heureFin,
    );
  }
}

class TravailleurRetard extends Travailleur {
  int retardMin;

  TravailleurRetard({
    required super.id,
    required super.nom,
    required super.prenom,
    required super.poste,
    required super.date,
    required super.heureDebut,
    required super.heureFin,
    required this.retardMin,
  });
}

// ---------------------------------------------------------------------------
// Calcul du retard
// ---------------------------------------------------------------------------
int _calculerRetard(String heure) {
  if (heure.isEmpty) return 0;

  try {
    final parties = heure.split(':');
    final minutes = int.parse(parties[0]) * 60 + int.parse(parties[1]);

    return minutes > 480 ? minutes - 480 : 0;
  } catch (_) {
    return 0;
  }
}

// ---------------------------------------------------------------------------
// Localisation et heure
// ---------------------------------------------------------------------------
String _heureActuelle() {
  final now = DateTime.now();

  return '${now.hour.toString().padLeft(2, '0')}:'
      '${now.minute.toString().padLeft(2, '0')}';
}

Future<Position> _positionAuPointage() async {
  if (!await Geolocator.isLocationServiceEnabled()) {
    throw Exception('Activez la localisation pour pointer');
  }

  var permission = await Geolocator.checkPermission();

  if (permission == LocationPermission.denied) {
    permission = await Geolocator.requestPermission();
  }

  if (permission == LocationPermission.denied ||
      permission == LocationPermission.deniedForever) {
    throw Exception('Permission de localisation refusée');
  }

  return Geolocator.getCurrentPosition().timeout(
    const Duration(seconds: 10),
  );
}

// ---------------------------------------------------------------------------
// App
// ---------------------------------------------------------------------------
void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const SmartPointage());
}

class SmartPointage extends StatelessWidget {
  const SmartPointage({super.key});
=======
import 'package:flutter/material.dart';
import 'inscription.dart';
import 'pointage_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
>>>>>>> origin/CheckinproFinale

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
<<<<<<< HEAD
      title: 'Tunisia Smart Pointage',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorSchemeSeed: Colors.indigo,
        useMaterial3: true,
      ),
      home: const PointageScreen(),
=======
      title: 'Flutter Demo',
      home: const Login(),
>>>>>>> origin/CheckinproFinale
    );
  }
}

<<<<<<< HEAD
// ---------------------------------------------------------------------------
// Écran principal
// ---------------------------------------------------------------------------
class PointageScreen extends StatefulWidget {
  const PointageScreen({super.key});

  @override
  State<PointageScreen> createState() => _PointageScreenState();
}

class _PointageScreenState extends State<PointageScreen> {
  bool _retardsSeulement = false;

  late Future<List<Travailleur>> _futureTravailleurs;

  @override
  void initState() {
    super.initState();
    _chargerTravailleurs();
  }

  void _chargerTravailleurs() {
    setState(() {
      _futureTravailleurs = ApiService.allTravailleurs();
    });
  }

  List<Travailleur> _afficher(List<Travailleur> liste) {
    return _retardsSeulement
        ? liste.whereType<TravailleurRetard>().toList()
        : liste;
  }

  Future<void> _enregistrerPointage(
    Travailleur t,
    String type,
  ) async {
    final messenger = ScaffoldMessenger.of(context);

    try {
      final position = await _positionAuPointage();
      final heure = _heureActuelle();

      messenger.showSnackBar(
        SnackBar(
          content: Text(
            '$type enregistré(e) pour ${t.nomComplet} à $heure · Position : '
            '${position.latitude.toStringAsFixed(4)}, '
            '${position.longitude.toStringAsFixed(4)}',
          ),
          duration: const Duration(seconds: 3),
        ),
      );
    } catch (e) {
      messenger.showSnackBar(
        SnackBar(content: Text('Pointage impossible : $e')),
=======
class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _obscurePassword = true;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  // ---------- Contrôles de saisie ----------

  String? _validateEmail(String? value) {
    if (value == null || value.trim().isEmpty) {
      return "Veuillez saisir votre email";
    } else {
      String email = value.trim();
      final emailRegex = RegExp(r'^[\w.-]+@[\w.-]+\.[a-zA-Z]{2,}$');

      if (emailRegex.hasMatch(email)) {
        return null;
      } else {
        return "Format d'email invalide";
      }
    }
  }

  String? _validatePassword(String? value) {
    String password = '';

    if (value != null) {
      password = value;
    } else {
      password = '';
    }

    if (password.isEmpty) {
      return "Veuillez saisir votre mot de passe";
    } else {
      if (password.length < 6) {
        return "Le mot de passe doit contenir au moins 6 caractères";
      } else {
        return null;
      }
    }
  }

  // Validation du formulaire et redirection vers la page de pointage en cas de succès
  void _submit() {
    if (_formKey.currentState!.validate()) {
      // Afficher un message de succès
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Connexion réussie'),
        ),
      );

      // Rediriger vers la page de pointage et supprimer la page de login de la pile de navigation
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const PointageScreen()),
>>>>>>> origin/CheckinproFinale
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
<<<<<<< HEAD
      appBar: AppBar(
        title: const Text('Suivi du Pointage'),
        actions: [
          IconButton(
            tooltip: 'Recharger',
            onPressed: _chargerTravailleurs,
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      body: Column(
        children: [
          SwitchListTile(
            title: const Text('Retards seulement'),
            value: _retardsSeulement,
            onChanged: (valeur) {
              setState(() {
                _retardsSeulement = valeur;
              });
            },
          ),
          Expanded(
            child: FutureBuilder<List<Travailleur>>(
              future: _futureTravailleurs,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        CircularProgressIndicator(),
                        SizedBox(height: 12),
                        Text('Chargement des travailleurs...'),
                      ],
                    ),
                  );
                }

                if (snapshot.hasError) {
                  return Center(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            snapshot.error.toString().replaceFirst(
                                  'Exception: ',
                                  '',
                                ),
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 12),
                          ElevatedButton.icon(
                            onPressed: _chargerTravailleurs,
                            icon: const Icon(Icons.refresh),
                            label: const Text('Réessayer'),
                          ),
                        ],
                      ),
                    ),
                  );
                }

                if (!snapshot.hasData || snapshot.data!.isEmpty) {
                  return const Center(
                    child: Text('Aucun travailleur'),
                  );
                }

                final travailleurs = _afficher(snapshot.data!);

                if (travailleurs.isEmpty) {
                  return const Center(
                    child: Text('Aucun retard aujourd\'hui'),
                  );
                }

                return GridView.builder(
                  padding: const EdgeInsets.all(12),
                  itemCount: travailleurs.length,
                  gridDelegate:
                      const SliverGridDelegateWithMaxCrossAxisExtent(
                    maxCrossAxisExtent: 240,
                    mainAxisExtent: 230,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                  ),
                  itemBuilder: (context, index) {
                    final t = travailleurs[index];

                    return buildTravailleurCard(
                      t,
                      onTap: () => _ouvrirDetail(t),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _ouvrirDetail(Travailleur t) async {
    final type = await Navigator.push<String>(
      context,
      MaterialPageRoute(
        builder: (context) => DetailScreen(travailleur: t),
      ),
    );

    if (type != null) {
      await _enregistrerPointage(t, type);
    }
  }

  Widget buildTravailleurCard(
    Travailleur t, {
    VoidCallback? onTap,
  }) {
    return Card(
      elevation: 4,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                t.nomComplet,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                t.poste,
                style: const TextStyle(color: Colors.grey),
              ),
              const SizedBox(height: 8),
              Text('Date : ${t.date}'),
              const SizedBox(height: 8),
              Row(
                children: [
                  const Icon(
                    Icons.login,
                    size: 18,
                    color: Colors.green,
                  ),
                  const SizedBox(width: 6),
                  const Text('Arrivée : '),
                  Expanded(
                    child: Text(
                      t.heureDebut,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.green,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              Row(
                children: [
                  const Icon(
                    Icons.logout,
                    size: 18,
                    color: Colors.red,
                  ),
                  const SizedBox(width: 6),
                  const Text('Départ : '),
                  Expanded(
                    child: Text(
                      t.heureFin,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.red,
                      ),
                    ),
                  ),
                ],
              ),
              if (t is TravailleurRetard) ...[
                const SizedBox(height: 8),
                Text(
                  'Retard : ${t.retardMin} min',
                  style: const TextStyle(
                    color: Colors.orange,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ],
          ),
=======
      body: Center(
        child: SingleChildScrollView(
          child: SizedBox(
            width: 400,
            child: Card(
              elevation: 4,
              child: Padding(
                padding: const EdgeInsets.only(right: 50, bottom: 20),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(left: 25, top: 15),
                        child: Row(
                          children: [
                            Image.asset(
                              'assets/images/logo_checkinPro.png',
                              width: 50,
                              height: 50,
                              fit: BoxFit.cover,
                            ),
                            const Text("CheckinPro"),
                          ],
                        ),
                      ),
                      const Padding(
                        padding:
                            EdgeInsets.only(left: 73, top: 15, bottom: 15),
                        child: Text(
                          "Se Connecter",
                          style: TextStyle(
                              fontSize: 40,
                              color: Color(0xFF02113c),
                              fontWeight: FontWeight.bold),
                        ),
                      ),
                      const Padding(
                        padding: EdgeInsets.only(left: 140),
                        child: CircleAvatar(
                          radius: 60,
                          backgroundColor: Color(0xFFE3E9F5),
                          child: Icon(Icons.person,
                              size: 60, color: Color(0xFF02113c)),
                        ),
                      ),
                      SizedBox(
                        width: 370,
                        child: Padding(
                          padding: const EdgeInsets.only(
                              top: 20, bottom: 10, left: 50),
                          child: TextFormField(
                            controller: _emailController,
                            textInputAction: TextInputAction.next,
                            autovalidateMode:
                                AutovalidateMode.onUserInteraction,
                            validator: _validateEmail,
                            decoration: const InputDecoration(
                              labelText: 'Email',
                              border: OutlineInputBorder(),
                              prefixIcon: Icon(Icons.email),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(
                        width: 370,
                        child: Padding(
                          padding: const EdgeInsets.only(left: 50),
                          child: TextFormField(
                            controller: _passwordController,
                            obscureText: _obscurePassword,
                            textInputAction: TextInputAction.done,
                            autovalidateMode:
                                AutovalidateMode.onUserInteraction,
                            validator: _validatePassword,
                            onFieldSubmitted: (_) => _submit(),
                            decoration: InputDecoration(
                              labelText: 'Mot de passe',
                              border: const OutlineInputBorder(),
                              prefixIcon: const Icon(Icons.lock),
                              suffixIcon: IconButton(
                                icon: Icon(_obscurePassword
                                    ? Icons.visibility_off
                                    : Icons.visibility),
                                onPressed: () {
                                  setState(() {
                                    _obscurePassword = !_obscurePassword;
                                  });
                                },
                              ),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(
                        width: 370,
                        height: 55,
                        child: Padding(
                          padding: const EdgeInsets.only(top: 15, left: 50),
                          child: ElevatedButton.icon(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF02113c),
                            ),
                            onPressed: _submit,
                            icon: const Icon(Icons.login, color: Colors.white),
                            label: const Text(
                              'Se connecter',
                              style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold),
                            ),
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(left: 70, top: 15),
                        child: Row(
                          children: [
                            const Text("Vous n'avez pas de compte?   "),
                            InkWell(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (context) => const Inscr()),
                                );
                              },
                              child: const Text(
                                "S'inscrire",
                                style: TextStyle(
                                  color: Color.fromARGB(255, 54, 73, 112),
                                  fontWeight: FontWeight.bold,
                                  decoration: TextDecoration.underline,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
>>>>>>> origin/CheckinproFinale
        ),
      ),
    );
  }
<<<<<<< HEAD
}

// ---------------------------------------------------------------------------
// Écran détail
// ---------------------------------------------------------------------------
class DetailScreen extends StatefulWidget {
  final Travailleur travailleur;

  const DetailScreen({
    super.key,
    required this.travailleur,
  });

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  String type = 'Arrivée';

  @override
  Widget build(BuildContext context) {
    final t = widget.travailleur;

    return Scaffold(
      appBar: AppBar(
        title: Text(t.nomComplet),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text('Nom : ${t.nom}'),
          Text('Prénom : ${t.prenom}'),
          const SizedBox(height: 8),
          Text('Poste : ${t.poste}'),
          if (t is TravailleurRetard) ...[
            const SizedBox(height: 8),
            Text('Retard : ${t.retardMin} min'),
          ],
          const SizedBox(height: 20),
          Center(
            child: SegmentedButton<String>(
              segments: const [
                ButtonSegment(
                  value: 'Arrivée',
                  label: Text('Arrivée'),
                  icon: Icon(Icons.login),
                ),
                ButtonSegment(
                  value: 'Départ',
                  label: Text('Départ'),
                  icon: Icon(Icons.logout),
                ),
              ],
              selected: {type},
              onSelectionChanged: (valeur) {
                setState(() {
                  type = valeur.first;
                });
              },
            ),
          ),
          const SizedBox(height: 12),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context, type);
            },
            child: Text(
              type == 'Arrivée'
                  ? 'Pointer l\'arrivée : ${t.heureDebut} - ${t.nomComplet}'
                  : 'Pointer le départ : ${t.heureFin} - ${t.nomComplet}',
            ),
          ),
          const SizedBox(height: 12),
          const Text(
            'Votre position est relevée uniquement au moment du pointage.',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 12,
              color: Colors.grey,
            ),
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Service JSON
// ---------------------------------------------------------------------------
class ApiService {
  static Future<List<Travailleur>> allTravailleurs() async {
    // Vérifier la connexion Internet
    try {
      final response = await http
          .get(
            Uri.parse('https://dummyjson.com/products?limit=1'),
          )
          .timeout(const Duration(seconds: 10));

      if (response.statusCode != 200) {
        throw Exception();
      }
    } catch (_) {
      throw Exception('Réessayez votre connexion');
    }

    // Lire le fichier JSON local
    final texte = await rootBundle.loadString(
      'assets/pointage.json',
    );

    final decode = jsonDecode(texte);
    final lignes = _extraireLignes(decode);

    if (lignes.isEmpty) {
      throw Exception('Aucun pointage trouvé dans pointage.json');
    }

    return lignes.map((item) => Travailleur.fromJson(item)).toList();
  }

  static List<Map<String, dynamic>> _extraireLignes(
    dynamic decode,
  ) {
    if (decode is! List) {
      throw Exception('Format JSON invalide');
    }

    final tables = decode
        .whereType<Map>()
        .where(
          (e) => e['type'] == 'table' && e['data'] is List,
        )
        .toList();

    final tablePointage = tables.firstWhere(
      (t) => t['name'].toString().toLowerCase() == 'pointage',
      orElse: () => throw Exception('Table pointage introuvable'),
    );

    final tablesUtilisateur = tables
        .where(
          (t) => [
            'utilisateur',
            'utilisateurs',
            'user',
            'users',
          ].contains(t['name'].toString().toLowerCase()),
        )
        .toList();

    final tableUtilisateur =
        tablesUtilisateur.isEmpty ? null : tablesUtilisateur.first;

    final utilisateurs = <String, Map<String, dynamic>>{};

    if (tableUtilisateur != null) {
      for (final u in tableUtilisateur['data']) {
        final utilisateur = Map<String, dynamic>.from(u);
        final id = (utilisateur['id'] ?? '').toString();
        utilisateurs[id] = utilisateur;
      }
    }

    final resultat = <Map<String, dynamic>>[];

    for (final p in tablePointage['data']) {
      final pointage = Map<String, dynamic>.from(p);

      final utilisateurId =
          (pointage['utilisateur_id'] ?? '').toString();

      final utilisateur = utilisateurs[utilisateurId] ?? {};

      resultat.add({
        'id': utilisateurId,
        'nom': utilisateur['nom'] ?? '',
        'prenom': utilisateur['prenom'] ?? '',
        'poste': utilisateur['poste'] ?? utilisateur['fonction'] ?? '',
        'date': pointage['date'] ?? '',
        'heure_debut': pointage['heure_debut'] ?? '',
        'heure_fin': pointage['heure_fin'] ?? '',
      });
    }

    return resultat;
  }
}
=======
}
>>>>>>> origin/CheckinproFinale
