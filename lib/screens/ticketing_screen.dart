import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';

import '../models/ticket.dart';
import '../services/blockchain_service.dart';
import '../services/ticketing_service.dart';

class TicketingScreen extends StatefulWidget {
  const TicketingScreen({super.key});

  @override
  State<TicketingScreen> createState() => _TicketingScreenState();
}

class _TicketingScreenState extends State<TicketingScreen> {
  late final TicketingService _ticketingService;
  Ticket? _ticket;

  @override
  void initState() {
    super.initState();
    _ticketingService = TicketingService(BlockchainService());
  }

  void _generateTicket() {
    setState(() {
      _ticket = _ticketingService.createTicket(
        ticketId: DateTime.now().millisecondsSinceEpoch.toString(),
        userId: 'visitor_demo_01',
        siteId: 'grand_bassam',
        visitDate: DateTime.now().add(const Duration(days: 2)),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Billetterie sécurisée')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ElevatedButton.icon(
              onPressed: _generateTicket,
              icon: const Icon(Icons.qr_code_2),
              label: const Text('Générer un billet QR sécurisé'),
            ),
            const SizedBox(height: 16),
            if (_ticket != null) ...[
              Text('Ticket ID: ${_ticket!.ticketId}'),
              Text('Site: ${_ticket!.siteId}'),
              Text('Hash: ${_ticket!.qrHash}'),
              const SizedBox(height: 10),
              Center(
                child: QrImageView(
                  data: _ticket!.qrHash,
                  version: QrVersions.auto,
                  size: 180,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
