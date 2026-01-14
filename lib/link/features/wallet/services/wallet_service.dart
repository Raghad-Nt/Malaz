import 'dart:convert';
import '../../../core/network/api_Client.dart';

class WalletService 
{

  //get wallet
  static Future<Map<String,dynamic>> getWallet
  ({
    required String token,
  }) async 
  {
    final response = await ApiClient.get
    (
      '/wallet',
      token: token,
    );

    if (response.statusCode == 200) 
    {
      return jsonDecode(response.body) as Map<String,dynamic>;
    } 
    else 
    {
      throw Exception('Failed to get wallet: ${response.body}');
    }
  }

  //charge wallet
  static Future<Map<String,dynamic>> chargeWallet
  ({
    required String token,
    required double amount,
  }) async 
  {
    final response = await ApiClient.post
    (
      '/wallet/charge',
      {
        'amount': amount,
      },
      token: token,
    );

    if (response.statusCode == 200) 
    {
      return jsonDecode(response.body) as Map<String,dynamic>;
    } 
    else 
    {
      throw Exception('Failed to charge wallet: ${response.body}');
    }
  }
}