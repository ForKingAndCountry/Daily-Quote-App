import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/quote_provider.dart';

class ActionButtons extends StatelessWidget {
  const ActionButtons({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<QuoteProvider>(
      builder: (context, quoteProvider, child) {
        return Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // New Quote Button
            ElevatedButton(
              onPressed: () {
                quoteProvider.getNewQuote();
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF7B1FA2), // Medium purple
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  horizontal: 24.0,
                  vertical: 12.0,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8.0),
                ),
                elevation: 2,
              ),
              child: const Text(
                'New Quote',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),

            const SizedBox(width: 16),

            // Share Button
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: const Color(0xFF7B1FA2), // Medium purple
                borderRadius: BorderRadius.circular(8.0),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 4,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Material(
                color: Colors.transparent,
                child: InkWell(
                  borderRadius: BorderRadius.circular(8.0),
                  onTap: () async {
                    // Show a simple dialog to choose share method
                    final method = await showModalBottomSheet<String>(
                      context: context,
                      backgroundColor: Colors.white,
                      shape: const RoundedRectangleBorder(
                        borderRadius:
                            BorderRadius.vertical(top: Radius.circular(16)),
                      ),
                      builder: (context) {
                        return SafeArea(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              ListTile(
                                leading: const Icon(Icons.email_outlined),
                                title: const Text('Share via Email'),
                                onTap: () => Navigator.pop(context, 'email'),
                              ),
                              ListTile(
                                leading: const Icon(Icons.share_outlined),
                                title: const Text('Share with other apps'),
                                onTap: () => Navigator.pop(context, 'native'),
                              ),
                            ],
                          ),
                        );
                      },
                    );

                    if (method == 'email') {
                      await quoteProvider.shareQuoteByEmail();
                    } else if (method == 'native') {
                      await quoteProvider.shareQuoteNative();
                    }
                  },
                  child: const Icon(
                    Icons.share,
                    color: Colors.white,
                    size: 20,
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
