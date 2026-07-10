import 'package:customerportal/views/tickets/model/ticket_list_model.dart';
import 'package:flutter/material.dart';
import '../model/add_ticket_model.dart';
import '../model/ticket_repository.dart';

class TicketProvider extends ChangeNotifier {
  final _ticketRepo = TicketRepository();

  bool isLoading = false;
  String? errorMessage;
  List<TicketItem> tickets = [];
  List<TicketItem> get recentTickets => tickets.take(5).toList();

  List<TicketItem> get historyTickets => tickets;

  Future<void> loadTickets({required String clientId}) async {
    try {
      isLoading = true;
      errorMessage = null;
      notifyListeners();

      tickets = await _ticketRepo.fetchTickets(clientId);

      // 🔥 latest first (VERY IMPORTANT)
      tickets.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    } catch (e) {
      errorMessage = 'Failed to load tickets';
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> createTicket(TicketModel model) async {
    try {
      isLoading = true;
      notifyListeners();

      // 🔹 Step 2: create ticket
      final finalModel = TicketModel(
        title: model.title,
        description: model.description,
        ticketType: model.ticketType,
        subModule: model.subModule,
        attachments: model.attachments, // 🔥 filename only
      );

      await _ticketRepo.createTicket(finalModel);

      return true;
    } catch (e) {
      debugPrint('❌ CREATE TICKET ERROR: $e');
      return false;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}
