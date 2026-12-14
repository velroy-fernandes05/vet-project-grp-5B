import 'package:material_ui/material_ui.dart';
import 'screens/auth/sign_in_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const PetCareApp());
}

class PetCareApp extends StatelessWidget {
  const PetCareApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'PawCare',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFFAF8F2),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF24543F),
        ),
      ),
      home: const SignInScreen(),
    );
  }
}
