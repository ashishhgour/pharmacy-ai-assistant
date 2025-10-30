import 'package:flutter/material.dart';
import 'dart:async';

/// Animated assistant character widget
class AssistantCharacter extends StatefulWidget {
  final String message;
  final String assistantGender;
  final double size;

  const AssistantCharacter({
    super.key,
    required this.message,
    required this.assistantGender,
    this.size = 100,
  });

  @override
  State<AssistantCharacter> createState() => _AssistantCharacterState();
}

class _AssistantCharacterState extends State<AssistantCharacter> {
  String displayedText = '';
  int charIndex = 0;
  Timer? _timer;
  bool isTyping = true;

  @override
  void initState() {
    super.initState();
    _startTyping();
  }

  void _startTyping() {
    _timer = Timer.periodic(const Duration(milliseconds: 30), (timer) {
      if (charIndex < widget.message.length) {
        setState(() {
          displayedText += widget.message[charIndex];
          charIndex++;
        });
      } else {
        setState(() {
          isTyping = false;
        });
        timer.cancel();
      }
    });
  }

  @override
  void didUpdateWidget(AssistantCharacter oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.message != widget.message) {
      _timer?.cancel();
      displayedText = '';
      charIndex = 0;
      isTyping = true;
      _startTyping();
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final String emoji = widget.assistantGender == 'female' ? '👩‍⚕️' : '👨‍⚕️';

    return Column(
      children: [
        Container(
          margin: const EdgeInsets.only(bottom: 12),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: BoxDecoration(
            color: Theme.of(context).cardColor,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 4),
            ],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Flexible(
                child: Text(
                  displayedText,
                  style: Theme.of(
                    context,
                  ).textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w500),
                  textAlign: TextAlign.center,
                ),
              ),
              if (isTyping) const AnimatedDots(),
            ],
          ),
        ),
        Container(
          height: widget.size,
          width: widget.size,
          decoration: BoxDecoration(
            color: Theme.of(context).primaryColor.withOpacity(0.1),
            shape: BoxShape.circle,
          ),
          child: Center(
            child: Text(emoji, style: TextStyle(fontSize: widget.size * 0.6)),
          ),
        ),
      ],
    );
  }
}

class AnimatedDots extends StatefulWidget {
  const AnimatedDots({super.key});

  @override
  State<AnimatedDots> createState() => _AnimatedDotsState();
}

class _AnimatedDotsState extends State<AnimatedDots> {
  late Timer _dotTimer;
  int dotCount = 0;

  @override
  void initState() {
    super.initState();
    _dotTimer = Timer.periodic(const Duration(milliseconds: 400), (timer) {
      if (mounted) {
        setState(() {
          dotCount = (dotCount + 1) % 4;
        });
      }
    });
  }

  @override
  void dispose() {
    _dotTimer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Text(
      '.' * dotCount,
      style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
    );
  }
}
