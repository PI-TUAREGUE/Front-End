import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../models/employee.dart';
import '../../viewmodels/employee_viewmodel.dart';

class EmployeeDetailsPage extends StatefulWidget {
  final Employee employee;
  final EmployeeViewModel? viewModel;

  const EmployeeDetailsPage({
    super.key,
    required this.employee,
    this.viewModel,
  });

  @override
  State<EmployeeDetailsPage> createState() => _EmployeeDetailsPageState();
}

class _EmployeeDetailsPageState extends State<EmployeeDetailsPage> {
  late Employee _employee;
  late EmployeeStatus _currentStatus;
  late final EmployeeViewModel _viewModel;
  bool _isUpdatingStatus = false;

  @override
  void initState() {
    super.initState();
    _employee = widget.employee;
    _currentStatus = widget.employee.status;
    _viewModel = widget.viewModel ?? EmployeeViewModel();
  }

  Future<void> _onStatusChanged(EmployeeStatus newStatus) async {
    if (newStatus == _currentStatus || _isUpdatingStatus) return;

    setState(() => _isUpdatingStatus = true);

    final success = await _viewModel.updateEmployeeStatus(
      id: _employee.id,
      status: newStatus,
    );

    if (!mounted) return;

    setState(() => _isUpdatingStatus = false);

    if (success) {
      setState(() {
        _currentStatus = newStatus;
        _employee = _employee.copyWith(status: newStatus);
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: const Color(0xFF2EBD59),
          content: Text('Status alterado para ${newStatus.label} com sucesso.'),
          duration: const Duration(seconds: 2),
        ),
      );
    } else {
      final msg = _viewModel.errorMessage ?? 'Não foi possível atualizar o status.';
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: const Color(0xFFDC2626),
          content: Text(msg),
          duration: const Duration(seconds: 3),
        ),
      );
    }
  }

  Widget _buildInfoRow({required String label, required String value}) {
    final colors = context.appColors;
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            color: colors.textLabel,
            fontSize: 14,
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Text(
            value,
            textAlign: TextAlign.end,
            style: TextStyle(
              color: colors.textPrimary,
              fontSize: 15,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildRolesRow() {
    final colors = context.appColors;
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
          'Cargos',
          style: TextStyle(
            color: colors.textLabel,
            fontSize: 14,
          ),
        ),
        const SizedBox(width: 16),
        Flexible(
          child: Wrap(
            spacing: 8,
            runSpacing: 4,
            alignment: WrapAlignment.end,
            children: _employee.roles.map((role) {
              return Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: colors.primary,
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  role.label,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              );
            }).toList(),
          ),
        ),
      ],
    );
  }

  Widget _buildStatusRow() {
    final colors = context.appColors;
    final isActive = _currentStatus == EmployeeStatus.active;
    final statusColor = isActive ? const Color(0xFF2EBD59) : colors.primary;

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          'Status',
          style: TextStyle(
            color: colors.textLabel,
            fontSize: 14,
          ),
        ),
        PopupMenuButton<EmployeeStatus>(
          initialValue: _currentStatus,
          color: colors.card,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
            side: BorderSide(color: colors.divider),
          ),
          onSelected: _onStatusChanged,
          itemBuilder: (context) => [
            PopupMenuItem(
              value: EmployeeStatus.active,
              child: Row(
                children: [
                  Container(
                    width: 10,
                    height: 10,
                    decoration: const BoxDecoration(
                      color: Color(0xFF2EBD59),
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Text(
                    'Ativo',
                    style: TextStyle(
                      color: colors.textPrimary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
            PopupMenuItem(
              value: EmployeeStatus.inactive,
              child: Row(
                children: [
                  Container(
                    width: 10,
                    height: 10,
                    decoration: BoxDecoration(
                      color: colors.primary,
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Text(
                    'Inativo',
                    style: TextStyle(
                      color: colors.textPrimary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ],
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
            decoration: BoxDecoration(
              color: statusColor,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (_isUpdatingStatus)
                  const SizedBox(
                    width: 14,
                    height: 14,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: Colors.white,
                    ),
                  )
                else ...[
                  Text(
                    _currentStatus.label,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(width: 6),
                  const Icon(
                    Icons.keyboard_arrow_down,
                    color: Colors.white,
                    size: 18,
                  ),
                ],
              ],
            ),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final isDark = context.isDarkTheme;

    return Scaffold(
      backgroundColor: colors.background,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                ColorFiltered(
                  colorFilter: const ColorFilter.matrix(<double>[
                    0.13, 0.43, 0.04, 0, 0,
                    0.13, 0.43, 0.04, 0, 0,
                    0.13, 0.43, 0.04, 0, 0,
                    0, 0, 0, 1, 0,
                  ]),
                  child: Image.asset(
                    'assets/images/mecanicoTelaDados.jpg',
                    height: 380,
                    width: double.infinity,
                    fit: BoxFit.cover,
                    alignment: Alignment.topCenter,
                  ),
                ),
                Positioned.fill(
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: isDark
                            ? [
                                const Color(0x80000000),
                                const Color(0x33000000),
                                const Color(0xD9000000),
                                colors.background,
                              ]
                            : [
                                const Color(0x80000000),
                                const Color(0x1A000000),
                                colors.background.withValues(alpha: 0.78),
                                colors.background,
                              ],
                        stops: const [0.0, 0.35, 0.75, 1.0],
                      ),
                    ),
                  ),
                ),
                SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 12,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        InkWell(
                          onTap: () => Navigator.of(context).pop(),
                          borderRadius: BorderRadius.circular(24),
                          child: Container(
                            width: 44,
                            height: 44,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: const Color(0x99141416),
                              border: Border.all(
                                color: const Color(0xFFE59828),
                                width: 1.5,
                              ),
                            ),
                            child: const Icon(
                              Icons.chevron_left,
                              color: Colors.white,
                              size: 28,
                            ),
                          ),
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          mainAxisSize: MainAxisSize.min,
                          children: const [
                            Text(
                              'Visualizar',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              'Colaborador',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Informações gerais:',
                    style: TextStyle(
                      color: colors.textPrimary,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 18,
                      vertical: 14,
                    ),
                    decoration: BoxDecoration(
                      color: colors.surfaceElevated,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: colors.cardBorder),
                    ),
                    child: Column(
                      children: [
                        _buildInfoRow(
                          label: 'Nome',
                          value: _employee.name,
                        ),
                        Divider(
                          color: colors.divider,
                          height: 26,
                          thickness: 1,
                        ),
                        _buildInfoRow(
                          label: 'CPF',
                          value: _employee.formattedCpf,
                        ),
                        Divider(
                          color: colors.divider,
                          height: 26,
                          thickness: 1,
                        ),
                        _buildRolesRow(),
                        Divider(
                          color: colors.divider,
                          height: 26,
                          thickness: 1,
                        ),
                        _buildStatusRow(),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}
