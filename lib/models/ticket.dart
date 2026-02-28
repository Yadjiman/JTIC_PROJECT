class Ticket {
  const Ticket({
    required this.ticketId,
    required this.siteId,
    required this.userId,
    required this.visitDate,
    required this.qrHash,
    required this.status,
  });

  final String ticketId;
  final String siteId;
  final String userId;
  final DateTime visitDate;
  final String qrHash;
  final String status;

  Map<String, dynamic> toMap() => {
        'ticketId': ticketId,
        'siteId': siteId,
        'userId': userId,
        'visitDate': visitDate.toIso8601String(),
        'qrHash': qrHash,
        'status': status,
      };
}
