import 'package:flutter/material.dart';

class InputDataPage extends StatefulWidget {
  final Function(Map<String, dynamic>) onDataSubmitted;

  const InputDataPage({super.key, required this.onDataSubmitted});

  @override
  State<InputDataPage> createState() => _InputDataPageState();
}

class _InputDataPageState extends State<InputDataPage> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _deviceIdController = TextEditingController();
  final TextEditingController _deviceNameController = TextEditingController();
  final TextEditingController _energyController = TextEditingController();
  final TextEditingController _notesController = TextEditingController();

  DateTime? _selectedDate;

  void _submitForm() {
    if (_formKey.currentState!.validate() && _selectedDate != null) {
      widget.onDataSubmitted({
        'date': _selectedDate,
        'device': _deviceIdController.text,
        'deviceName': _deviceNameController.text,
        'energy': double.tryParse(_energyController.text) ?? 0,
        'notes': _notesController.text,
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            '✅ Data submitted successfully!',
            style: TextStyle(fontSize: 16),
          ),
          backgroundColor: Colors.green,
          behavior: SnackBarBehavior.floating,
        ),
      );

      _deviceIdController.clear();
      _deviceNameController.clear();
      _energyController.clear();
      _notesController.clear();
      setState(() => _selectedDate = null);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            '⚠️ Please fill all required fields!',
            style: TextStyle(fontSize: 16),
          ),
          backgroundColor: Colors.redAccent,
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: now,
      firstDate: DateTime(2020),
      lastDate: DateTime(2035),
    );
    if (picked != null) {
      setState(() => _selectedDate = picked);
    }
  }

  @override
  Widget build(BuildContext context) {
    final textStyle = const TextStyle(fontSize: 18);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(24.0),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 650),
          child: Card(
            color: const Color(0xFFF9FAFB),
            elevation: 10,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            child: Padding(
              padding: const EdgeInsets.all(28.0),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // HEADER
                    Row(
                      children: const [
                        Icon(
                          Icons.energy_savings_leaf_rounded,
                          color: Color(0xFF1565C0),
                          size: 32,
                        ),
                        SizedBox(width: 10),
                        Text(
                          "Input New Energy Data",
                          style: TextStyle(
                            fontSize: 26,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF1565C0),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 25),

                    // DATE
                    GestureDetector(
                      onTap: _pickDate,
                      child: AbsorbPointer(
                        child: TextFormField(
                          decoration: InputDecoration(
                            labelText: 'Date *',
                            prefixIcon: const Icon(Icons.calendar_today),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(14),
                            ),
                            filled: true,
                            fillColor: Colors.white,
                          ),
                          style: textStyle,
                          controller: TextEditingController(
                            text:
                                _selectedDate == null
                                    ? ''
                                    : '${_selectedDate!.day}/${_selectedDate!.month}/${_selectedDate!.year}',
                          ),
                          validator:
                              (_) =>
                                  _selectedDate == null
                                      ? 'Please select a date'
                                      : null,
                        ),
                      ),
                    ),
                    const SizedBox(height: 18),

                    // DEVICE ID
                    TextFormField(
                      controller: _deviceIdController,
                      decoration: InputDecoration(
                        labelText: 'Device ID *',
                        prefixIcon: const Icon(Icons.devices_other),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                        filled: true,
                        fillColor: Colors.white,
                      ),
                      style: textStyle,
                      validator:
                          (value) =>
                              value == null || value.isEmpty
                                  ? 'Please enter a device ID'
                                  : null,
                    ),
                    const SizedBox(height: 18),

                    // DEVICE NAME
                    TextFormField(
                      controller: _deviceNameController,
                      decoration: InputDecoration(
                        labelText: 'Device Name *',
                        prefixIcon: const Icon(Icons.label_important_outline),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                        filled: true,
                        fillColor: Colors.white,
                      ),
                      style: textStyle,
                      validator:
                          (value) =>
                              value == null || value.isEmpty
                                  ? 'Please enter a device name'
                                  : null,
                    ),
                    const SizedBox(height: 18),

                    // ENERGY USED
                    TextFormField(
                      controller: _energyController,
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(
                        labelText: 'Energy Used (kWh) *',
                        prefixIcon: const Icon(Icons.bolt_outlined),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                        filled: true,
                        fillColor: Colors.white,
                      ),
                      style: textStyle,
                      validator:
                          (value) =>
                              value == null || value.isEmpty
                                  ? 'Please enter energy used'
                                  : null,
                    ),
                    const SizedBox(height: 18),

                    // NOTES
                    TextFormField(
                      controller: _notesController,
                      maxLines: 3,
                      decoration: InputDecoration(
                        labelText: 'Notes (optional)',
                        prefixIcon: Padding(
                          padding: const EdgeInsets.only(bottom: 45),
                          child: Icon(
                            Icons.note_alt_outlined,
                            color: Colors.grey[700],
                          ),
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                        filled: true,
                        fillColor: Colors.white,
                        alignLabelWithHint: false,
                      ),
                      style: textStyle,
                    ),
                    const SizedBox(height: 15),

                    // SUBMIT BUTTON
                    Center(
                      child: ElevatedButton.icon(
                        onPressed: _submitForm,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF1565C0),
                          foregroundColor: Colors.white,
                          minimumSize: const Size(220, 55),
                          textStyle: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                          shadowColor: Colors.black54,
                          elevation: 8,
                        ),
                        icon: const Icon(Icons.cloud_upload_rounded, size: 26),
                        label: const Text("Submit Data"),
                      ),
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
