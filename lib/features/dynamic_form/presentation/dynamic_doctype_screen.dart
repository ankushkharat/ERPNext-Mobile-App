import 'package:flutter/material.dart';

import '../../../core/network/frappe_api_service.dart';

class DynamicDocTypeScreen extends StatefulWidget {
  const DynamicDocTypeScreen({
    super.key,
    required this.apiService,
    required this.doctype,
  });

  final FrappeApiService apiService;
  final String doctype;

  @override
  State<DynamicDocTypeScreen> createState() => _DynamicDocTypeScreenState();
}

class _DynamicDocTypeScreenState extends State<DynamicDocTypeScreen> {
  late Future<Map<String, dynamic>> _metaFuture;

  @override
  void initState() {
    super.initState();
    _metaFuture = widget.apiService.getDocTypeMetadata(widget.doctype);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.doctype)),
      body: FutureBuilder<Map<String, dynamic>>(
        future: _metaFuture,
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final docs = snapshot.data?['docs'] as List<dynamic>? ?? [];
          final doc = docs.isNotEmpty ? docs.first as Map<String, dynamic> : {};
          final fields = doc['fields'] as List<dynamic>? ?? [];

          return ListView.builder(
            itemCount: fields.length,
            itemBuilder: (_, index) {
              final field = fields[index] as Map<String, dynamic>;
              return ListTile(
                title: Text(field['label'] as String? ?? 'Unnamed'),
                subtitle: Text(field['fieldtype'] as String? ?? 'Data'),
              );
            },
          );
        },
      ),
    );
  }
}
