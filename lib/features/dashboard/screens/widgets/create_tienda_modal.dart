import 'package:flutter/material.dart';
import '../../../../core/themes/colors.dart';

class CreateTiendaModal extends StatefulWidget {
  final Function(Map<String, dynamic> tiendaData)? onCreateTienda;

  const CreateTiendaModal({super.key, this.onCreateTienda});

  @override
  State<CreateTiendaModal> createState() => _CreateTiendaModalState();
}

class _CreateTiendaModalState extends State<CreateTiendaModal> {
  final _formKey = GlobalKey<FormState>();
  final _nombreController = TextEditingController();
  final _direccionController = TextEditingController();
  final _nitController = TextEditingController();
  String _selectedTipo = '';

  @override
  void dispose() {
    _nombreController.dispose();
    _direccionController.dispose();
    _nitController.dispose();
    super.dispose();
  }

  void _submitForm() {
    if (_formKey.currentState!.validate() && _selectedTipo.isNotEmpty) {
      final tiendaData = {
        'nombre': _nombreController.text.trim(),
        'direccion': _direccionController.text.trim(),
        'nit': _nitController.text.trim(),
        'tipo': _selectedTipo,
      };

      // Llama al callback si está definido
      widget.onCreateTienda?.call(tiendaData);
      Navigator.pop(context);
    } else {
      // Muestra mensaje de error si falta tipo
      if (_selectedTipo.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Por favor selecciona un tipo de negocio'),
            backgroundColor: Colors.orange,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.9,
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
      ),
      child: Column(
        children: [
          // Header con gradiente
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              gradient: AppColors.primaryGradient,
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(20),
                topRight: Radius.circular(20),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Crear Nueva Tienda',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Agrega una nueva tienda a tu red de negocios',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Colors.white.withOpacity(0.9),
                  ),
                ),
              ],
            ),
          ),

          // Formulario
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Form(
                key: _formKey,
                child: Column(
                  children: [
                    // Nombre y Dirección
                    Row(
                      children: [
                        Expanded(
                          child: _buildTextField(
                            controller: _nombreController,
                            label: 'Nombre de la tienda',
                            hint: 'Nombre de la tienda',
                            icon: Icons.store,
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'El nombre es requerido';
                              }
                              return null;
                            },
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: _buildTextField(
                            controller: _direccionController,
                            label: 'Dirección',
                            hint: 'Dirección de la tienda',
                            icon: Icons.location_on,
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'La dirección es requerida';
                              }
                              return null;
                            },
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),

                    // NIT y Tipo
                    Row(
                      children: [
                        Expanded(
                          child: _buildTextField(
                            controller: _nitController,
                            label: 'NIT',
                            hint: 'NIT de la tienda',
                            icon: Icons.description,
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'El NIT es requerido';
                              }
                              return null;
                            },
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: _buildDropdown(),
                        ),
                      ],
                    ),
                    const Spacer(),

                    // Botón crear
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: _submitForm,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primaryBlue,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: const Text(
                          'Crear Tienda',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required String hint,
    required IconData icon,
    required String? Function(String?) validator,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            fontWeight: FontWeight.w600,
            color: AppColors.darkBlue,
          ),
        ),
        const SizedBox(height: 8),
        TextFormField(
          controller: controller,
          decoration: InputDecoration(
            hintText: hint,
            prefixIcon: Icon(icon),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
          validator: validator,
        ),
      ],
    );
  }

  Widget _buildDropdown() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Tipo de negocio',
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            fontWeight: FontWeight.w600,
            color: AppColors.darkBlue,
          ),
        ),
        const SizedBox(height: 8),
        DropdownButtonFormField<String>(
          value: _selectedTipo.isNotEmpty ? _selectedTipo : null,
          decoration: InputDecoration(
            prefixIcon: const Icon(Icons.business),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
            ),
            hintText: 'Seleccione el tipo...',
          ),
          items: const [
            DropdownMenuItem(
              value: 'TIENDA',
              child: Text('Tienda de Barrio'),
            ),
            DropdownMenuItem(
              value: 'PAPELERIA/VARIEDADES',
              child: Text('Papelería/Variedades'),
            ),
          ],
          onChanged: (value) {
            setState(() {
              _selectedTipo = value ?? '';
            });
          },
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'Selecciona un tipo';
            }
            return null;
          },
        ),
      ],
    );
  }
}