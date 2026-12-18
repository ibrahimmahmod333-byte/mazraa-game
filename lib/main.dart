
import 'package:flutter/material.dart';

void main() => runApp(const MazraaApp());

class MazraaApp extends StatelessWidget {
  const MazraaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'مزرعة',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF347A45),
        ),
        useMaterial3: true,
        fontFamily: 'Roboto',
      ),
      home: const WelcomeScreen(),
    );
  }
}

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        body: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Color(0xFF1F633A),
                Color(0xFFB7D98B),
              ],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
          child: SafeArea(
            child: Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(24),
                child: Column(
                  children: [
                    const Text(
                      '🌾',
                      style: TextStyle(fontSize: 76),
                    ),
                    const Text(
                      'مزرعة',
                      style: TextStyle(
                        fontSize: 42,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    const Text(
                      'ازرع، احصد، وابنِ مزرعتك',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(height: 32),
                    Card(
                      elevation: 8,
                      child: Padding(
                        padding: const EdgeInsets.all(20),
                        child: Column(
                          crossAxisAlignment:
                              CrossAxisAlignment.stretch,
                          children: [
                            const Text(
                              'أهلاً بك في مزرعة',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 18),
                            FilledButton.icon(
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) =>
                                        const FarmScreen(),
                                  ),
                                );
                              },
                              icon: const Icon(
                                Icons.g_mobiledata,
                                size: 28,
                              ),
                              label: const Text(
                                'المتابعة باستخدام Google',
                              ),
                            ),
                            const SizedBox(height: 10),
                            OutlinedButton.icon(
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) =>
                                        const EmailLoginScreen(),
                                  ),
                                );
                              },
                              icon: const Icon(
                                Icons.email_outlined,
                              ),
                              label: const Text(
                                'البريد الإلكتروني وكلمة المرور',
                              ),
                            ),
                            const SizedBox(height: 10),
                            TextButton(
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) =>
                                        const RegisterScreen(),
                                  ),
                                );
                              },
                              child: const Text(
                                'إنشاء حساب جديد',
                              ),
                            ),
                            const Text(
                              'نسخة أولية: تسجيل الدخول الحقيقي وحفظ الحسابات سيُفعّلان بعد ربط خدمة آمنة.',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 11,
                                color: Colors.black54,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class EmailLoginScreen extends StatelessWidget {
  const EmailLoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const AuthForm(
      title: 'تسجيل الدخول',
      isRegister: false,
    );
  }
}

class RegisterScreen extends StatelessWidget {
  const RegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const AuthForm(
      title: 'إنشاء حساب',
      isRegister: true,
    );
  }
}

class AuthForm extends StatefulWidget {
  final String title;
  final bool isRegister;

  const AuthForm({
    super.key,
    required this.title,
    required this.isRegister,
  });

  @override
  State<AuthForm> createState() => _AuthFormState();
}

class _AuthFormState extends State<AuthForm> {
  final name = TextEditingController();
  final player = TextEditingController();
  final email = TextEditingController();
  final password = TextEditingController();

  String country = 'مصر';
  DateTime? birthday;

  @override
  void dispose() {
    name.dispose();
    player.dispose();
    email.dispose();
    password.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: Text(widget.title),
        ),
        body: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            if (widget.isRegister) ...[
              TextField(
                controller: name,
                decoration: const InputDecoration(
                  labelText: 'الاسم الكامل',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: player,
                decoration: const InputDecoration(
                  labelText: 'اسم اللاعب',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<String>(
                value: country,
                decoration: const InputDecoration(
                  labelText: 'الدولة',
                  border: OutlineInputBorder(),
                ),
                items: const [
                  'مصر',
                  'السعودية',
                  'الإمارات',
                  'الكويت',
                  'الأردن',
                  'المغرب',
                  'الجزائر',
                  'تونس',
                ].map((v) {
                  return DropdownMenuItem(
                    value: v,
                    child: Text(v),
                  );
                }).toList(),
                onChanged: (v) {
                  setState(() {
                    country = v ?? 'مصر';
                  });
                },
              ),
              const SizedBox(height: 12),
              OutlinedButton.icon(
                onPressed: () async {
                  final picked = await showDatePicker(
                    context: context,
                    firstDate: DateTime(1900),
                    lastDate: DateTime.now(),
                    initialDate: DateTime(2000),
                  );

                  if (picked != null) {
                    setState(() {
                      birthday = picked;
                    });
                  }
                },
                icon: const Icon(Icons.cake_outlined),
                label: Text(
                  birthday == null
                      ? 'تاريخ الميلاد'
                      : '${birthday!.day}/${birthday!.month}/${birthday!.year}',
                ),
              ),
              const SizedBox(height: 12),
            ],
            TextField(
              controller: email,
              keyboardType: TextInputType.emailAddress,
              decoration: const InputDecoration(
                labelText: 'البريد الإلكتروني',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: password,
              obscureText: true,
              decoration: const InputDecoration(
                labelText: 'كلمة المرور',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            FilledButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const FarmScreen(),
                  ),
                );
              },
              child: Text(
                widget.isRegister
                    ? 'إنشاء الحساب'
                    : 'تسجيل الدخول',
              ),
            ),
            const SizedBox(height: 12),
            const Text(
              'دخول تجريبي فقط. الحسابات وكلمات المرور لا تُحفظ حالياً.',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 12,
                color: Colors.black54,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class FarmScreen extends StatefulWidget {
  const FarmScreen({super.key});

  @override
  State<FarmScreen> createState() => _FarmScreenState();
}

class _FarmScreenState extends State<FarmScreen> {
  int coins = 100;

  final List<String> plots = List.filled(6, '');

  final List<String> crops = [
    '🌾 قمح',
    '🍅 طماطم',
    '🌽 ذرة',
  ];

  void plant(int index, String crop) {
    if (plots[index].isNotEmpty || coins < 10) {
      return;
    }

    setState(() {
      plots[index] = crop;
      coins -= 10;
    });
  }

  void harvest(int index) {
    if (plots[index].isEmpty) {
      return;
    }

    setState(() {
      plots[index] = '';
      coins += 25;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('🌾 مزرعة'),
          actions: [
            Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                ),
                child: Text('🪙 $coins'),
              ),
            ),
          ],
        ),
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                'أرض مزرعتك',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),
              Expanded(
                child: GridView.builder(
                  itemCount: plots.length,
                  gridDelegate:
                      const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    crossAxisSpacing: 10,
                    mainAxisSpacing: 10,
                  ),
                  itemBuilder: (_, i) {
                    return InkWell(
                      onTap: () => harvest(i),
                      child: Container(
                        decoration: BoxDecoration(
                          color: const Color(0xFFD8B77A),
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(
                            color: Colors.brown,
                          ),
                        ),
                        child: Center(
                          child: Text(
                            plots[i].isEmpty
                                ? '🟫\nأرض فارغة'
                                : '${plots[i]}\nاضغط للحصاد',
                            textAlign: TextAlign.center,
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
              const Text(
                'اختر بذوراً للزراعة',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                children: List.generate(
                  crops.length,
                  (i) {
                    return FilledButton.tonal(
                      onPressed: () {
                        final index =
                            plots.indexWhere((p) => p.isEmpty);

                        if (index >= 0 && coins >= 10) {
                          plant(index, crops[i]);
                        }
                      },
                      child: Text(crops[i]),
                    );
                  },
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'نموذج لعب أولي: الحصاد فوري مؤقتاً، وسيُضاف وقت نمو وحفظ سحابي في المرحلة التالية.',
                style: TextStyle(
                  fontSize: 11,
                  color: Colors.black54,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
