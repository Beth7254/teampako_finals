import 'package:flutter/material.dart';

class DataPage extends StatefulWidget {
  final List<Map<String, dynamic>> submittedData;
  final Function(List<Map<String, dynamic>>) onUpdateData;

  const DataPage({
    super.key,
    required this.submittedData,
    required this.onUpdateData,
  });

  @override
  State<DataPage> createState() => _DataPageState();
}

class _DataPageState extends State<DataPage> {
  String _searchQuery = '';
  String _sortOption = 'Date';
  int? _hoveredRow;

  void _editEntry(int index) {
    final entry = widget.submittedData[index];
    final deviceController = TextEditingController(text: entry['device']);
    final deviceNameController = TextEditingController(
      text: entry['deviceName'] ?? '',
    );
    final energyController = TextEditingController(
      text: entry['energy'].toString(),
    );
    final notesController = TextEditingController(text: entry['notes']);
    DateTime selectedDate = entry['date'];

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          child: Container(
            width: 500,
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: Colors.blueAccent.withOpacity(0.2),
                  blurRadius: 15,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(
                    Icons.edit_note,
                    size: 60,
                    color: Color(0xFF1565C0),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    "Edit Data Entry",
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF1565C0),
                    ),
                  ),
                  const SizedBox(height: 25),

                  // Date
                  GestureDetector(
                    onTap: () async {
                      final picked = await showDatePicker(
                        context: context,
                        initialDate: selectedDate,
                        firstDate: DateTime(2020),
                        lastDate: DateTime(2035),
                      );
                      if (picked != null) setState(() => selectedDate = picked);
                    },
                    child: AbsorbPointer(
                      child: TextFormField(
                        style: const TextStyle(fontSize: 18),
                        decoration: InputDecoration(
                          labelText: 'Date',
                          prefixIcon: const Icon(
                            Icons.calendar_today,
                            size: 28,
                          ),
                          contentPadding: const EdgeInsets.symmetric(
                            vertical: 20,
                          ),
                          filled: true,
                          fillColor: Colors.grey.shade100,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                        controller: TextEditingController(
                          text:
                              "${selectedDate.day}/${selectedDate.month}/${selectedDate.year}",
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 15),

                  // Device ID
                  TextField(
                    controller: deviceController,
                    style: const TextStyle(fontSize: 18),
                    decoration: InputDecoration(
                      labelText: 'Device ID',
                      prefixIcon: const Icon(Icons.devices_other, size: 28),
                      contentPadding: const EdgeInsets.symmetric(vertical: 20),
                      filled: true,
                      fillColor: Colors.grey.shade100,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                  ),
                  const SizedBox(height: 15),

                  // Device Name
                  TextField(
                    controller: deviceNameController,
                    style: const TextStyle(fontSize: 18),
                    decoration: InputDecoration(
                      labelText: 'Device Name',
                      prefixIcon: const Icon(
                        Icons.label_important_outline,
                        size: 28,
                      ),
                      contentPadding: const EdgeInsets.symmetric(vertical: 20),
                      filled: true,
                      fillColor: Colors.grey.shade100,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                  ),
                  const SizedBox(height: 15),

                  // Energy
                  TextField(
                    controller: energyController,
                    keyboardType: TextInputType.number,
                    style: const TextStyle(fontSize: 18),
                    decoration: InputDecoration(
                      labelText: 'Energy (kWh)',
                      prefixIcon: const Icon(Icons.bolt_outlined, size: 28),
                      contentPadding: const EdgeInsets.symmetric(vertical: 20),
                      filled: true,
                      fillColor: Colors.grey.shade100,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                  ),
                  const SizedBox(height: 15),

                  // Notes (aligned icon)
                  TextField(
                    controller: notesController,
                    style: const TextStyle(fontSize: 18),
                    decoration: InputDecoration(
                      labelText: 'Notes',
                      prefixIcon: const Icon(Icons.note_alt_outlined, size: 28),
                      contentPadding: const EdgeInsets.symmetric(vertical: 20),
                      filled: true,
                      fillColor: Colors.grey.shade100,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                  ),
                  const SizedBox(height: 15),

                  // Buttons
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      ElevatedButton.icon(
                        onPressed: () => Navigator.pop(context),
                        icon: const Icon(Icons.cancel, size: 24),
                        label: const Text(
                          "Cancel",
                          style: TextStyle(fontSize: 18),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.grey.shade300,
                          foregroundColor: Colors.black87,
                          padding: const EdgeInsets.symmetric(
                            vertical: 14,
                            horizontal: 24,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      ),
                      ElevatedButton.icon(
                        onPressed: () {
                          final updatedEntry = {
                            'date': selectedDate,
                            'device': deviceController.text,
                            'deviceName': deviceNameController.text,
                            'energy':
                                double.tryParse(energyController.text) ?? 0,
                            'notes': notesController.text,
                          };

                          final updatedList = List<Map<String, dynamic>>.from(
                            widget.submittedData,
                          );
                          updatedList[index] = updatedEntry;
                          widget.onUpdateData(updatedList);
                          Navigator.pop(context);
                        },
                        icon: const Icon(Icons.save, size: 26),
                        label: const Text(
                          "Save Changes",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF1565C0),
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(
                            vertical: 14,
                            horizontal: 24,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  List<Map<String, dynamic>> get _filteredData {
    final filtered =
        widget.submittedData.where((entry) {
          final device = entry['device'].toString().toLowerCase();
          final deviceName =
              entry['deviceName']?.toString().toLowerCase() ?? '';
          final notes = entry['notes'].toString().toLowerCase();
          final query = _searchQuery.toLowerCase();
          return device.contains(query) ||
              deviceName.contains(query) ||
              notes.contains(query);
        }).toList();

    if (_sortOption == 'Date') {
      filtered.sort((a, b) => b['date'].compareTo(a['date']));
    } else if (_sortOption == 'Energy') {
      filtered.sort((a, b) => b['energy'].compareTo(a['energy']));
    }
    return filtered;
  }

  @override
  Widget build(BuildContext context) {
    final data = _filteredData;

    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Container(
        width: double.infinity,
        constraints: const BoxConstraints(maxWidth: 1300),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(22),
          boxShadow: [
            BoxShadow(
              color: Colors.blueAccent.withOpacity(0.15),
              blurRadius: 15,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 22, horizontal: 28),
              decoration: const BoxDecoration(
                color: Color(0xFF1565C0),
                borderRadius: BorderRadius.vertical(top: Radius.circular(22)),
              ),
              child: const Text(
                "Energy Data Records",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            // Search + Sort
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 16),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      onChanged:
                          (value) => setState(() => _searchQuery = value),
                      style: const TextStyle(fontSize: 18),
                      decoration: InputDecoration(
                        hintText: 'Search by device, name, or notes...',
                        prefixIcon: const Icon(
                          Icons.search,
                          color: Colors.black54,
                        ),
                        filled: true,
                        fillColor: Colors.grey.shade100,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  DropdownButton<String>(
                    value: _sortOption,
                    onChanged:
                        (value) =>
                            setState(() => _sortOption = value ?? 'Date'),
                    items: const [
                      DropdownMenuItem(
                        value: 'Date',
                        child: Text("Sort by Date"),
                      ),
                      DropdownMenuItem(
                        value: 'Energy',
                        child: Text("Sort by Energy"),
                      ),
                    ],
                    underline: Container(),
                    style: const TextStyle(fontSize: 18, color: Colors.black87),
                    icon: const Icon(Icons.arrow_drop_down, size: 28),
                  ),
                ],
              ),
            ),

            const Divider(height: 1, thickness: 1, color: Colors.grey),

            // Table
            Expanded(
              child:
                  data.isEmpty
                      ? const Center(
                        child: Text(
                          "No data available.",
                          style: TextStyle(fontSize: 20, color: Colors.black54),
                        ),
                      )
                      : SingleChildScrollView(
                        scrollDirection: Axis.vertical,
                        child: SizedBox(
                          width: double.infinity,
                          child: DataTable(
                            columnSpacing: 24,
                            dataRowHeight: 70,
                            headingRowColor: WidgetStateProperty.all(
                              Colors.blue.shade50.withOpacity(0.4),
                            ),
                            headingTextStyle: const TextStyle(
                              color: Color(0xFF1565C0),
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                            ),
                            dataTextStyle: const TextStyle(fontSize: 17),
                            columns: const [
                              DataColumn(label: Text("Date")),
                              DataColumn(label: Text("Device ID")),
                              DataColumn(label: Text("Device Name")),
                              DataColumn(label: Text("Energy (kWh)")),
                              DataColumn(label: Text("Notes")),
                              DataColumn(label: Text("Actions")),
                            ],
                            rows: List.generate(data.length, (index) {
                              final entry = data[index];
                              return DataRow(
                                color: WidgetStateProperty.resolveWith<Color?>((
                                  states,
                                ) {
                                  if (index == _hoveredRow)
                                    return Colors.blue.shade50;
                                  return index.isEven
                                      ? Colors.grey[50]
                                      : Colors.white;
                                }),
                                onSelectChanged:
                                    (_) => setState(() => _hoveredRow = index),
                                cells: [
                                  DataCell(
                                    Text(
                                      "${entry['date'].day}/${entry['date'].month}/${entry['date'].year}",
                                    ),
                                  ),
                                  DataCell(Text(entry['device'])),
                                  DataCell(Text(entry['deviceName'] ?? "-")),
                                  DataCell(Text(entry['energy'].toString())),
                                  DataCell(
                                    Text(
                                      entry['notes'].isEmpty
                                          ? "-"
                                          : entry['notes'],
                                    ),
                                  ),
                                  DataCell(
                                    Row(
                                      children: [
                                        ElevatedButton.icon(
                                          onPressed: () => _editEntry(index),
                                          icon: const Icon(
                                            Icons.edit,
                                            size: 20,
                                          ),
                                          label: const Text("Edit"),
                                          style: ElevatedButton.styleFrom(
                                            backgroundColor: Colors.blueAccent,
                                            foregroundColor: Colors.white,
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 12,
                                              vertical: 10,
                                            ),
                                          ),
                                        ),
                                        const SizedBox(width: 8),
                                        ElevatedButton.icon(
                                          onPressed: () => _deleteEntry(index),
                                          icon: const Icon(
                                            Icons.delete,
                                            size: 20,
                                          ),
                                          label: const Text("Delete"),
                                          style: ElevatedButton.styleFrom(
                                            backgroundColor: const Color(
                                              0xFFC20000,
                                            ),
                                            foregroundColor: Colors.white,
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 12,
                                              vertical: 10,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              );
                            }),
                          ),
                        ),
                      ),
            ),
          ],
        ),
      ),
    );
  }

  void _deleteEntry(int index) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text(
            "Confirm Delete",
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          content: const Text(
            "Are you sure you want to delete this data entry?",
            style: TextStyle(fontSize: 18),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Cancel", style: TextStyle(fontSize: 16)),
            ),
            ElevatedButton(
              onPressed: () {
                final updatedList = List<Map<String, dynamic>>.from(
                  widget.submittedData,
                );
                updatedList.removeAt(index);
                widget.onUpdateData(updatedList);
                Navigator.pop(context);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.redAccent,
              ),
              child: const Text(
                "Delete",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
          ],
        );
      },
    );
  }
}
