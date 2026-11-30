import 'package:flutter/material.dart';
import 'package:myportofolio_mobile/models/certification.dart';

class CertificationDetailScreen extends StatelessWidget {
  const CertificationDetailScreen({required this.certification, super.key});

  final Certification certification;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(certification.title)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (certification.thumbnail.isNotEmpty) ...[
              Image.network(certification.thumbnail),
              const SizedBox(height: 16),
            ],
            Text(
              certification.title,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text('Penerbit: ${certification.issuer}'),
            const SizedBox(height: 8),
            Text('Tanggal Terbit: ${certification.issuedAt}'),
            const SizedBox(height: 8),
            Text(
              'Link: ${certification.credentialUrl.isEmpty ? '-' : certification.credentialUrl}',
            ),
          ],
        ),
      ),
    );
  }
}
