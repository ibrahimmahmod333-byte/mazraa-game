import'package:flutter/material.dart';
import 'dart:async';
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MazraaApp());
}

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
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text('🌾', style: TextStyle(fontSize: 85)),
                  const Text(
                    'مزرعة',
                    style: TextStyle(
                      fontSize: 44,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const Text(
                    'ازرع واحصد وابنِ مزرعتك',
                    style: TextStyle(color: Colors.white, fontSize: 17),
                  ),
                  const SizedBox(height: 35),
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
                            onPressed: () => Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => const FarmScreen(),
                              ),
                            ),
                            icon: const Icon(Icons.login),
                            label: const Text('المتابعة باستخدام Google'),
                          ),
                          OutlinedButton.icon(
                            onPressed: () => Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => const LoginScreen(),
                              ),
                            ),
                            icon: const Icon(Icons.email),
                            label: const Text('البريد الإلكتروني'),
                          ),
                          TextButton(
                            onPressed: () => Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => const RegisterScreen(),
                              ),
                            ),
                            child: const Text('إنشاء حساب جديد'),
                          ),
                          const Text(
                            'تسجيل تجريبي حالياً',
                            textAlign: TextAlign.center,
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
    );
  }
}

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const AuthScreen(register: false);
  }
}

class RegisterScreen extends StatelessWidget {
  const RegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const AuthScreen(register: true);
  }
}

class AuthScreen extends StatefulWidget {
  final bool register;

  const AuthScreen({super.key, required this.register});

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  final name = TextEditingController();
  final email = TextEditingController();
  final password = TextEditingController();

  @override
  void dispose() {
    name.dispose();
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
          title: Text(widget.register ? 'إنشاء حساب' : 'تسجيل الدخول'),
        ),
        body: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            if (widget.register)
              TextField(
                controller: name,
                decoration: const InputDecoration(
                  labelText: 'الاسم الكامل',
                  border: OutlineInputBorder(),
                ),
              ),
            const SizedBox(height: 12),
            TextField(
              controller: email,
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
              onPressed: () => Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (_) => const FarmScreen(),
                ),
              ),
              child: Text(widget.register ? 'إنشاء الحساب' : 'دخول'),
            ),
            const Text(
              'تسجيل تجريبي فقط. لم يتم ربط الحسابات بخدمة حقيقية.',
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

// المحاصيل

class Crop {  
  final String name;
  final String emoji;
  final int buyPrice;
  final int sellPrice;
  final int growSeconds;

  const Crop(
    this.name,
    this.emoji,
    this.buyPrice,
    this.sellPrice,
    this.growSeconds,
  );
}

const List<Crop> allCrops = [
  Crop('قمح', '🌾', 10, 15, 30 * 60),
  Crop('جزر', '🥕', 8, 13, 45 * 60),
  Crop('بطاطس', '🥔', 10, 16, 2 * 60 * 60),
  Crop('ذرة', '🌽', 12, 18, 4 * 60 * 60),
  Crop('طماطم', '🍅', 15, 22, 6 * 60 * 60),
  Crop('فراولة', '🍓', 20, 30, 12 * 60 * 60),
];

class PlantedCrop {
  final Crop crop;
  final int plantedAt;
  final int growSeconds;

  PlantedCrop(this.crop, this.plantedAt, this.growSeconds);

  int get remaining {
    final now = DateTime.now().millisecondsSinceEpoch ~/ 1000;
    final elapsed = now - plantedAt;
    return (growSeconds - elapsed).clamp(0, growSeconds);
  }

  bool get ready => remaining == 0;
}

// الحيوانات

class Animal {
  final String id;
  final String name;
  final String emoji;
  final int buyPrice;
  final int feedPrice;
  final String product;
  final String productEmoji;
  final int productSellPrice;
  final int productionSeconds;

  const Animal({
    required this.id,
    required this.name,
    required this.emoji,
    required this.buyPrice,
    required this.feedPrice,
    required this.product,
    required this.productEmoji,
    required this.productSellPrice,
    required this.productionSeconds,
  });
}

const List<Animal> allAnimals = [
  Animal(
    id: 'cow',
    name: 'بقرة',
    emoji: '🐄',
    buyPrice: 1500,
    feedPrice: 10,
    product: 'لبن',
    productEmoji: '🥛',
    productSellPrice: 30,
    productionSeconds: 300,
  ),
  Animal(
    id: 'buffalo',
    name: 'جاموسة',
    emoji: '🐃',
    buyPrice: 2000,
    feedPrice: 12,
    product: 'لبن جاموسي',
    productEmoji: '🥛',
    productSellPrice: 40,
    productionSeconds: 360,
  ),
  Animal(
    id: 'sheep',
    name: 'خروف',
    emoji: '🐑',
    buyPrice: 1000,
    feedPrice: 8,
    product: 'صوف',
    productEmoji: '🧶',
    productSellPrice: 35,
    productionSeconds: 600,
  ),
  Animal(
    id: 'goat',
    name: 'ماعز',
    emoji: '🐐',
    buyPrice: 1200,
    feedPrice: 7,
    product: 'لبن ماعز',
    productEmoji: '🥛',
    productSellPrice: 25,
    productionSeconds: 300,
  ),
  Animal(
    id: 'chicken',
    name: 'دجاجة',
    emoji: '🐔',
    buyPrice: 500,
    feedPrice: 3,
    product: 'بيض',
    productEmoji: '🥚',
    productSellPrice: 10,
    productionSeconds: 180,
  ),
  Animal(
    id: 'duck',
    name: 'بطة',
    emoji: '🦆',
    buyPrice: 700,
    feedPrice: 4,
    product: 'بيض بط',
    productEmoji: '🥚',
    productSellPrice: 15,
    productionSeconds: 240,
  ),
  Animal(
    id: 'bee',
    name: 'خلية نحل',
    emoji: '🐝',
    buyPrice: 1800,
    feedPrice: 5,
    product: 'عسل',
    productEmoji: '🍯',
    productSellPrice: 50,
    productionSeconds: 900,
  ),
];

class FarmScreen extends StatefulWidget {
  const FarmScreen({super.key});

  @override
  State<FarmScreen> createState() => _FarmScreenState();
}

class _FarmScreenState extends State<FarmScreen> {
  int coins = 100;
  int level = 1;
  int xp = 0;

  final List<PlantedCrop?> plots =
      List<PlantedCrop?>.filled(9, null, growable: true);

  final Map<String, int> seeds = {};
  final Map<String, int> inventory = {};

  final Map<String, int> animalCounts = {};
  final Map<String, int> maleAnimalCounts = {};
  final Map<String, int> femaleAnimalCounts = {};
  final Map<String, int> bredAnimalPairs = {};
  final Map<String, int> animalProducts = {};
  final Map<String, int> animalLastFed = {};

  int barnCapacity = 10;

  Crop? selectedCrop;
  Timer? gameTimer;
  bool loading = true;

  static const int xpPerHarvest = 20;
  static const int plantingMinutesPerLevel = 10;

  int get cropGrowSecondsForLevel => level * plantingMinutesPerLevel * 60;

  int get totalAnimals =>
      animalCounts.values.fold(0, (sum, count) => sum + count);

  int requiredXp(int currentLevel) {
    const levels = [
      100, 250, 500, 800, 1200,
      1700, 2300, 3000, 3800, 5000,
      6200, 7500, 9000, 10700, 12500,
      14500, 16700, 19000, 21500, 24500,
      28000, 32000, 36500, 42000, 50000,
    ];

    if (currentLevel <= 25) {
      return levels[currentLevel - 1];
    }

    return 50000 + ((currentLevel - 25) * 10000);
  }

  int rewardCoins(int rewardLevel) {
    const rewards = [
      100, 200, 300, 500, 700,
      900, 1100, 1300, 1500, 1800,
      2000, 2300, 2600, 2900, 3200,
      3500, 4000, 4300, 4700, 5000,
      5500, 6000, 7000, 8000, 10000,
    ];

    if (rewardLevel <= 25) {
      return rewards[rewardLevel - 1];
    }

    return 10000;
  }

  int rewardSeeds(int rewardLevel) {
    const rewards = [
      5, 10, 15, 20, 25,
      30, 35, 40, 45, 50,
      60, 70, 80, 90, 100,
      110, 120, 130, 140, 150,
      170, 190, 210, 230, 250,
    ];

    if (rewardLevel <= 25) {
      return rewards[rewardLevel - 1];
    }

    return 250;
  }

  @override
  void initState() {
    super.initState();

    for (final crop in allCrops) {
      seeds[crop.name] = 0;
      inventory[crop.name] = 0;
    }

    for (final animal in allAnimals) {
      animalCounts[animal.id] = 0;
      maleAnimalCounts[animal.id] = 0;
      femaleAnimalCounts[animal.id] = 0;
      bredAnimalPairs[animal.id] = 0;
      animalProducts[animal.id] = 0;
      animalLastFed[animal.id] = 0;
    }

    loadGame();

    gameTimer = Timer.periodic(
      const Duration(seconds: 1),
      (_) {
        if (mounted && !loading) {
          setState(() {});
        }
      },
    );
  }

  @override
  void dispose() {
    gameTimer?.cancel();
    super.dispose();
  }

  Future<void> saveGame() async {
    try {
      final prefs = await SharedPreferences.getInstance();

      final data = {
        'coins': coins,
        'level': level,
        'xp': xp,
        'seeds': seeds,
        'inventory': inventory,
        'plots': plots.map((planted) {
          if (planted == null) return null;

          return {
            'name': planted.crop.name,
            'plantedAt': planted.plantedAt,
            'growSeconds': planted.growSeconds,
          };
        }).toList(),
        'animalCounts': animalCounts,
        'maleAnimalCounts': maleAnimalCounts,
        'femaleAnimalCounts': femaleAnimalCounts,
        'bredAnimalPairs': bredAnimalPairs,
        'animalProducts': animalProducts,
        'animalLastFed': animalLastFed,
        'barnCapacity': barnCapacity,
      };

      await prefs.setString('mazraa_save', jsonEncode(data));
    } catch (e) {
      debugPrint('خطأ حفظ اللعبة: $e');
    }
  }

  Future<void> loadGame() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final saved = prefs.getString('mazraa_save');

      if (saved != null) {
        final data = jsonDecode(saved) as Map<String, dynamic>;

        coins = (data['coins'] as num?)?.toInt() ?? 100;
        level = (data['level'] as num?)?.toInt() ?? 1;
        xp = (data['xp'] as num?)?.toInt() ?? 0;
        barnCapacity = (data['barnCapacity'] as num?)?.toInt() ?? 10;

        final savedSeeds = data['seeds'] as Map? ?? {};
        final savedInventory = data['inventory'] as Map? ?? {};

        for (final crop in allCrops) {
          seeds[crop.name] =
              (savedSeeds[crop.name] as num?)?.toInt() ?? 0;

          inventory[crop.name] =
              (savedInventory[crop.name] as num?)?.toInt() ?? 0;
        }

        final savedPlots = data['plots'] as List? ?? [];

        while (plots.length < savedPlots.length) {
          plots.add(null);
        }

        for (int i = 0; i < savedPlots.length; i++) {
          final item = savedPlots[i];

          if (item != null) {
            final crop = allCrops.firstWhere(
              (c) => c.name == item['name'],
            );

            plots[i] = PlantedCrop(
              crop,
              (item['plantedAt'] as num).toInt(),
              ((item['growSeconds'] ?? crop.growSeconds) as num).toInt(),
            );
          }
        }

        final savedAnimals = data['animalCounts'] as Map? ?? {};
        final savedMales = data['maleAnimalCounts'] as Map?;
        final savedFemales = data['femaleAnimalCounts'] as Map?;
        final savedPairs = data['bredAnimalPairs'] as Map? ?? {};
        final savedProducts = data['animalProducts'] as Map? ?? {};
        final savedLastFed = data['animalLastFed'] as Map? ?? {};

        for (final animal in allAnimals) {
          final oldCount = (savedAnimals[animal.id] as num?)?.toInt() ?? 0;
          animalCounts[animal.id] = oldCount;

          if (savedMales != null && savedFemales != null) {
            maleAnimalCounts[animal.id] =
                (savedMales[animal.id] as num?)?.toInt() ?? 0;
            femaleAnimalCounts[animal.id] =
                (savedFemales[animal.id] as num?)?.toInt() ?? 0;
          } else {
            // تقسيم الحيوانات القديمة بين ذكور وإناث عند أول تحديث.
            maleAnimalCounts[animal.id] = oldCount ~/ 2;
            femaleAnimalCounts[animal.id] = oldCount - (oldCount ~/ 2);
          }
          bredAnimalPairs[animal.id] =
              (savedPairs[animal.id] as num?)?.toInt() ?? 0;

          animalProducts[animal.id] =
              (savedProducts[animal.id] as num?)?.toInt() ?? 0;

          animalLastFed[animal.id] =
              (savedLastFed[animal.id] as num?)?.toInt() ?? 0;
        }
      }
    } catch (e) {
      debugPrint('خطأ تحميل الحفظ: $e');
    }

    if (mounted) {
      setState(() => loading = false);
      unawaited(saveGame());
    }
  }

  void message(String text) {
    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(text)),
    );
  }

  String formatTime(int seconds) {
    final hours = seconds ~/ 3600;
    final minutes = (seconds % 3600) ~/ 60;
    final secs = seconds % 60;

    if (hours > 0) {
      return '$hours:${minutes.toString().padLeft(2, '0')}:${secs.toString().padLeft(2, '0')}';
    }

    if (minutes > 0) {
      return '$minutes:${secs.toString().padLeft(2, '0')} دقيقة';
    }

    return '$secs ثانية';
  }

  void gainXp(int amount) {
    bool leveledUp = false;
    final List<String> rewards = [];

    setState(() {
      xp += amount;

      while (xp >= requiredXp(level)) {
        xp -= requiredXp(level);
        level++;

        final earnedCoins = rewardCoins(level);
        final earnedSeeds = rewardSeeds(level);

        coins += earnedCoins;
        seeds['قمح'] = (seeds['قمح'] ?? 0) + earnedSeeds;

        rewards.add(
          'المستوى $level: $earnedCoins عملة و$earnedSeeds بذرة قمح',
        );

        leveledUp = true;
      }
    });

    unawaited(saveGame());

    if (leveledUp) {
      message('🎉 مبروك! ${rewards.join(' | ')}');
    } else {
      message('⭐ حصلت على $amount نقطة خبرة');
    }
  }

  void buySeed(Crop crop) {
    if (coins < crop.buyPrice) {
      message('عملاتك غير كافية');
      return;
    }

    setState(() {
      coins -= crop.buyPrice;
      seeds[crop.name] = seeds[crop.name]! + 1;
    });

    unawaited(saveGame());
    message('اشتريت بذور ${crop.name}');
  }

  void buyLand() {
    const int landPrice = 500;

    if (coins < landPrice) {
      message('عملاتك غير كافية لشراء أرض جديدة');
      return;
    }

    setState(() {
      coins -= landPrice;
      plots.add(null);
    });

    unawaited(saveGame());
    message('🎉 مبروك! اشتريت أرض جديدة');
  }

  void sellCrop(Crop crop) {
    if (inventory[crop.name]! <= 0) {
      message('لا يوجد محصول للبيع');
      return;
    }

    setState(() {
      inventory[crop.name] = inventory[crop.name]! - 1;
      coins += crop.sellPrice;
    });

    unawaited(saveGame());
    message('تم بيع ${crop.name} وربحت ${crop.sellPrice} عملة');
  }

  void plant(int index) {
    final planted = plots[index];

    if (planted != null) {
      harvest(index);
      return;
    }

    if (selectedCrop == null) {
      message('اختر محصولاً أولاً');
      return;
    }

    final crop = selectedCrop!;

    if (seeds[crop.name]! <= 0) {
      message('اشترِ البذور أولاً');
      return;
    }

    final growSeconds = cropGrowSecondsForLevel;

    setState(() {
      seeds[crop.name] = seeds[crop.name]! - 1;

      plots[index] = PlantedCrop(
        crop,
        DateTime.now().millisecondsSinceEpoch ~/ 1000,
        growSeconds,
      );
    });

    unawaited(saveGame());

    message(
      'تمت زراعة ${crop.name} 🌱 مدة النمو ${formatTime(growSeconds)}',
    );
  }

  void harvest(int index) {
    final planted = plots[index];

    if (planted == null) return;

    if (!planted.ready) {
      message('المحصول يحتاج ${formatTime(planted.remaining)} للنضج');
      return;
    }
 setState(() {
      plots[index] = null;
      inventory[planted.crop.name] =
          inventory[planted.crop.name]! + 1;
    });

    gainXp(xpPerHarvest);
    unawaited(saveGame());
  }

  // اختيار جنس الحيوان ثم شراؤه
  void chooseAnimalGender(Animal animal) {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text('شراء ${animal.name}'),
        content: const Text('اختر جنس الحيوان:'),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(dialogContext);
              buyAnimal(animal, 'male');
            },
            child: const Text('ذكر ♂️'),
          ),
          FilledButton(
            onPressed: () {
              Navigator.pop(dialogContext);
              buyAnimal(animal, 'female');
            },
            child: const Text('أنثى ♀️'),
          ),
        ],
      ),
    );
  }
void buyAnimal(Animal animal, String gender) {
    if (totalAnimals >= barnCapacity) {
      message('الحظيرة ممتلئة! اشترِ حظيرة أكبر أولاً');
      return;
    }

    if (coins < animal.buyPrice) {
      message('تحتاج ${animal.buyPrice} عملة لشراء ${animal.name}');
      return;
    }

    setState(() {
      coins -= animal.buyPrice;
      animalCounts[animal.id] = (animalCounts[animal.id] ?? 0) + 1;
      if (gender == 'male') {
        maleAnimalCounts[animal.id] = (maleAnimalCounts[animal.id] ?? 0) + 1;
      } else {
        femaleAnimalCounts[animal.id] = (femaleAnimalCounts[animal.id] ?? 0) + 1;
      }
    });

    unawaited(saveGame());
    message('🎉 اشتريت ${animal.name} ${gender == 'male' ? 'ذكر' : 'أنثى'}');
  }

  // شراء حظيرة إضافية

  void buyBarn() {
    const price = 500;

    if (coins < price) {
      message('تحتاج 500 عملة لشراء حظيرة');
      return;
    }

    setState(() {
      coins -= price;
      barnCapacity += 10;
    });

    unawaited(saveGame());
    message('🏠 تم توسيع الحظيرة! السعة الجديدة $barnCapacity');
  }

  // إطعام الحيوان وبدء الإنتاج

  void feedAnimal(Animal animal) {
    final count = animalCounts[animal.id] ?? 0;

    if (count <= 0) {
      message('لا تمتلك ${animal.name}');
      return;
    }

    if (coins < animal.feedPrice) {
      message('عملاتك غير كافية لشراء العلف');
      return;
    }

    final lastFed = animalLastFed[animal.id] ?? 0;

    if (lastFed > 0) {
      final now = DateTime.now().millisecondsSinceEpoch ~/ 1000;
         final elapsed = now - lastFed;

      if (elapsed < animal.productionSeconds) {
        message('الحيوان يتغذى بالفعل، انتظر حتى يجهز الإنتاج');
        return;
      }

      message('اجمع الإنتاج السابق أولاً');
      return;
    }

    setState(() {
      coins -= animal.feedPrice;
      animalLastFed[animal.id] =
          DateTime.now().millisecondsSinceEpoch ~/ 1000;
    });

    unawaited(saveGame());
    message('🌽 تم إطعام ${animal.name}');
  }

  // جمع إنتاج الحيوانات

  void collectAnimalProduct(Animal animal) {
    final count = animalCounts[animal.id] ?? 0;
    final lastFed = animalLastFed[animal.id] ?? 0;

    if (count <= 0 || lastFed == 0) {
      message('أطعم الحيوان أولاً');
      return;
    }

    final now = DateTime.now().millisecondsSinceEpoch ~/ 1000;
    final elapsed = now - lastFed;

    if (elapsed < animal.productionSeconds) {
      message(
        'الإنتاج يحتاج ${formatTime(animal.productionSeconds - elapsed)}',
      );
      return;
    }

    setState(() {
      animalProducts[animal.id] =
          (animalProducts[animal.id] ?? 0) + count;
      animalLastFed[animal.id] = 0;
    });

    unawaited(saveGame());
    message('🎉 جمعت ${count} من ${animal.product}');
  }

  // بيع منتجات الحيوانات

  void sellAnimalProduct(Animal animal) {
    final amount = animalProducts[animal.id] ?? 0;

    if (amount <= 0) {
      message('لا يوجد ${animal.product} للبيع');
      return;
    }

    final earned = amount * animal.productSellPrice;

    setState(() {
      animalProducts[animal.id] = 0;
      coins += earned;
    });

    unawaited(saveGame());
    message('💰 بعت ${animal.product} وربحت $earned عملة');
  }

  // تكاثر الحيوانات: كل ذكر وأنثى يُستخدمان مرة واحدة فقط
  void breedAnimal(Animal animal) {
    final males = maleAnimalCounts[animal.id] ?? 0;
    final females = femaleAnimalCounts[animal.id] ?? 0;
    final usedPairs = bredAnimalPairs[animal.id] ?? 0;
    final availablePairs = (males < females ? males : females) - usedPairs;

    if (availablePairs <= 0) {
      message('تحتاج ذكرًا وأنثى غير مستخدمين في التكاثر من ${animal.name}');
      return;
    }

    if (totalAnimals >= barnCapacity) {
      message('الحظيرة ممتلئة، وسّع الحظيرة أولاً');
      return;
    }

    final breedingPrice = breedingPriceFor(animal.id);
    if (coins < breedingPrice) {
      message('تحتاج $breedingPrice عملة للتكاثر');
      return;
    }

    setState(() {
      coins -= breedingPrice;
      bredAnimalPairs[animal.id] = usedPairs + 1;
      animalCounts[animal.id] = (animalCounts[animal.id] ?? 0) + 1;

      // نضيف المولود إلى الجنس الأقل عددًا للمحافظة على توازن القطيع.
      if (males <= females) {
        maleAnimalCounts[animal.id] = males + 1;
      } else {
        femaleAnimalCounts[animal.id] = females + 1;
      }
    });

    unawaited(saveGame());
    message('🐣 تمت ولادة ${animal.name} جديد! تكلفة التكاثر $breedingPrice عملة');
  }

  int breedingPriceFor(String animalId) {
    switch (animalId) {
      case 'chicken': return 350;
      case 'duck': return 500;
      case 'sheep': return 700;
      case 'goat': return 850;
      case 'cow': return 1000;
      case 'buffalo': return 1400;
      case 'bee': return 1200;
      default: return 500;
    }
  }

  // واجهة الحيوانات

  void openAnimals() {
    showDialog(
      context: context,
      builder: (dialogContext) => Directionality(
        textDirection: TextDirection.rtl,
        child: StatefulBuilder(
          builder: (context, refresh) => AlertDialog(
            title: const Text('🐄 حيوانات المزرعة'),
            content: SizedBox(
              width: double.maxFinite,
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    Card(
                      color: const Color(0xFFE8F5E9),
                      child: ListTile(
                        leading: const Text('🏠', style: TextStyle(fontSize: 30)),
                        title: const Text('الحظيرة'),
                        subtitle: Text(
                          'الحيوانات: $totalAnimals / $barnCapacity',
                        ),
                        trailing: FilledButton(
                          onPressed: () {
                            buyBarn();
                            refresh(() {});
                          },
                          child: const Text('توسيع 500'),
                        ),
                      ),
                    ),
                    const Divider(),
                    ...allAnimals.map((animal) {
                      final count = animalCounts[animal.id] ?? 0;
                      final males = maleAnimalCounts[animal.id] ?? 0;
                      final females = femaleAnimalCounts[animal.id] ?? 0;
                      final usedPairs = bredAnimalPairs[animal.id] ?? 0;
                      final freePairs = ((males < females ? males : females) - usedPairs).clamp(0, 999999);
                      final products = animalProducts[animal.id] ?? 0;
                      final lastFed = animalLastFed[animal.id] ?? 0;

                      int remaining = 0;
                      if (lastFed > 0) {
                        final now =
                            DateTime.now().millisecondsSinceEpoch ~/ 1000;
                        remaining = (animal.productionSeconds -
                                (now - lastFed))
                            .clamp(0, animal.productionSeconds);
                      }

                      return Card(
                        child: Padding(
                          padding: const EdgeInsets.all(10),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              Row(
                                children: [
                                  Text(
                                    animal.emoji,
                                    style: const TextStyle(fontSize: 35),
                                  ),
                                  const SizedBox(width: 10),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          animal.name,
                                          style: const TextStyle(
                                            fontWeight: FontWeight.bold,
                                            fontSize: 17,
                                          ),
                                        ),
                                        Text('العدد: $count'),
                                        Text('ذكور: $males ♂️ | إناث: $females ♀️'),
                                        Text('الأزواج المتاحة للتكاثر: $freePairs'),
                                        Text(
                                          'إنتاج: ${animal.product} ${animal.productEmoji}',
                                        ),
                                      ],
                                    ),
                                  ),
                                  Text('${animal.buyPrice} 🪙'),
                                ],
                              ),
                              const SizedBox(height: 8),
                              FilledButton.tonal(
                                onPressed: () {
                                  chooseAnimalGender(animal);
                                  refresh(() {});
                                },
                                child: Text('شراء حيوان جديد - ${animal.buyPrice} 🪙'),
                              ),
                              if (count > 0) ...[
                                Text(
                                  lastFed == 0
                                      ? '🍽️ يحتاج إلى الطعام'
                                      : remaining == 0
                                          ? '✅ الإنتاج جاهز للجمع'
                                          : '⏳ باقي ${formatTime(remaining)}',
                                ),
                                Text(
                                  'المنتج المخزن: $products',
                                ),
                                Wrap(
                                  alignment: WrapAlignment.center,
                                  spacing: 6,
                                  children: [
                                    FilledButton.tonal(
                                      onPressed: () {
                                        feedAnimal(animal);
                                        refresh(() {});
                                      },
                                      child: const Text('إطعام'),
                                    ),
                                    FilledButton.tonal(
                                      onPressed: () {
                                        collectAnimalProduct(animal);
                                        refresh(() {});
                                      },
                                      child: const Text('جمع الإنتاج'),
                                    ),
                                    FilledButton.tonal(
                                      onPressed: () {
                                        sellAnimalProduct(animal);
                                        refresh(() {});
                                      },
                                      child: const Text('بيع المنتج'),
                                    ),
                                    OutlinedButton(
                                      onPressed: () {
                                        breedAnimal(animal);
                                        refresh(() {});
                                      },
                                      child: Text('تكاثر ${breedingPriceFor(animal.id)}'),
                                    ),
                                  ],
                                ),
                                Text(
                                  'سعر بيع الوحدة: ${animal.productSellPrice} عملة',
                                  textAlign: TextAlign.center,
                                  style: const TextStyle(fontSize: 12),
                                ),
                              ],
                            ],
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
        ),
      ),
    );
  }

  void openStore() {
    showDialog(
      context: context,
      builder: (dialogContext) => Directionality(
        textDirection: TextDirection.rtl,
        child: StatefulBuilder(
          builder: (context, refresh) => AlertDialog(
            title: const Text('🏪 متجر المزرعة'),
            content: SizedBox(
              width: double.maxFinite,
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    Text('رصيدك: 🪙 $coins'),
                    const Divider(),
                    const Text(
                      '🌱 شراء البذور',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    ...allCrops.map(
                      (crop) => ListTile(
                        leading: Text(
                          crop.emoji,
                          style: const TextStyle(fontSize: 26),
                        ),
                        title: Text(crop.name),
                        subtitle: Text(
                          '${crop.buyPrice} عملة | البذور: ${seeds[crop.name]}',
                        ),
                        trailing: IconButton(
                          icon: const Icon(Icons.add_shopping_cart),
                          onPressed: () {
                            buySeed(crop);
                            refresh(() {});
                          },
                        ),
                      ),
                    ),
                    const Divider(),
                    const Text(
                      '🧺 بيع المحاصيل',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    ...allCrops.map(
                      (crop) => ListTile(
                        leading: Text(crop.emoji),
                        title: Text(crop.name),
                        subtitle: Text(
                          'السعر: ${crop.sellPrice} | المخزون: ${inventory[crop.name]}',
                        ),
                        trailing: IconButton(
                          icon: const Icon(
                            Icons.sell,
                            color: Colors.orange,
                          ),
                          onPressed: () {
                            sellCrop(crop);
                            refresh(() {});
                          },
                        ),
                      ),
                    ),
                    const Divider(),
                    const Text(
                      '🏡 شراء أرض جديدة',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),
                    ListTile(
                      leading: const Text('🌱', style: TextStyle(fontSize: 28)),
                      title: const Text('قطعة أرض جديدة'),
                      subtitle: const Text('السعر: 500 عملة'),
                      trailing: FilledButton(
                        onPressed: () {
                          buyLand();
                          refresh(() {});
                        },
                        child: const Text('شراء'),
                      ),
                    ),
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
        ),
      ),
    );
  }

  Widget building(String emoji, String name) {
    return Container(
      width: 100,
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF1D6),
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(emoji, style: const TextStyle(fontSize: 30)),
          Text(
            name,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              color: Colors.brown,
            ),
          ),
        ],
      ),
    );
  }

  Widget levelCard() {
    final needed = requiredXp(level);
    final progress = (xp / needed).clamp(0.0, 1.0);

    return Card(
      color: const Color(0xFFE8F5E9),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '⭐ المستوى $level',
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text('الخبرة: $xp / $needed'),
              ],
            ),
            const SizedBox(height: 10),
            LinearProgressIndicator(
              value: progress,
              minHeight: 10,
              borderRadius: BorderRadius.circular(10),
            ),
            const SizedBox(height: 8),
            Text(
              'الهدية القادمة: ${rewardCoins(level + 1)} عملة و${rewardSeeds(level + 1)} بذرة قمح',
            ),
            Text('مدة نمو المحاصيل: ${level * plantingMinutesPerLevel} دقيقة'),
          ],
        ),
      ),
    );
  }

  Widget plotCard(int index) {
  final planted = plots[index];
  final crop = planted?.crop;
  final ready = planted?.ready ?? false;

  double progress = 0;

  if (planted != null) {
    progress = ((planted.growSeconds - planted.remaining) /
            planted.growSeconds)
        .clamp(0.0, 1.0)
        .toDouble();
  }

  String emoji = '🟫';

  if (planted != null) {
    if (ready) {
      emoji = crop!.emoji;
    } else if (progress < 0.33) {
      emoji = '🌱';
    } else if (progress < 0.66) {
      emoji = '🌿';
    } else {
      emoji = '🌾';
    }
  }

  return Container(
    decoration: BoxDecoration(
      gradient: const LinearGradient(
        colors: [
          Color(0xFF85C65B),
          Color(0xFF397334),
        ],
      ),
      borderRadius: BorderRadius.circular(14),
      border: Border.all(
        color: const Color(0xFF397334),
        width: 2,
      ),
    ),
    child: InkWell(
      borderRadius: BorderRadius.circular(14),
      onTap: () => plant(index),
      child: Padding(
        padding: const EdgeInsets.all(5),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              emoji,
              style: const TextStyle(fontSize: 36),
            ),
            Text(
              crop?.name ?? 'أرض فارغة',
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
            if (planted != null) ...[
              if (ready)
                const Text(
                  '✅ جاهز للحصاد',
                  style: TextStyle(color: Colors.white),
                )
              else ...[
                LinearProgressIndicator(
                  value: progress,
                  minHeight: 6,
                  backgroundColor: Colors.white,
                ),
                Text(
                  formatTime(planted.remaining),
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 11,
                  ),
                ),
              ],
            ] else
              const Text(
                'اضغط للزراعة',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 11,
                ),
              ),
          ],
        ),
      ),
    ),
  );
}
 Widget animalPensArea() {
    final ownedAnimals = allAnimals
        .where((animal) => (animalCounts[animal.id] ?? 0) > 0)
        .toList();

    return Card(
      color: const Color(0xFFE8F5E9),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              '🐾 حظائر الحيوانات داخل المزرعة',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            if (ownedAnimals.isEmpty)
              const Text(
                'لا توجد حيوانات حتى الآن',
                textAlign: TextAlign.center,
              )
            else
              ...ownedAnimals.map((animal) {
                final count = animalCounts[animal.id] ?? 0;

                return Container(
                  margin: const EdgeInsets.only(bottom: 10),
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFFF8E7),
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                      color: Colors.brown.shade300,
                    ),
                  ),
                  child: Row(
                    children: [
                      Text(
                        animal.emoji,
                        style: const TextStyle(fontSize: 38),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'حظيرة ${animal.name}',
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                            Text('عدد الحيوانات: $count'),
                            Text(
                              'الإنتاج: ${animal.product} ${animal.productEmoji}',
                            ),
                          ],
                        ),
                      ),
                      const Text(
                        '🏠',
                        style: TextStyle(fontSize: 30),
                      ),
                    ],
                  ),
                );
              }),
          ],
        ),
      ),
    );
  }

  // خريطة المزرعة: تعرض كل قطع الأرض، بما فيها الأراضي التي يتم شراؤها لاحقاً.
  Widget farmMap() {
    return Card(
      color: const Color(0xFFE8F5E9),
      child: Padding(
        padding: const EdgeInsets.all(10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              '🌳 أرض المزرعة',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: plots.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: 8,
                mainAxisSpacing: 8,
                childAspectRatio: 0.88,
              ),
              itemBuilder: (context, index) => plotCard(index),
            ),
            const SizedBox(height: 8),
            Text(
              'عدد قطع الأرض: ${plots.length}',
              textAlign: TextAlign.center,
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
          ],
        ),
      ),
    );
  }

@override
Widget build(BuildContext context) {
  return Directionality(
    textDirection: TextDirection.rtl,
    child: Scaffold(
      appBar: AppBar(
        title: const Text(
          '🌾 مزرعة',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: const Color(0xFF347A45),
        foregroundColor: Colors.white,
      ),
      body: loading
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              padding: const EdgeInsets.all(12),
              children: [
                Card(
                  color: const Color(0xFFFFF3CD),
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        Column(
                          children: [
                            const Text('🪙'),
                            const Text('العملات'),
                            Text(
                              '$coins',
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 18,
                              ),
                            ),
                          ],
                        ),
                        Column(
                          children: [
                            const Text('🌱'),
                            const Text('المستوى'),
                            Text(
                              '$level',
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 18,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),

                levelCard(),

                const SizedBox(height: 12),

                const Text(
                  '🏡 مزرعتي',
                  style: TextStyle(
                    fontSize: 23,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 10),

                // خريطة المزرعة الجديدة
                farmMap(),

                const SizedBox(height: 15),

                animalPensArea(),

                const SizedBox(height: 20),

                const Text(
                  '🌾 اختر البذور',
                  style: TextStyle(
                    fontSize: 21,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 10),

                ...allCrops.map(
                  (crop) => Card(
                    child: ListTile(
                      leading: Text(
                        crop.emoji,
                        style: const TextStyle(fontSize: 30),
                      ),
                      title: Text(crop.name),
                      subtitle: Text(
                        'البذور: ${seeds[crop.name]} | مدة النمو: '
                        '${formatTime(cropGrowSecondsForLevel)}',
                      ),
                      selected: selectedCrop == crop,
                      trailing: selectedCrop == crop
                          ? const Icon(
                              Icons.check_circle,
                              color: Colors.green,
                            )
                          : const Icon(Icons.touch_app),
                      onTap: () {
                        setState(() => selectedCrop = crop);
                        message('تم اختيار ${crop.name}');
                      },
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                const Text(
                  '🧺 مخزون المحاصيل',
                  style: TextStyle(
                    fontSize: 21,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                ...allCrops.map(
                  (crop) => ListTile(
                    leading: Text(crop.emoji),
                    title: Text(crop.name),
                    trailing: Text('${inventory[crop.name]}'),
                  ),
                ),

                const SizedBox(height: 20),

                Card(
                  child: ListTile(
                    leading: const Text(
                      '🐄',
                      style: TextStyle(fontSize: 35),
                    ),
                    title: const Text(
                      'حيوانات المزرعة',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text(
                      'عدد الحيوانات: $totalAnimals / $barnCapacity',
                    ),
                    trailing: const Icon(Icons.arrow_forward_ios),
                    onTap: openAnimals,
                  ),
                ),

                const SizedBox(height: 10),

                FilledButton.icon(
                  onPressed: openAnimals,
                  icon: const Icon(Icons.pets),
                  label: const Text('الحيوانات والحظائر'),
                ),

                const SizedBox(height: 10),

                FilledButton.icon(
                  onPressed: openStore,
                  icon: const Icon(Icons.store),
                  label: const Text('افتح متجر المزرعة'),
                ),

                const SizedBox(height: 20),
              ],
            ),
    ),
  );
}

}
