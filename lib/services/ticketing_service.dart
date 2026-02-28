import '../models/ticket.dart';
import 'blockchain_service.dart';

class TicketingService {
  TicketingService(this._blockchainService);

  final BlockchainService _blockchainService;

  Ticket createTicket({
    required String ticketId,
    required String userId,
    required String siteId,
    required DateTime visitDate,
  }) {
    final hash = _blockchainService.generateHash({
      'ticketId': ticketId,
      'userId': userId,
      'siteId': siteId,
      'visitDate': visitDate.toIso8601String(),
    });

    return Ticket(
      ticketId: ticketId,
      siteId: siteId,
      userId: userId,
      visitDate: visitDate,
      qrHash: hash,
      status: 'issued',
    );
  }
}
