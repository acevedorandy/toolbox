import 'package:flutter/material.dart';
import '../../data/services/gender_service.dart';
import '../widgets/custom_textfield.dart';

class GenderScreen extends StatefulWidget {
  GenderScreen({super.key});

  @override
  State<GenderScreen> createState() => _GenderScreenState();
}

class _GenderScreenState extends State<GenderScreen> with SingleTickerProviderStateMixin {
  final TextEditingController _controller = TextEditingController();
  String? gender;
  bool isLoading = false;
  AnimationController? _animationController;

  @override
  void initState() {
    super.initState();
    _animationController =
        AnimationController(vsync: this, duration: const Duration(milliseconds: 500));
  }

  @override
  void dispose() {
    _animationController?.dispose();
    _controller.dispose();
    super.dispose();
  }

  Future<void> predictGender() async {
    setState(() => isLoading = true);

    final result = await GenderService.getGender(_controller.text);

    setState(() {
      gender = result;
      isLoading = false;
      _animationController?.forward(from: 0);
    });
  }

  LinearGradient getBackgroundGradient() {
    if (gender == "male") {
      return LinearGradient(colors: [Colors.blue.shade200, Colors.blue.shade400]);
    } else if (gender == "female") {
      return LinearGradient(colors: [Colors.pink.shade200, Colors.pink.shade400]);
    } else {
      return const LinearGradient(colors: [Colors.grey, Colors.white70]);
    }
  }

  IconData getGenderIcon() {
    if (gender == "male") return Icons.male;
    if (gender == "female") return Icons.female;
    return Icons.help_outline;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Predictor de Género"),
        backgroundColor: Colors.indigo,
        centerTitle: true,
      ),
      body: AnimatedContainer(
        duration: const Duration(milliseconds: 500),
        decoration: BoxDecoration(gradient: getBackgroundGradient()),
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            CustomTextField(
              controller: _controller,
              hint: "Ingresa un nombre",
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: predictGender,
              style: ElevatedButton.styleFrom(
                padding:
                    const EdgeInsets.symmetric(horizontal: 40, vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
                elevation: 5,
                backgroundColor: Colors.indigo,
              ),
              child: const Text(
                "Predecir Género",
                style: TextStyle(fontSize: 16),
              ),
            ),
            const SizedBox(height: 30),
            if (isLoading)
              const CircularProgressIndicator()
            else if (gender != null)
              FadeTransition(
                opacity: _animationController!,
                child: Card(
                  elevation: 8,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20)),
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      children: [
                        Icon(getGenderIcon(), size: 80, color: Colors.white),
                        const SizedBox(height: 20),
                        Text(
                          "Género: ${gender == "male" ? "Masculino" : "Femenino"}",
                          style: const TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color: Colors.white),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}