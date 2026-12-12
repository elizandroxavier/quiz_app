import 'package:material_ui/material_ui.dart';

class EntradaAnimada extends StatefulWidget {
  final Widget child;
  final int atraso;

  const EntradaAnimada({
    super.key,
    required this.child,
    this.atraso = 0,
  });

  @override
  State<EntradaAnimada> createState() => _EntradaAnimadaState();
}

class _EntradaAnimadaState extends State<EntradaAnimada> {
  bool _visivel = false;

  @override
  void initState() {
    super.initState();
    Future.delayed(Duration(milliseconds: widget.atraso), () {
      if (mounted) setState(() => _visivel = true);
    });
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedOpacity(
      opacity: _visivel ? 1 : 0,
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeOut,
      child: AnimatedSlide(
        offset: _visivel ? Offset.zero : const Offset(0, 0.2),
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeOut,
        child: widget.child,
      ),
    );
  }
}