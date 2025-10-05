import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/power_controller.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1A1A1A), // Dark background
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            children: [
              const SizedBox(height: 60),
              // Main title
              const Text(
                'Smart Power Control',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              // Subtitle
              const Text(
                'Control your connected devices',
                style: TextStyle(
                  color: Color(0xFF4CAF50), // Green color
                  fontSize: 16,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 80),
              // Power button
              Consumer<PowerController>(
                builder: (context, powerController, child) {
                  return GestureDetector(
                    onTap: () => powerController.togglePower(),
                    child: Container(
                      width: 200,
                      height: 200,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: const Color(0xFF2A2A2A), // Dark gray circle
                        border: Border.all(
                          color: Colors.white.withOpacity(0.1),
                          width: 2,
                        ),
                      ),
                      child: Icon(
                        Icons.power_settings_new,
                        size: 80,
                        color: powerController.isPowerOn 
                            ? const Color(0xFF4CAF50) // Green when on
                            : Colors.white.withOpacity(0.7), // White when off
                      ),
                    ),
                  );
                },
              ),
              const SizedBox(height: 40),
              // Status indicator
              Consumer<PowerController>(
                builder: (context, powerController, child) {
                  return Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        width: 12,
                        height: 12,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: powerController.isPowerOn 
                              ? const Color(0xFF4CAF50) // Green when on
                              : const Color(0xFFF44336), // Red when off
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        powerController.statusText,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  );
                },
              ),
              const SizedBox(height: 20),
              // Status description
              Consumer<PowerController>(
                builder: (context, powerController, child) {
                  return Text(
                    powerController.statusDescription,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                    ),
                    textAlign: TextAlign.center,
                  );
                },
              ),
              const Spacer(),
              // Footer
              const Text(
                'Smart Power Control App',
                style: TextStyle(
                  color: Colors.white70,
                  fontSize: 14,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
