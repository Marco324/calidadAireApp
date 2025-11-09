import 'package:flutter/material.dart';

class ContainerWithShadowCard extends StatelessWidget {
  const ContainerWithShadowCard({
    super.key,
    required this.color,
    required this.functionTap,
    required this.content,
  });

  final Color color;
  final Null Function() functionTap;
  final Widget content;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: 24),
        Container(
          decoration: BoxDecoration(
            color: const Color.fromARGB(255, 0, 0, 0),
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: color.withValues(alpha: 0.5),
                blurRadius: 22,
                offset: Offset(0, 0),
              ),
            ],
          ),
          child: InkWell(
            borderRadius: BorderRadius.circular(16),
            onTap: functionTap,
            child: SizedBox(
              width: double.infinity,
              height: 180,
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 24,
                ),
                child: content,
              ),
            ),
          ),
        ),
        const SizedBox(height: 10),
      ],
    );
  }
}