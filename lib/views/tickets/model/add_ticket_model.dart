class TicketModel {
  final String title;
  final String description;
  final String? ticketType; // Hardware | Software
  final String? subModule; // depends on type
  final List<String>? attachments; // ✅ Added this

  TicketModel({
    required this.title,
    required this.description,
    this.ticketType,
    this.subModule, // Optional
    required this.attachments,
  });

  // Note: Standard toJson is for JSON strings.
  // For files, we use FormData in the Repository, but let's keep this for reference.
  Map<String, dynamic> toJson() {
    return {
      "title": title.trim(),
      "description": description.trim(),
      "ticketType": ticketType,
      "subModule": subModule,
      "attachment": attachments ?? [],
    };
  }
}
