import 'package:flutter/material.dart';
import '/core/themes/colors.dart';
import '../../models/tienda_model.dart';

class TiendaCard extends StatelessWidget {
  final TiendaModel tienda;
  final bool isSelected;
  final VoidCallback onTap;

  const TiendaCard({
    super.key,
    required this.tienda,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(
          color: isSelected ? AppColors.primaryBlue : Colors.transparent,
          width: 2,
        ),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Icono de tienda
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: AppColors.primaryBlue.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(
                  Icons.store,
                  color: AppColors.primaryBlue,
                  size: 24,
                ),
              ),
              const SizedBox(height: 12),

              // Nombre de la tienda
              Text(
                tienda.nombre,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: AppColors.darkBlue,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 8),

              // Dirección
              Row(
                children: [
                  Icon(
                    Icons.location_on,
                    size: 14,
                    color: AppColors.onBackground,
                  ),
                  const SizedBox(width: 4),
                  Expanded(
                    child: Text(
                      tienda.direccion,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: AppColors.onBackground,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 4),

              // NIT
              Text(
                'NIT: ${tienda.nit}',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: AppColors.onBackground,
                ),
              ),
              const SizedBox(height: 4),

              // Tipo
              Text(
                'Tipo: ${tienda.tipo}',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: AppColors.onBackground,
                ),
              ),
              const Spacer(),

              // Botón ver tienda
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 8),
                decoration: BoxDecoration(
                  color: AppColors.primaryBlue.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.visibility,
                      size: 16,
                      color: AppColors.primaryBlue,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      'Ver Tienda',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: AppColors.primaryBlue,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}