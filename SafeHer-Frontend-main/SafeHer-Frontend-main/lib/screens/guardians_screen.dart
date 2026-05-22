import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';

class GuardiansScreen extends StatefulWidget {
  const GuardiansScreen({super.key});

  @override
  State<GuardiansScreen> createState() => _GuardiansScreenState();
}

class _GuardiansScreenState extends State<GuardiansScreen> {
  List<dynamic> _guardians = [];
  bool _isLoading = true;
  String? _errorMessage;
  final String _testUid = "gZjd2nm5MKPF20xJll9srBfoVao1";

  @override
  void initState() {
    super.initState();
    _fetchGuardians();
  }

  Future<void> _fetchGuardians() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      final response = await http.get(
        Uri.parse("http://127.0.0.1:5000/api/guardians/$_testUid"),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        if (data["success"] == true) {
          setState(() {
            _guardians = data["guardians"] ?? [];
            _isLoading = false;
          });
        } else {
          setState(() {
            _errorMessage = data["error"] ?? "Failed to load guardians";
            _isLoading = false;
          });
        }
      } else {
        setState(() {
          _errorMessage = "Server returned status code: ${response.statusCode}";
          _isLoading = false;
        });
      }
    } catch (e) {
      setState(() {
        _errorMessage = "Could not connect to SafeHer server.";
        _isLoading = false;
      });
      print("Fetch guardians error: $e");
    }
  }

  Future<void> _addGuardian(String name, String phone, String relation) async {
    setState(() => _isLoading = true);
    try {
      final response = await http.post(
        Uri.parse("http://127.0.0.1:5000/api/guardians/add"),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          "uid": _testUid,
          "name": name,
          "phone": phone,
          "relation": relation,
        }),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        if (data["success"] == true) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text("$name added successfully!"),
              backgroundColor: Colors.green,
            ),
          );
          _fetchGuardians();
        } else {
          setState(() => _isLoading = false);
          _showError(data["error"] ?? "Failed to add guardian");
        }
      } else {
        setState(() => _isLoading = false);
        _showError("Server error: ${response.statusCode}");
      }
    } catch (e) {
      setState(() => _isLoading = false);
      _showError("Connection failed. Guardian not added.");
    }
  }

  Future<void> _deleteGuardian(String phone, String name) async {
    // Keep local backup for undo/fallback
    final int index = _guardians.indexWhere((g) => g["phone"] == phone);
    final Map<String, dynamic> deletedItem = _guardians[index];

    setState(() {
      _guardians.removeAt(index);
    });

    try {
      final response = await http.post(
        Uri.parse("http://127.0.0.1:5000/api/guardians/delete"),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          "uid": _testUid,
          "phone": phone,
        }),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        if (data["success"] == true) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text("Removed $name from trusted guardians"),
              backgroundColor: kPurple,
              action: SnackBarAction(
                label: "Undo",
                textColor: Colors.white,
                onPressed: () {
                  _addGuardian(deletedItem["name"], deletedItem["phone"], deletedItem["relation"]);
                },
              ),
            ),
          );
        } else {
          _restoreGuardian(index, deletedItem, data["error"] ?? "Deletion failed");
        }
      } else {
        _restoreGuardian(index, deletedItem, "Server error: ${response.statusCode}");
      }
    } catch (e) {
      _restoreGuardian(index, deletedItem, "Network failure. guardian not deleted.");
    }
  }

  void _restoreGuardian(int index, Map<String, dynamic> item, String error) {
    setState(() {
      _guardians.insert(index, item);
    });
    _showError(error);
  }

  void _showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.redAccent,
      ),
    );
  }

  void _showAddBottomSheet() {
    final formKey = GlobalKey<FormState>();
    final nameCtrl = TextEditingController();
    final phoneCtrl = TextEditingController();
    String selectedRelation = "Mom";

    final relations = ["Mom", "Dad", "Husband", "Sister", "Brother", "Friend", "Spouse", "Other"];

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            return Container(
              padding: EdgeInsets.only(
                left: 24,
                right: 24,
                top: 24,
                bottom: MediaQuery.of(context).viewInsets.bottom + 24,
              ),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(30),
                  topRight: Radius.circular(30),
                ),
              ),
              child: Form(
                key: formKey,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Center(
                      child: Container(
                        width: 44,
                        height: 5,
                        decoration: BoxDecoration(
                          color: Colors.grey[300],
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    const Text(
                      "Add Trusted Guardian",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: kText,
                      ),
                    ),
                    const SizedBox(height: 6),
                    const Text(
                      "They will be alerted immediately if you trigger an SOS.",
                      style: TextStyle(fontSize: 13, color: kSubtext),
                    ),
                    const SizedBox(height: 20),
                    TextFormField(
                      controller: nameCtrl,
                      style: const TextStyle(fontSize: 15, color: kText),
                      decoration: InputDecoration(
                        labelText: "Guardian's Name",
                        labelStyle: const TextStyle(color: kSubtext),
                        prefixIcon: const Icon(Icons.person_outline_rounded, color: kPurple),
                        filled: true,
                        fillColor: kBg,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                          borderSide: BorderSide.none,
                        ),
                      ),
                      validator: (v) => (v == null || v.trim().isEmpty) ? "Please enter a name" : null,
                    ),
                    const SizedBox(height: 14),
                    TextFormField(
                      controller: phoneCtrl,
                      keyboardType: TextInputType.phone,
                      style: const TextStyle(fontSize: 15, color: kText),
                      decoration: InputDecoration(
                        labelText: "Phone Number",
                        labelStyle: const TextStyle(color: kSubtext),
                        hintText: "+919876543210",
                        prefixIcon: const Icon(Icons.phone_outlined, color: kPurple),
                        filled: true,
                        fillColor: kBg,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                          borderSide: BorderSide.none,
                        ),
                      ),
                      validator: (v) {
                        if (v == null || v.trim().isEmpty) {
                          return "Please enter a phone number";
                        }
                        if (!v.startsWith("+")) {
                          return "Include country code (e.g. +91)";
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 14),
                    const Text(
                      "Relationship",
                      style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14, color: kText),
                    ),
                    const SizedBox(height: 8),
                    SizedBox(
                      height: 38,
                      child: ListView.separated(
                        scrollDirection: Axis.horizontal,
                        itemCount: relations.length,
                        separatorBuilder: (_, __) => const SizedBox(width: 8),
                        itemBuilder: (context, index) {
                          final rel = relations[index];
                          final isSel = selectedRelation == rel;
                          return ChoiceChip(
                            label: Text(rel),
                            selected: isSel,
                            onSelected: (selected) {
                              if (selected) {
                                setModalState(() {
                                  selectedRelation = rel;
                                });
                              }
                            },
                            selectedColor: kPurple,
                            disabledColor: kBg,
                            backgroundColor: kBg,
                            labelStyle: TextStyle(
                              color: isSel ? Colors.white : kText,
                              fontSize: 12,
                              fontWeight: isSel ? FontWeight.bold : FontWeight.normal,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(20),
                              side: BorderSide.none,
                            ),
                            showCheckmark: false,
                          );
                        },
                      ),
                    ),
                    const SizedBox(height: 26),
                    GradientButton(
                      label: "Save Guardian",
                      onTap: () {
                        if (formKey.currentState!.validate()) {
                          Navigator.pop(context);
                          _addGuardian(
                            nameCtrl.text.trim(),
                            phoneCtrl.text.trim(),
                            selectedRelation,
                          );
                        }
                      },
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBg,
      body: SafeArea(
        child: Column(
          children: [
            PageHeader(
              title: "Trusted Guardians",
              actions: [
                IconButton(
                  icon: const Icon(Icons.refresh_rounded, color: kPurple),
                  onPressed: _fetchGuardians,
                ),
              ],
            ),
            const SizedBox(height: 12),
            Expanded(child: _buildBody()),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _showAddBottomSheet,
        backgroundColor: kPink,
        icon: const Icon(Icons.add_moderator_rounded, color: Colors.white),
        label: const Text(
          "Add Guardian",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      ),
    );
  }

  Widget _buildBody() {
    if (_isLoading && _guardians.isEmpty) {
      return const Center(
        child: CircularProgressIndicator(
          valueColor: AlwaysStoppedAnimation<Color>(kPink),
        ),
      );
    }

    if (_errorMessage != null && _guardians.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.error_outline_rounded, color: Colors.redAccent, size: 48),
              const SizedBox(height: 16),
              Text(
                _errorMessage!,
                style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 16, color: kText),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: kPurple,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                ),
                onPressed: _fetchGuardians,
                icon: const Icon(Icons.refresh_rounded),
                label: const Text("Retry"),
              )
            ],
          ),
        ),
      );
    }

    if (_guardians.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(32.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: kPurple.withOpacity(0.06),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.shield_outlined,
                  color: kPurple,
                  size: 64,
                ),
              ),
              const SizedBox(height: 24),
              const Text(
                "No Guardians Added",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: kText),
              ),
              const SizedBox(height: 8),
              const Text(
                "Add your trusted family and friends so they can receive coordinate alerts during emergencies.",
                style: TextStyle(color: kSubtext, fontSize: 13, height: 1.45),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      itemCount: _guardians.length,
      itemBuilder: (context, index) {
        final g = _guardians[index];
        final String name = g["name"] ?? "Guardian";
        final String phone = g["phone"] ?? "";
        final String relation = g["relation"] ?? "Contact";
        final String initial = name.isNotEmpty ? name[0].toUpperCase() : "G";

        return Container(
          margin: const EdgeInsets.only(bottom: 12),
          child: Dismissible(
            key: Key(phone),
            direction: DismissDirection.endToStart,
            background: Container(
              alignment: Alignment.centerRight,
              padding: const EdgeInsets.only(right: 20),
              decoration: BoxDecoration(
                color: Colors.redAccent,
                borderRadius: BorderRadius.circular(18),
              ),
              child: const Icon(Icons.delete_sweep_rounded, color: Colors.white, size: 28),
            ),
            onDismissed: (direction) {
              _deleteGuardian(phone, name);
            },
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              decoration: kCardDecoration,
              child: Row(
                children: [
                  GradientAvatar(letter: initial),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Text(
                              name,
                              style: const TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                                color: kText,
                              ),
                            ),
                            const SizedBox(width: 8),
                            PillTag(relation),
                          ],
                        ),
                        const SizedBox(height: 4),
                        Text(
                          phone,
                          style: const TextStyle(fontSize: 13, color: kSubtext),
                        ),
                      ],
                    ),
                  ),
                  const Icon(
                    Icons.drag_indicator_rounded,
                    color: Colors.grey,
                    size: 20,
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
