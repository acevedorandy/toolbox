import 'package:flutter/material.dart';
import '../../data/services/age_service.dart';
import '../widgets/custom_textfield.dart';

class AgeScreen extends StatefulWidget {
  AgeScreen({super.key});

  @override
  State<AgeScreen> createState() => _AgeScreenState();
}

class _AgeScreenState extends State<AgeScreen> with SingleTickerProviderStateMixin {
  final TextEditingController _controller = TextEditingController();
  int? age;
  String category = "";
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

  String getImageForCategory() {
    switch (category) {
      case "Joven":
        return "assets/images/teen.png";
      case "Adulto":
        return "assets/images/adult.png";
      case "Anciano":
        return "assets/images/senior.png";
      default:
        return "";
    }
  }

  List<Color> getGradientForCategory() {
    switch (category) {
      case "Joven":
        return [Colors.orange.shade200, Colors.orange.shade400];
      case "Adulto":
        return [Colors.blue.shade200, Colors.blue.shade400];
      case "Anciano":
        return [Colors.grey.shade300, Colors.grey.shade500];
      default:
        return [Colors.white, Colors.white70];
    }
  }

  Future<void> predictAge() async {
    setState(() => isLoading = true);

    final result = await AgeService.getAge(_controller.text);

    setState(() {
      age = result;
      if (age != null) {
        if (age! < 18) category = "Joven";
        else if (age! < 60) category = "Adulto";
        else category = "Anciano";
      }
      isLoading = false;
      _animationController?.forward(from: 0);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Predictor de Edad"),
        backgroundColor: Colors.indigo,
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            CustomTextField(
              controller: _controller,
              hint: "Ingresa un nombre",
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: predictAge,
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
                "Predecir Edad",
                style: TextStyle(fontSize: 16),
              ),
            ),
            const SizedBox(height: 30),
            if (isLoading)
              const CircularProgressIndicator()
            else if (age != null)
              AnimatedContainer(
                duration: const Duration(milliseconds: 500),
                curve: Curves.easeInOut,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: getGradientForCategory(),
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: const [
                    BoxShadow(
                        color: Colors.black26, blurRadius: 6, offset: Offset(2, 4))
                  ],
                ),
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    FadeTransition(
                      opacity: _animationController!,
                      child: Image.asset(
                        getImageForCategory(),
                        width: 140,
                        height: 140,
                      ),
                    ),
                    const SizedBox(height: 20),
                    Text(
                      "Edad: $age años",
                      style: const TextStyle(
                          fontSize: 24, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      category,
                      style: const TextStyle(
                          fontSize: 20, fontWeight: FontWeight.w600),
                    ),
                  ],
                ),
              )
          ],
        ),
      ),
    );
  }
}