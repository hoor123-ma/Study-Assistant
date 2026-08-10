// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:internet_connection_checker_plus/internet_connection_checker_plus.dart';

class InternetConnectionService {
  final InternetConnection internetConnection;
  InternetConnectionService({required this.internetConnection});

  Future<bool> isConnected() async {
    return await internetConnection.hasInternetAccess;
  }
}
