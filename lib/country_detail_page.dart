import 'package:flutter/material.dart';
import 'models/country.dart';

class CountryDetailPage extends StatelessWidget {
  static const String routeName = '/countryDetail';
  final dynamic country;

  const CountryDetailPage({super.key, required this.country});

  Widget _buildInfoCard({
    required IconData icon,
    required String value,
    required String label,
  }) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      color: Colors.white,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          children: [
            Icon(icon, color: Colors.blue.shade700, size: 28),
            const SizedBox(width: 16),
            Expanded(
              child: Text(
                value,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            Text(
              label,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: Colors.grey.shade600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final Country countryData = country as Country;

    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          countryData.name,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black87,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              // Flag Card
              Card(
                elevation: 3,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                color: Colors.white,
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Center(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Image.asset(
                        countryData.flagAsset,
                        width: 200,
                        height: 130,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            width: 200,
                            height: 130,
                            decoration: BoxDecoration(
                              color: Colors.blue.shade50,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: const Icon(
                              Icons.flag,
                              size: 60,
                              color: Colors.blue,
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),

              // Capital Card
              _buildInfoCard(
                icon: Icons.location_city,
                value: countryData.capital,
                label: 'Capitale',
              ),
              const SizedBox(height: 12),

              // Population Card
              _buildInfoCard(
                icon: Icons.people,
                value: '${countryData.population} millions d\'habitants',
                label: 'Population',
              ),
              const SizedBox(height: 12),

              // Area Card
              _buildInfoCard(
                icon: Icons.map,
                value: '${countryData.area} km²',
                label: 'Superficie',
              ),
              const SizedBox(height: 12),

              // Language Card
              _buildInfoCard(
                icon: Icons.language,
                value: countryData.language,
                label: 'Langue(s)',
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }
}
