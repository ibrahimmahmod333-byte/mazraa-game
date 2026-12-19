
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
          width: double.infinity,
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF1F633A), Color(0xFFB7D98B)],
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
                    const Text('🌾', style: TextStyle(fontSize: 76)),
                    const Text(
                      'مزرعة',
                      style: TextStyle(
                        fontSize: 42,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    const Text(
                      'ازرع واحصد وابنِ مزرعتك',
                      style: TextStyle(color: Colors.white, fontSize: 16),
                    ),
                    const SizedBox(height: 30),
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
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
                                    builder: (_) => const FarmScreen(),
                                  ),
                                );
                              },
                              icon: const Icon(Icons.login),
                              label: const Text('المتابعة باستخدام Google'),
                            ),
                            const SizedBox(height: 10),
                            OutlinedButton.icon(
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => const EmailLoginScreen(),
                                  ),
                                );
                              },
                              icon: const Icon(Icons.email),
                              label: const Text('البريد الإلكتروني وكلمة المرور'),
                            ),
                            TextButton(
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => const RegisterScreen(),
                                  ),
                                );
                              },
                              child: const Text('إنشاء حساب جديد'),
                            ),
                            const Text(
                              'تسجيل تجريبي حالياً، وسيتم ربط الحسابات لاحقاً.',
                              textAlign: TextAlign.center,
                              style: TextStyle(fontSize: 11),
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
    return const AuthForm(title: 'تسجيل الدخول', isRegister: false);
  }
}

class RegisterScreen extends StatelessWidget {
  const RegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const AuthForm(title: 'إنشاء حساب', isRegister: true);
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
        appBar: AppBar(title: Text(widget.title)),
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
                  'مصر', 'السعودية', 'الإمارات', 'الكويت',
                  'الأردن', 'المغرب', 'الجزائر', 'تونس',
                ].map((v) => DropdownMenuItem(
                  value: v,
                  child: Text(v),
                )).toList(),
                onChanged: (v) {
                  setState(() => country = v ?? 'مصر');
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
                    setState(() => birthday = picked);
                  }
                },
                icon: const Icon(Icons.cake),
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
                  MaterialPageRoute(builder: (_) => const FarmScreen()),
                );
              },
              child: Text(widget.isRegister ? 'إنشاء الحساب' : 'تسجيل الدخول'),
            ),
            const SizedBox(height: 12),
            const Text(
              'دخول تجريبي فقط. الحسابات لا تُحفظ حالياً.',
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

class Crop {
  final String name;
  final String emoji;
  final int buyPrice;
  final int sellPrice;

  const Crop(this.name, this.emoji, this.buyPrice)
      : sellPrice = buyPrice + 5;
}

const List<Crop> allCrops = [
  Crop('قمح', '🌾', 10),
  Crop('طماطم', '🍅', 15),
  Crop('ذرة', '🌽', 12),
  Crop('جزر', '🥕', 8),
  Crop('بطاطس', '🥔', 10),
  Crop('فراولة', '🍓', 20),
];

class FarmScreen extends StatefulWidget {
  const FarmScreen({super.key});

  @override
  State<FarmScreen> createState() => _FarmScreenState();
}

class _FarmScreenState extends State<FarmScreen> {
  int coins = 100;

  final List<Crop?> plots = List.filled(9, null);
  final Map<String, int> seeds = {};
  final Map<String, int> inventory = {};

  Crop? selectedCrop;

  @override
  void initState() {
    super.initState();
    for (final crop in allCrops) {
      seeds[crop.name] = 0;
      inventory[crop.name] = 0;
    }
  }

  void message(String text) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(text)),
    );
  }

  void buySeed(Crop crop) {
    if (coins < crop.buyPrice) {
      message('عملاتك غير كافية لشراء البذور');
      return;
    }

    setState(() {
      coins -= crop.buyPrice;
      seeds[crop.name] = seeds[crop.name]! + 1;
    });
  }

  void sellCrop(Crop crop) {
    if (inventory[crop.name]! <= 0) {
      message('لا يوجد ${crop.name} في المخزون');
      return;
    }

    setState(() {
      inventory[crop.name] = inventory[crop.name]! - 1;
      coins += crop.sellPrice;
    });

    message('تم بيع ${crop.name} وربحت ${crop.sellPrice} عملة');
  }

  void plant(int index) {
    if (plots[index] != null) {
      harvest(index);
      return;
    }

    if (selectedCrop == null) {
      message('اختر محصولاً أولاً');
      return;
    }

    if (seeds[selectedCrop!.name]! <= 0) {
      message('اشترِ بذور ${selectedCrop!.name} من المتجر أولاً');
      return;
    }

    setState(() {
      seeds[selectedCrop!.name] = seeds[selectedCrop!.name]! - 1;
      plots[index] = selectedCrop;
    });

    message('تمت زراعة ${selectedCrop!.name} 🌱');
  }

  void harvest(int index) {
    final crop = plots[index];
    if (crop == null) return;

    setState(() {
      plots[index] = null;
      inventory[crop.name] = inventory[crop.name]! + 1;
    });

    message('تم حصاد ${crop.name} وإضافته للمخزون!');
  }

  void openStore() {
    showDialog(
      context: context,
      builder: (dialogContext) {
        return Directionality(
          textDirection: TextDirection.rtl,
          child: AlertDialog(
            title: const Text('🏪 متجر المزرعة'),
            content: SizedBox(
              width: double.maxFinite,
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text('رصيدك: 🪙 $coins'),
                    const Divider(),
                    const Text(
                      '🌱 شراء البذور',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    ...allCrops.map((crop) {
                      return Card(
                        child: ListTile(
                          leading: Text(
                            crop.emoji,
                            style: const TextStyle(fontSize: 28),
                          ),
                          title: Text(crop.name),
                          subtitle: Text(
                            'شراء البذرة: ${crop.buyPrice} عملة',
                          ),
                          trailing: IconButton(
                            icon: const Icon(
                              Icons.add_shopping_cart,
                              color: Colors.green,
                            ),
                            onPressed: () {
                              buySeed(crop);
                              Navigator.pop(dialogContext);
                              openStore();
                            },
                          ),
                        ),
                      );
                    }),
                    const Divider(),
                    const Text(
                      '🧺 بيع المحاصيل',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    ...allCrops.map((crop) {
                      return Card(
                        child: ListTile(
                          leading: Text(
                            crop.emoji,
                            style: const TextStyle(fontSize: 28),
                          ),
                          title: Text(crop.name),
                          subtitle: Text(
                            'البيع: ${crop.sellPrice} عملة | '
                            'المخزون: ${inventory[crop.name]}',
                          ),
                          trailing: IconButton(
                            icon: const Icon(
                              Icons.sell,
                              color: Colors.orange,
                            ),
                            onPressed: () {
                              sellCrop(crop);
                              Navigator.pop(dialogContext);
                              openStore();
                            },
                          ),
                        ),
                      );
                    }),
                  ],
                ),
              ),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(dialogContext),
                child: const Text('إغلاق'),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget building(String emoji, String name) {
    return Container(
      width: 105,
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF1D6),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.brown.shade300),
      ),
      child: Column(
        children: [
          Text(emoji, style: const TextStyle(fontSize: 42)),
          const SizedBox(height: 5),
          Text(
            name,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
          ),
        ],
      ),
    );
  }

  Widget animal(String emoji, String name) {
    return Container(
      width: 100,
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: const Color(0xFFE8F5DC),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.green.shade300),
      ),
      child: Column(
        children: [
          Text(emoji, style: const TextStyle(fontSize: 38)),
          Text(name, style: const TextStyle(fontWeight: FontWeight.bold)),
          const Text('بصحة جيدة', style: TextStyle(fontSize: 10)),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: const Color(0xFF347A45),
          foregroundColor: Colors.white,
          title: const Text('🌾 مزرعتي'),
          actions: [
            Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: Text(
                  '🪙 $coins',
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
            ),
            IconButton(
              onPressed: openStore,
              icon: const Icon(Icons.storefront),
              tooltip: 'المتجر',
            ),
          ],
        ),
        body: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFFDDF2C7), Color(0xFF9BCB78)],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: const Color(0xFF347A45),
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: const Column(
                    children: [
                      Text('🏡 🌳 🌳 🐎',
                          style: TextStyle(fontSize: 38)),
                      SizedBox(height: 5),
                      Text(
                        'أهلاً بك في مزرعتك!',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 21,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        'ازرع المحاصيل واهتم بالحيوانات',
                        style: TextStyle(color: Colors.white),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 18),
                const Text(
                  '🏠 مباني المزرعة',
                  style: TextStyle(fontSize: 21, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 10),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      building('🏡', 'بيت المزرعة'),
                      const SizedBox(width: 8),
                      building('🏚️', 'المخزن'),
                      const SizedBox(width: 8),
                      building('🐄', 'الحظيرة'),
                      const SizedBox(width: 8),
                      building('🌬️', 'الطاحونة'),
                      const SizedBox(width: 8),
                      building('🏭', 'المصنع'),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                const Text(
                  '🌱 أرض الزراعة',
                  style: TextStyle(fontSize: 21, fontWeight: FontWeight.bold),
                ),
                const Text('اختر محصولاً ثم اضغط على أرض فارغة للزراعة.'),
                const SizedBox(height: 10),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecora        builder: (_) => const FarmScreen(),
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

  final List<String> plots = List.filled(9, '');

  final List<String> crops = [
    '🌾 قمح',
    '🍅 طماطم',
    '🌽 ذرة',
    '🥕 جزر',
    '🥔 بطاطس',
    '🍓 فراولة',
  ];

  void plant(String crop) {
    final index = plots.indexWhere((p) => p.isEmpty);

    if (index == -1) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('كل الأراضي مزروعة!')),
      );
      return;
    }

    if (coins < 10) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('لا توجد عملات كافية')),
      );
      return;
    }

    setState(() {
      plots[index] = crop;
      coins -= 10;
    });
  }

  void harvest(int index) {
    if (plots[index].isEmpty) return;

    setState(() {
      plots[index] = '';
      coins += 25;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('تم الحصاد! ربحت 25 عملة 🌾'),
      ),
    );
  }

  Widget building(String emoji, String name) {
    return Container(
      width: 105,
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF1D6),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.brown.shade300),
      ),
      child: Column(
        children: [
          Text(emoji, style: const TextStyle(fontSize: 42)),
          const SizedBox(height: 5),
          Text(
            name,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 13,
            ),
          ),
        ],
      ),
    );
  }

  Widget animal(String emoji, String name) {
    return Container(
      width: 100,
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: const Color(0xFFE8F5DC),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.green.shade300),
      ),
      child: Column(
        children: [
          Text(emoji, style: const TextStyle(fontSize: 38)),
          Text(
            name,
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          const Text(
            'بصحة جيدة',
            style: TextStyle(fontSize: 10),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: const Color(0xFF347A45),
          foregroundColor: Colors.white,
          title: const Text('🌾 مزرعتي'),
          actions: [
            Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: Text(
                  '🪙 $coins',
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
        body: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Color(0xFFDDF2C7),
                Color(0xFF9BCB78),
              ],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: const Color(0xFF347A45),
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: const Column(
                    children: [
                      Text(
                        '🏡 🌳 🌳 🐎',
                        style: TextStyle(fontSize: 38),
                      ),
                      SizedBox(height: 5),
                      Text(
                        'أهلاً بك في مزرعتك!',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 21,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        'ازرع المحاصيل واهتم بالحيوانات',
                        style: TextStyle(color: Colors.white),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 18),
                const Text(
                  '🏠 مباني المزرعة',
                  style: TextStyle(
                    fontSize: 21,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 10),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      building('🏡', 'بيت المزرعة'),
                      const SizedBox(width: 8),
                      building('🏚️', 'المخزن'),
                      const SizedBox(width: 8),
                      building('🏚️', 'الحظيرة'),
                      const SizedBox(width: 8),
                      building('🌬️', 'الطاحونة'),
                      const SizedBox(width: 8),
                      building('🏭', 'مصنع'),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                const Text(
                  '🌱 أرض الزراعة',
                  style: TextStyle(
                    fontSize: 21,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const Text(
                  'اختر بذوراً للزراعة، واضغط على المحصول للحصاد',
                ),
                const SizedBox(height: 10),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: const Color(0xFF78A94F),
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(
                      color: const Color(0xFF547C35),
                      width: 3,
                    ),
                  ),
                  child: GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: plots.length,
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 3,
                      crossAxisSpacing: 9,
                      mainAxisSpacing: 9,
                    ),
                    itemBuilder: (context, index) {
                      final crop = plots[index];

                      return InkWell(
                        onTap: () => harvest(index),
                        borderRadius: BorderRadius.circular(12),
                        child: Container(
                          decoration: BoxDecoration(
                            color: const Color(0xFF8B5A32),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: const Color(0xFF5D381E),
                              width: 2,
                            ),
                          ),
                          child: Center(
                            child: Text(
                              crop.isEmpty
                                  ? '🟫\nأرض فارغة'
                                  : '$crop\nاضغط للحصاد',
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 12),
                const Text(
                  '🌾 البذور والمحاصيل',
                  style: TextStyle(
                    fontSize: 19,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: crops.map((crop) {
                    return FilledButton.tonal(
                      onPressed: () => plant(crop),
                      child: Text(crop),
                    );
                  }).toList(),
                ),
                const SizedBox(height: 20),
                const Text(
                  '🐄 حيوانات المزرعة',
                  style: TextStyle(
                    fontSize: 21,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 10),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      animal('🐄', 'بقرة'),
                      const SizedBox(width: 8),
                      animal('🐔', 'دجاجة'),
                      const SizedBox(width: 8),
                      animal('🐑', 'خروف'),
                      const SizedBox(width: 8),
                      animal('🐐', 'ماعز'),
                      const SizedBox(width: 8),
                      animal('🐇', 'أرنب'),
                      const SizedBox(width: 8),
                      animal('🦆', 'بط'),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                const Text(
                  '👨‍🌾 أهل المزرعة',
                  style: TextStyle(
                    fontSize: 21,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 10),
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Column(
                        children: [
                          Text(
                            '👨🏻‍🌾',
                            style: TextStyle(fontSize: 38),
                          ),
                          Text('المزارع'),
                        ],
                      ),
                      Column(
                        children: [
                          Text(
                            '👩🏻‍🌾',
                            style: TextStyle(fontSize: 38),
                          ),
                          Text('المساعدة'),
                        ],
                      ),
                      Column(
                        children: [
                          Text(
                            '🧑🏽‍🌾',
                            style: TextStyle(fontSize: 38),
                          ),
                          Text('صديق'),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                const Text(
                  'نسخة تصميم أولية: المباني والحيوانات والشخصيات للعرض فقط. سنضيف الحركة والتفاعل واللعب الجماعي في المراحل القادمة.',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 11),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
