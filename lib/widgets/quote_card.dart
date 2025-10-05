import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/quote_provider.dart';

class QuoteCard extends StatelessWidget {
  const QuoteCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<QuoteProvider>(
      builder: (context, quoteProvider, child) {
        return Container(
          width: double.infinity,
          padding: const EdgeInsets.all(24.0),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16.0),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Opening quotation marks
              const Text(
                '"',
                style: TextStyle(
                  fontSize: 48,
                  color: Color(0xFF4A148C),
                  height: 0.5,
                ),
              ),
              const SizedBox(height: 8),
              
              // Quote text
              Text(
                quoteProvider.currentQuote.text,
                style: const TextStyle(
                  fontSize: 18,
                  color: Color(0xFF2E2E2E),
                  height: 1.4,
                  fontWeight: FontWeight.w400,
                ),
              ),
              const SizedBox(height: 16),
              
              // Author attribution
              Align(
                alignment: Alignment.centerRight,
                child: Text(
                  '— ${quoteProvider.currentQuote.author}',
                  style: const TextStyle(
                    fontSize: 16,
                    color: Color(0xFF2E2E2E),
                    fontStyle: FontStyle.italic,
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
