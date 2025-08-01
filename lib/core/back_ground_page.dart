import 'package:flutter/material.dart';

class BackgroundPage extends StatelessWidget {
  final Widget child;
  final Widget? buttom;
  const BackgroundPage({super.key, required this.child, this.buttom});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage('assets/img/bg.png'),
          fit: BoxFit.cover,
        ),
      ),
      child: Stack(
        children: [
          Scaffold(backgroundColor: Colors.transparent, body: child),
          if (buttom != null)
            Align(alignment: Alignment.bottomCenter, child: buttom),
        ],
      ),
    );
  }
}
