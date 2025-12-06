import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

// --- ГОЛОВНИЙ КЛАС ДОДАТКУ ---
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false, // Прибирає стрічку "Debug"
      title: 'Lab 06 Interface',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const LoginScreen(), // Стартуємо з екрану авторизації
    );
  }
}

// --- 1. ЕКРАН АВТОРИЗАЦІЇ (LoginScreen) ---
class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Авторизація"),
        centerTitle: true,
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Логотип (можна замінити на Image.asset('assets/logo.png'))
              const FlutterLogo(size: 100),
              const SizedBox(height: 40),

              // Поле логіна
              const TextField(
                decoration: InputDecoration(
                  labelText: "Логін",
                  prefixIcon: Icon(Icons.person),
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 20),

              // Поле пароля
              const TextField(
                obscureText: true, // Ховає текст
                decoration: InputDecoration(
                  labelText: "Пароль",
                  prefixIcon: Icon(Icons.lock),
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 30),

              // Кнопка входу (ElevatedButton)
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: () {
                    showDialog(
                      context: context,
                      builder: (BuildContext ctx) {
                        return const AlertDialog(
                          title: Text('Повідомлення'),
                          content: Text("Тут буде логіка входу"),
                        );
                      },
                    );
                  },
                  child: const Text("Увійти", style: TextStyle(fontSize: 18)),
                ),
              ),
              const SizedBox(height: 15),

              // Кнопка переходу до реєстрації (OutlinedButton)
              SizedBox(
                width: double.infinity,
                height: 50,
                child: OutlinedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const SignupScreen(),
                      ),
                    );
                  },
                  child: const Text("Реєстрація"),
                ),
              ),

              // Кнопка відновлення паролю (TextButton)
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const ResetPasswordScreen(),
                      ),
                    );
                  },
                  child: const Text("Забули пароль?"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// --- 2. ЕКРАН РЕЄСТРАЦІЇ (SignupScreen) ---
class SignupScreen extends StatelessWidget {
  const SignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Реєстрація"),
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.app_registration, size: 80, color: Colors.blue),
              const SizedBox(height: 20),
              const Text(
                "Створити новий акаунт",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 30),

              // Поле Імені
              const TextField(
                decoration: InputDecoration(
                  labelText: "Ім'я користувача",
                  prefixIcon: Icon(Icons.face),
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 15),

              // Поле Логіна
              const TextField(
                decoration: InputDecoration(
                  labelText: "Логін",
                  prefixIcon: Icon(Icons.person_outline),
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 15),

              // Поле Пароля
              const TextField(
                obscureText: true,
                decoration: InputDecoration(
                  labelText: "Пароль",
                  prefixIcon: Icon(Icons.lock_outline),
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 30),

              // Кнопка Реєстрації
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: () {
                    showDialog(
                      context: context,
                      builder: (BuildContext ctx) {
                        return const AlertDialog(
                          title: Text('Повідомлення'),
                          content: Text("Логіка реєстрації..."),
                        );
                      },
                    );
                  },
                  child: const Text("Зареєструватися"),
                ),
              ),
              const SizedBox(height: 15),

              // Кнопка Назад
              SizedBox(
                width: double.infinity,
                height: 50,
                child: OutlinedButton(
                  onPressed: () {
                    Navigator.pop(context); // Повернення назад
                  },
                  child: const Text("Назад до входу"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// --- 3. ЕКРАН ВІДНОВЛЕННЯ ПАРОЛЮ (ResetPasswordScreen) ---
class ResetPasswordScreen extends StatelessWidget {
  const ResetPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Відновлення доступу"),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.lock_reset, size: 80, color: Colors.orange),
              const SizedBox(height: 20),
              const Text(
                "Забули пароль?",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              const Text(
                "Введіть ваш логін або email, і ми надішлемо інструкції.",
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.grey, fontSize: 16),
              ),
              const SizedBox(height: 30),

              // Поле Email/Login
              const TextField(
                decoration: InputDecoration(
                  labelText: "Логін або Email",
                  prefixIcon: Icon(Icons.email_outlined),
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 30),

              // Кнопка Скинути пароль
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.orange,
                    foregroundColor: Colors.white,
                  ),
                  onPressed: () {
                    showDialog(
                      context: context,
                      builder: (BuildContext ctx) {
                        return const AlertDialog(
                          title: Text('Успіх'),
                          content: Text("Інструкції надіслано!"),
                        );
                      },
                    );
                  },
                  child: const Text("Скинути пароль"),
                ),
              ),
              const SizedBox(height: 15),

              // Кнопка Назад
              SizedBox(
                width: double.infinity,
                height: 50,
                child: OutlinedButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: const Text("Скасувати"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}