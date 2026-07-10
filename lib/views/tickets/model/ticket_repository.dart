import 'package:customerportal/views/tickets/model/add_ticket_model.dart';
import 'package:customerportal/views/tickets/model/ticket_list_model.dart';
import 'package:dio/dio.dart';
import 'package:customerportal/core/network/dio_client.dart';
import 'package:flutter/material.dart';

class TicketRepository {
  final Dio _dio = DioClient.instance;

  /// 🎫 Create Ticket (JSON ONLY)
  Future<void> createTicket(TicketModel model) async {
    final payload = {
      'title': model.title.trim(),
      'description': model.description.trim(),
      'ticketType': model.ticketType,
      'subModule': model.subModule,
      'attachment': model.attachments, // 🔥 filename only
    };

    debugPrint('📤 CREATE TICKET PAYLOAD');
    debugPrint(payload.toString());

    await _dio.post('/portal/submitTicket', data: payload);
  }

  /// 📥 Get tickets by client
  Future<List<TicketItem>> fetchTickets(String clientId) async {
    try {
      final response = await _dio.get('/portal/ticket/$clientId');

      debugPrint('✅ TICKET LIST RESPONSE');
      debugPrint(response.data.toString());

      final parsed = TicketListResponse.fromJson(response.data);
      return parsed.data;
    } on DioException catch (e) {
      debugPrint('❌ FETCH TICKETS ERROR');

      if (e.response != null) {
        debugPrint('STATUS: ${e.response?.statusCode}');
        debugPrint('DATA: ${e.response?.data}');
      } else {
        debugPrint('MESSAGE: ${e.message}');
      }

      rethrow;
    }
  }
}
