import 'package:flutter/material.dart';

class AddCncPlanScreen extends StatefulWidget {
  const AddCncPlanScreen({Key? key}) : super(key: key);

  @override
  State<AddCncPlanScreen> createState() => _AddCncPlanScreenState();
}

class _AddCncPlanScreenState extends State<AddCncPlanScreen> {
  final _machineController = TextEditingController(text: 'CNC Milling machine 02');
  final _jobController = TextEditingController(text: 'Flange Plate 120mm');
  final _dateController = TextEditingController(text: '30 / 11 / 2026');
  final _timeController = TextEditingController(text: '14 : 00');
  final _operationController = TextEditingController(text: 'Rough cut & Face milling');
  final _durationController = TextEditingController(text: '3h 15m');
  final _targetQtyController = TextEditingController(text: '50');
  final _operatorController = TextEditingController(text: 'Kishore Dave');
  final _notesController = TextEditingController();

  String _selectedPriority = 'Medium';

  @override
  void dispose() {
    _machineController.dispose();
    _jobController.dispose();
    _dateController.dispose();
    _timeController.dispose();
    _operationController.dispose();
    _durationController.dispose();
    _targetQtyController.dispose();
    _operatorController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  void _submit() {
    if (_jobController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter job / part name')),
      );
      return;
    }

    Navigator.pop(context, {
      'machine': _machineController.text.trim(),
      'job': _jobController.text.trim(),
      'date': _dateController.text.trim(),
      'time': _timeController.text.trim(),
      'operation': _operationController.text.trim(),
      'duration': _durationController.text.trim(),
      'quantity': _targetQtyController.text.trim(),
      'operator': _operatorController.text.trim(),
      'priority': _selectedPriority,
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Text(
              'Add New CNC Plan',
              style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 18),
            ),
            Text(
              'Plan and schedule CNC operations',
              style: TextStyle(color: Colors.grey, fontSize: 12),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.save_outlined, color: Colors.black),
            onPressed: _submit,
          )
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildLabel('Machine Name :'),
            _buildTextField(controller: _machineController, hint: 'Enter machine name', icon: Icons.precision_manufacturing, iconColor: Colors.blue),
            const SizedBox(height: 16),

            _buildLabel('Job / Part :'),
            _buildTextField(controller: _jobController, hint: 'Job or Part', icon: Icons.inventory_2, iconColor: Colors.green),
            const SizedBox(height: 16),

            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildLabel('Plan Date :'),
                      _buildTextField(controller: _dateController, hint: 'DD / MM / YYYY', icon: Icons.calendar_today, iconColor: Colors.purple),
                    ],
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildLabel('Planned Start Time :'),
                      _buildTextField(controller: _timeController, hint: '00 : 00', icon: Icons.access_time, iconColor: Colors.orange),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            _buildLabel('Operation / Task :'),
            _buildTextField(
              controller: _operationController,
              hint: 'Enter operation or task details',
              icon: Icons.notes,
              iconColor: Colors.amber,
              maxLines: 3,
            ),
            const SizedBox(height: 16),

            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildLabel('Planned Duration :'),
                      _buildTextField(controller: _durationController, hint: 'e.g. 2h 30m', icon: Icons.timer, iconColor: Colors.blue, suffix: 'hr'),
                    ],
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildLabel('Target Quantity :'),
                      _buildTextField(controller: _targetQtyController, hint: 'Enter quantity', icon: Icons.track_changes, iconColor: Colors.green, suffix: 'pcs'),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            _buildLabel('Assigned To (Operator) :'),
            _buildTextField(controller: _operatorController, hint: 'Operator Name', icon: Icons.assignment_ind, iconColor: Colors.redAccent),
            const SizedBox(height: 16),

            _buildLabel('Notes (Optional) :'),
            _buildTextField(
              controller: _notesController,
              hint: 'Enter notes',
              icon: Icons.notes,
              iconColor: Colors.greenAccent,
              maxLines: 2,
            ),
            const SizedBox(height: 16),

            _buildLabel('Priority', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            const SizedBox(height: 8),
            Row(
              children: [
                _buildPriorityButton('Low'),
                const SizedBox(width: 12),
                _buildPriorityButton('Medium'),
                const SizedBox(width: 12),
                _buildPriorityButton('High'),
              ],
            ),

            const SizedBox(height: 32),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: _submit,
                icon: const Icon(Icons.add, color: Colors.white),
                label: const Text('Save Plan', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLabel(String text, {TextStyle? style}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Text(
        text,
        style: style ?? const TextStyle(fontWeight: FontWeight.w500, color: Colors.black87),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String hint,
    required IconData icon,
    required Color iconColor,
    String? suffix,
    int maxLines = 1,
  }) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        crossAxisAlignment: maxLines > 1 ? CrossAxisAlignment.start : CrossAxisAlignment.center,
        children: [
          Padding(
            padding: EdgeInsets.only(left: 12.0, right: 8.0, top: maxLines > 1 ? 12.0 : 0.0),
            child: Icon(icon, color: iconColor, size: 20),
          ),
          Expanded(
            child: TextField(
              controller: controller,
              maxLines: maxLines,
              decoration: InputDecoration(
                hintText: hint,
                hintStyle: const TextStyle(color: Colors.grey),
                border: InputBorder.none,
                contentPadding: EdgeInsets.symmetric(vertical: maxLines > 1 ? 16 : 0),
              ),
            ),
          ),
          if (suffix != null)
            Padding(
              padding: const EdgeInsets.only(right: 16.0),
              child: Text(suffix, style: const TextStyle(color: Colors.grey)),
            )
        ],
      ),
    );
  }

  Widget _buildPriorityButton(String priority) {
    final isSelected = _selectedPriority == priority;
    Color textColor;
    if (isSelected) {
      textColor = Colors.white;
    } else {
      switch (priority) {
        case 'Low':
        case 'Medium':
          textColor = Colors.blue;
          break;
        case 'High':
          textColor = Colors.red;
          break;
        default:
          textColor = Colors.black;
      }
    }

    return Expanded(
      child: GestureDetector(
        onTap: () {
          setState(() {
            _selectedPriority = priority;
          });
        },
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: isSelected ? Colors.blue : Colors.white,
            border: Border.all(color: isSelected ? Colors.blue : Colors.grey.shade300),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Center(
            child: Text(
              priority,
              style: TextStyle(
                color: textColor,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
