import 'dart:convert'; // Pour décoder la réponse d'OpenStreetMap
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:http/http.dart' as http; // Import du package http

class PointageScreen extends StatefulWidget {
  const PointageScreen({super.key});

  @override
  State<PointageScreen> createState() => _PointageScreenState();
}

class _PointageScreenState extends State<PointageScreen> {
  bool _isPointed = false;
  String _statutMessage = "Aucun pointage effectué aujourd'hui";
  bool _isLoading = false;

  // Fonction qui transforme les coordonnées GPS en nom de lieu (fonctionne sur Windows & Android)
  Future<String> _obtenirNomLieu(double lat, double lon) async {
    try {
      final url = Uri.parse(
          'https://nominatim.openstreetmap.org/reverse?format=json&lat=$lat&lon=$lon&zoom=14&addressdetails=1');
      
      final response = await http.get(
        url,
        headers: {'User-Agent': 'CheckInProApp/1.0'}, // Obligatoire pour OpenStreetMap
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final address = data['address'];
        
        // On cherche le nom de la ville, village ou gouvernorat
        String ville = address['city'] ?? 
                       address['town'] ?? 
                       address['village'] ?? 
                       address['state'] ?? 
                       'Lieu inconnu';
        String pays = address['country'] ?? '';

        return "$ville, $pays";
      }
    } catch (e) {
      // En cas de coupure internet, on affiche les coordonnées
    }
    return "${lat.toStringAsFixed(4)}, ${lon.toStringAsFixed(4)}";
  }

  Future<void> _faireCheckIn() async {
    if (_isPointed) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Vous avez déjà effectué votre Check-In !'),
          backgroundColor: Colors.orange,
        ),
      );
      return;
    }

    setState(() {
      _isLoading = true;
    });

    try {
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        setState(() => _isLoading = false);
        if (!mounted) return;
        _afficherMessage('Veuillez activer le GPS.', Colors.red);
        return;
      }

      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          setState(() => _isLoading = false);
          if (!mounted) return;
          _afficherMessage('Permission de localisation refusée.', Colors.red);
          return;
        }
      }

      // 1. Récupérer le GPS
      Position position = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.high,
        ),
      );

      // 2. Récupérer le nom de la ville (ism el blasa)
      String nomDuLieu = await _obtenirNomLieu(position.latitude, position.longitude);

      if (!mounted) return;
      String heureArrivee = TimeOfDay.now().format(context);

      setState(() {
        _isPointed = true;
        _statutMessage = "En service à $heureArrivee\nLieu : $nomDuLieu";
        _isLoading = false;
      });

      _afficherMessage('Check-In réussi !', Colors.green);

    } catch (e) {
      setState(() => _isLoading = false);
      if (!mounted) return;
      _afficherMessage('Erreur lors de la récupération du lieu.', Colors.red);
    }
  }

  void _faireCheckOut() {
    if (!_isPointed) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Veuillez d\'abord effectuer un Check-In !'),
          backgroundColor: Colors.orange,
        ),
      );
      return;
    }

    String heureDepart = TimeOfDay.now().format(context);

    setState(() {
      _isPointed = false;
      _statutMessage = "Journée terminée (Départ à $heureDepart)";
    });

    _afficherMessage('Check-Out enregistré avec succès', Colors.red);
  }

  void _afficherMessage(String message, Color couleur) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), backgroundColor: couleur),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('CheckIn Pro - Espace Terrain'),
        backgroundColor: const Color(0xFF02113c),
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              Navigator.pop(context);
            },
          ),
        ],
      ),
      body: Center(
        child: SingleChildScrollView(
          child: SizedBox(
            width: 400,
            child: Card(
              elevation: 4,
              child: Padding(
                padding: const EdgeInsets.all(25.0),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const CircleAvatar(
                      radius: 50,
                      backgroundColor: Color(0xFFE3E9F5),
                      child: Icon(
                        Icons.location_pin,
                        size: 50,
                        color: Color(0xFF02113c),
                      ),
                    ),
                    const SizedBox(height: 20),

                    const Text(
                      "Pointage Géolocalisé",
                      style: TextStyle(
                        fontSize: 24,
                        color: Color(0xFF02113c),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 20),

                    Container(
                      padding: const EdgeInsets.all(15),
                      decoration: BoxDecoration(
                        color: _isPointed ? Colors.green.shade50 : Colors.grey.shade100,
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(
                          color: _isPointed ? Colors.green : Colors.grey.shade300,
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            _isPointed ? Icons.check_circle : Icons.info_outline,
                            color: _isPointed ? Colors.green : Colors.blueGrey,
                          ),
                          const SizedBox(width: 10),
                          Flexible(
                            child: Text(
                              _statutMessage,
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: _isPointed ? Colors.green.shade800 : Colors.black87,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 30),

                    _isLoading
                        ? const CircularProgressIndicator()
                        : Column(
                            children: [
                              SizedBox(
                                width: double.infinity,
                                height: 50,
                                child: ElevatedButton.icon(
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.green,
                                    foregroundColor: Colors.white,
                                  ),
                                  onPressed: _faireCheckIn,
                                  icon: const Icon(Icons.login),
                                  label: const Text(
                                    'Check-In (Arrivée GPS)',
                                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                                  ),
                                ),
                              ),
                              const SizedBox(height: 15),
                              SizedBox(
                                width: double.infinity,
                                height: 50,
                                child: ElevatedButton.icon(
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.red,
                                    foregroundColor: Colors.white,
                                  ),
                                  onPressed: _faireCheckOut,
                                  icon: const Icon(Icons.logout),
                                  label: const Text(
                                    'Check-Out (Départ)',
                                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                                  ),
                                ),
                              ),
                            ],
                          ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}