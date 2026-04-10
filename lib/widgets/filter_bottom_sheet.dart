import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../data/mock_data.dart';

class FilterBottomSheet extends StatelessWidget {
  final String selectedSpecialty;
  final String selectedLocation;
  final String selectedInsurance;
  final Function(String) onSpecialtyChanged;
  final Function(String) onLocationChanged;
  final Function(String) onInsuranceChanged;
  final VoidCallback onClearFilters;

  const FilterBottomSheet({
    super.key,
    required this.selectedSpecialty,
    required this.selectedLocation,
    required this.selectedInsurance,
    required this.onSpecialtyChanged,
    required this.onLocationChanged,
    required this.onInsuranceChanged,
    required this.onClearFilters,
  });

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      initialChildSize: 0.8,
      minChildSize: 0.5,
      maxChildSize: 0.95,
      expand: false,
      builder: (context, scrollController) {
        return Container(
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
          ),
          child: Column(
            children: [
              // Handle bar
              Container(
                width: 40,
                height: 4,
                margin: const EdgeInsets.symmetric(vertical: 12),
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              // Header
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Filtrar Médicos',
                      style: GoogleFonts.poppins(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.grey[800],
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.close),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              // Filters content
              Expanded(
                child: SingleChildScrollView(
                  controller: scrollController,
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Specialty filter
                      _buildFilterSection(
                        'Especialidad',
                        DropdownButtonFormField<String>(
                          initialValue: selectedSpecialty.isEmpty
                              ? null
                              : selectedSpecialty,
                          decoration: const InputDecoration(
                            hintText: 'Seleccionar especialidad',
                            border: OutlineInputBorder(),
                          ),
                          items: specialties.map((specialty) {
                            return DropdownMenuItem(
                              value: specialty,
                              child: Text(specialty),
                            );
                          }).toList(),
                          onChanged: (value) {
                            if (value != null) {
                              onSpecialtyChanged(value);
                            }
                          },
                        ),
                      ),
                      const SizedBox(height: 20),
                      // Location filter
                      _buildFilterSection(
                        'Ubicación',
                        DropdownButtonFormField<String>(
                          initialValue: selectedLocation.isEmpty
                              ? null
                              : selectedLocation,
                          decoration: const InputDecoration(
                            hintText: 'Seleccionar ubicación',
                            border: OutlineInputBorder(),
                          ),
                          items: locations.map((location) {
                            return DropdownMenuItem(
                              value: location,
                              child: Text(location),
                            );
                          }).toList(),
                          onChanged: (value) {
                            if (value != null) {
                              onLocationChanged(value);
                            }
                          },
                        ),
                      ),
                      const SizedBox(height: 20),
                      // Insurance filter
                      _buildFilterSection(
                        'Seguro (ARS)',
                        DropdownButtonFormField<String>(
                          initialValue: selectedInsurance.isEmpty
                              ? null
                              : selectedInsurance,
                          decoration: const InputDecoration(
                            hintText: 'Seleccionar seguro',
                            border: OutlineInputBorder(),
                          ),
                          items: insuranceProviders.map((insurance) {
                            return DropdownMenuItem(
                              value: insurance,
                              child: Text(insurance),
                            );
                          }).toList(),
                          onChanged: (value) {
                            if (value != null) {
                              onInsuranceChanged(value);
                            }
                          },
                        ),
                      ),
                      const SizedBox(height: 30),
                      // Clear filters button
                      SizedBox(
                        width: double.infinity,
                        child: OutlinedButton(
                          onPressed: () {
                            onClearFilters();
                            Navigator.pop(context);
                          },
                          style: OutlinedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: Text(
                            'Limpiar Filtros',
                            style: GoogleFonts.poppins(
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildFilterSection(String title, Widget child) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: GoogleFonts.poppins(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: Colors.grey[800],
          ),
        ),
        const SizedBox(height: 8),
        child,
      ],
    );
  }
}
