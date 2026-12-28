import 'package:material_ui/material_ui.dart';

class FeedScreen extends StatefulWidget {
  const FeedScreen({super.key});

  @override
  State<FeedScreen> createState() => _FeedScreenState();
}

class _FeedScreenState extends State<FeedScreen> {
  static const Color maroon = Color(0xFF82110F);
  static const Color cream = Color(0xFFF9F7F3);
  static const Color darkText = Color(0xFF2B2B2B);
  static const Color greyText = Color(0xFF777777);
  static const Color border = Color(0xFFE6E2DB);

  final List<Map<String, String>> reports = [
    {
      'category': 'Streetlights',
      'status': 'Pending',
      'initial': 'NL',
      'name': 'N******** **********',
      'date': 'Feb 2 · 4:36 PM',
      'location': 'Purok 2, Barangay Dasmarinas',
      'description': 'Two streetlights near the covered court have been out for three nights, making the corner walkway dark for commuters.',
    },
    {
      'category': 'Road Damage',
      'status': 'In Progress',
      'initial': 'JD',
      'name': 'J******** **********',
      'date': 'Feb 1 · 10:20 AM',
      'location': 'Aguinaldo Highway, Barangay Salitran II',
      'description': 'A large pothole has been reported along the road. Residents are advised to be careful when passing through the area.',
    },
  ];

  final List<String> categories = [
    'Streetlights',
    'Road Damage',
    'Garbage',
    'Drainage',
    'Public Safety',
    'Other',
  ];

  void _showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        behavior: SnackBarBehavior.floating,
        backgroundColor: maroon,
      ),
    );
  }

  void _showNewReportDialog() {
    final locationController = TextEditingController();
    final descriptionController = TextEditingController();
    String selectedCategory = categories.first;

    showDialog(
      context: context,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              backgroundColor: cream,
              title: const Text(
                'Submit a Report',
                style: TextStyle(color: maroon, fontWeight: FontWeight.bold),
              ),
              content: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Report Category'),
                    const SizedBox(height: 7),
                    DropdownButtonFormField<String>(
                      value: selectedCategory,
                      decoration: _inputDecoration(),
                      items: categories.map((category) {
                        return DropdownMenuItem(
                          value: category,
                          child: Text(category),
                        );
                      }).toList(),
                      onChanged: (value) {
                        if (value != null) {
                          setDialogState(() {
                            selectedCategory = value;
                          });
                        }
                      },
                    ),
                    const SizedBox(height: 16),
                    const Text('Location'),
                    const SizedBox(height: 7),
                    TextField(
                      controller: locationController,
                      decoration: _inputDecoration(
                        hint: 'Enter the location of the concern',
                        icon: Icons.location_on_outlined,
                      ),
                    ),
                    const SizedBox(height: 16),
                    const Text('Description'),
                    const SizedBox(height: 7),
                    TextField(
                      controller: descriptionController,
                      maxLines: 4,
                      decoration: _inputDecoration(
                        hint: 'Describe the issue...',
                      ),
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      'Note: This is a frontend demonstration. '
                      'Your report will only be saved locally.',
                      style: TextStyle(fontSize: 11, color: greyText),
                    ),
                  ],
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(dialogContext),
                  child: const Text(
                    'Cancel',
                    style: TextStyle(color: greyText),
                  ),
                ),
                ElevatedButton(
                  onPressed: () {
                    if (locationController.text.trim().isEmpty ||
                        descriptionController.text.trim().isEmpty) {
                      _showMessage('Please complete all required fields.');
                      return;
                    }

                    setState(() {
                      reports.insert(0, {
                        'category': selectedCategory,
                        'status': 'Pending',
                        'initial': 'JD',
                        'name': 'Juan Dela Cruz',
                        'date': 'Just now',
                        'location': locationController.text.trim(),
                        'description': descriptionController.text.trim(),
                      });
                    });

                    Navigator.pop(dialogContext);
                    _showMessage('Report submitted successfully!');
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: maroon,
                    foregroundColor: Colors.white,
                  ),
                  child: const Text('Submit Report'),
                ),
              ],
            );
          },
        );
      },
    ).then((_) {
      locationController.dispose();
      descriptionController.dispose();
    });
  }

  InputDecoration _inputDecoration({String? hint, IconData? icon}) {
    return InputDecoration(
      hintText: hint,
      prefixIcon: icon != null ? Icon(icon, color: greyText) : null,
      filled: true,
      fillColor: Colors.white,
      contentPadding: const EdgeInsets.symmetric(horizontal: 13, vertical: 13),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: border),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: border),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: maroon),
      ),
    );
  }

  void _showReportDetails(Map<String, String> report) {
    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          backgroundColor: cream,
          title: const Text(
            'Report Details',
            style: TextStyle(color: maroon, fontWeight: FontWeight.bold),
          ),
          content: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                _detail('Category', report['category']!),
                _detail('Status', report['status']!),
                _detail('Reported by', report['name']!),
                _detail('Date', report['date']!),
                _detail('Location', report['location']!),
                _detail('Description', report['description']!),
                const SizedBox(height: 10),
                Container(
                  height: 130,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: const Color(0xFFE8E5DC),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Icon(
                    Icons.image_outlined,
                    size: 38,
                    color: Color(0xFF99978F),
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'No report image attached.',
                  style: TextStyle(color: greyText, fontSize: 11),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('Close', style: TextStyle(color: maroon)),
            ),
          ],
        );
      },
    );
  }

  Widget _detail(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: const TextStyle(fontSize: 11, color: greyText)),
          const SizedBox(height: 3),
          Text(
            value,
            style: const TextStyle(
              fontSize: 13,
              color: darkText,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: cream,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
                children: [
                  _buildPageTitle(),
                  const SizedBox(height: 18),
                  ...reports.map(
                    (report) => Padding(
                      padding: const EdgeInsets.only(bottom: 17),
                      child: _buildReportCard(report),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPageTitle() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Text(
          'Report Feed',
          style: TextStyle(
            fontSize: 23,
            fontWeight: FontWeight.w600,
            color: darkText,
          ),
        ),
        ElevatedButton.icon(
          onPressed: _showNewReportDialog,
          icon: const Icon(Icons.add, size: 18),
          label: const Text('New Report'),
          style: ElevatedButton.styleFrom(
            backgroundColor: maroon,
            foregroundColor: Colors.white,
            elevation: 0,
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(25),
            ),
            textStyle: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildReportCard(Map<String, String> report) {
    final status = report['status']!;
    final isPending = status == 'Pending';

    final statusColor = isPending
        ? const Color(0xFF267A54)
        : const Color(0xFF9A7200);

    final statusBackground = isPending
        ? const Color(0xFFE5F3EA)
        : const Color(0xFFFFF2CC);

    return InkWell(
      onTap: () => _showReportDetails(report),
      borderRadius: BorderRadius.circular(17),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(17),
          border: Border.all(color: border),
        ),
        clipBehavior: Clip.antiAlias,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 13),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 11,
                      vertical: 7,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF3F1ED),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      children: [
                        const Icon(
                          Icons.lightbulb_outline,
                          size: 13,
                          color: greyText,
                        ),
                        const SizedBox(width: 5),
                        Text(
                          report['category']!,
                          style: const TextStyle(fontSize: 11, color: greyText),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 11,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: statusBackground,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.circle, size: 9, color: statusColor),
                        const SizedBox(width: 5),
                        Text(
                          status,
                          style: TextStyle(
                            color: statusColor,
                            fontSize: 11,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const Divider(height: 1, color: border),
            Container(
              width: double.infinity,
              height: 165,
              color: const Color(0xFFE8E5DC),
              child: const Icon(
                Icons.image_outlined,
                size: 37,
                color: Color(0xFF99978F),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(15),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      CircleAvatar(
                        radius: 15,
                        backgroundColor: const Color(0xFFE6F1EB),
                        child: Text(
                          report['initial']!,
                          style: const TextStyle(
                            fontSize: 10,
                            color: Color(0xFF267A54),
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          report['name']!,
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: darkText,
                          ),
                        ),
                      ),
                      Text(
                        report['date']!,
                        style: const TextStyle(fontSize: 10, color: greyText),
                      ),
                    ],
                  ),
                  const SizedBox(height: 13),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Icon(
                        Icons.location_on_outlined,
                        size: 16,
                        color: greyText,
                      ),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          report['location']!,
                          style: const TextStyle(fontSize: 12, color: greyText),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text(
                    report['description']!,
                    style: const TextStyle(
                      fontSize: 12,
                      height: 1.5,
                      color: darkText,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Align(
                    alignment: Alignment.centerRight,
                    child: Text(
                      'Tap to view details',
                      style: TextStyle(fontSize: 10, color: maroon),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
