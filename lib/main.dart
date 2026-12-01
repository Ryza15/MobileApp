import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'core/theme/app_theme.dart';
import 'providers/destination_provider.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const JelajahNusantaraApp());
}

/// Root widget aplikasi Jelajah Nusantara.
class JelajahNusantaraApp extends StatelessWidget {
  const JelajahNusantaraApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => DestinationProvider(),
      child: MaterialApp(
        title: 'Jelajah Nusantara',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,
        home: const HomeScreen(),
      ),
    );
  }
}
