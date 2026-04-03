import 'package:flutter/material.dart';

class RouteConnector extends StatelessWidget {
  const RouteConnector({super.key});

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.only(left: 6, top: 4, bottom: 4),
      child: SizedBox(
        height: 26,
        child: VerticalDivider(
          thickness: 2,
          width: 2,
          color: Color(0x66FFFFFF),
        ),
      ),
    );
  }
}
