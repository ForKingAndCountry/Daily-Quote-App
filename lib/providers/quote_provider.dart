import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';
import '../models/quote.dart';
import '../data/quotes_data.dart';

class QuoteProvider with ChangeNotifier {
  Quote _currentQuote = QuotesData.getRandomQuote();

  Quote get currentQuote => _currentQuote;

  void getNewQuote() {
    _currentQuote = QuotesData.getRandomQuote();
    notifyListeners();
  }

  Future<void> shareQuoteNative() async {
    final content = '"${_currentQuote.text}" — ${_currentQuote.author}';
    await Share.share(content, subject: 'Inspiring Quote');
  }

  Future<void> shareQuoteByEmail({String? toEmail}) async {
    final subject = Uri.encodeComponent('Inspiring Quote');
    final body = Uri.encodeComponent(
        '"${_currentQuote.text}" — ${_currentQuote.author}');
    final mailto = toEmail == null || toEmail.isEmpty
        ? 'mailto:?subject=$subject&body=$body'
        : 'mailto:$toEmail?subject=$subject&body=$body';
    final uri = Uri.parse(mailto);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    }
  }
}
