import 'package:flutter/material.dart';
import 'dart:async';
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';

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
              colors: [
                Color(0xFF1F633A),
                Color(0xFFB7D98B),
              ],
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
  final Set<int> adLoadingPlots = {};

  Crop? selectedCrop;
  Timer? gameTimer;
  bool loading = true;

  static const int xpPerHarvest = 20;
  static const int levelTimeBonus = 10 * 60;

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

        final savedSeeds = data['seeds'] as Map? ?? {};
        final savedInventory = data['inventory'] as Map? ?? {};

        for (final crop in allCrops) {
          seeds[crop.name] =
              (savedSeeds[crop.name] as num?)?.toInt() ?? 0;

          inventory[crop.name] =
              (savedInventory[crop.name] as num?)?.toInt() ?? 0;
        }

        final savedPlots = data['plots'] as List? ?? [];

        // استرجاع عدد الأراضي المحفوظة حتى لو زاد عن 9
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
      }
    } catch (e) {
      debugPrint('خطأ تحميل الحفظ: $e');
    }

    if (mounted) {
      setState(() => loading = false);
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

  // شراء أرض جديدة مقابل 500 عملة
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

    final extraTime = (level - 1) * levelTimeBonus;

    setState(() {
      seeds[crop.name] = seeds[crop.name]! - 1;

      plots[index] = PlantedCrop(
        crop,
        DateTime.now().millisecondsSinceEpoch ~/ 1000,
        crop.growSeconds + extraTime,
      );
    });

    unawaited(saveGame());

    message(
      'تمت زراعة ${crop.name} 🌱 مدة النمو ${formatTime(crop.growSeconds + extraTime)}',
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

  void watchAdToReduceTime(int index) {
    final planted = plots[index];

    if (planted == null || planted.ready) return;
    if (adLoadingPlots.contains(index)) return;

    setState(() => adLoadingPlots.add(index));

    RewardedAd.load(
      adUnitId: 'ca-app-pub-3940256099942544/5224354917',
      request: const AdRequest(),
      rewardedAdLoadCallback: RewardedAdLoadCallback(
        onAdLoaded: (ad) {
          if (!mounted) {
            ad.dispose();
            return;
          }

          ad.fullScreenContentCallback = FullScreenContentCallback(
            onAdDismissedFullScreenContent: (ad) {
              ad.dispose();

              if (mounted) {
                setState(() {
                  adLoadingPlots.remove(index);
                });
              }
            },
            onAdFailedToShowFullScreenContent: (ad, error) {
              ad.dispose();

              if (mounted) {
                setState(() {
                  adLoadingPlots.remove(index);
                });

                message('تعذر عرض الإعلان');
              }
            },
          );

          ad.show(
            onUserEarnedReward: (ad, reward) {
              if (!mounted) return;

              final current = plots[index];

              if (current == null || current.ready) return;

              setState(() {
                plots[index] = PlantedCrop(
                  current.crop,
                  current.plantedAt - (5 * 60),
                  current.growSeconds,
                );
              });

              unawaited(saveGame());
              message('🎁 تم تقليل وقت الزراعة 5 دقائق!');
            },
          );
        },
        onAdFailedToLoad: (error) {
          if (mounted) {
            setState(() {
              adLoadingPlots.remove(index);
            });

            message('الإعلان غير متاح حاليًا، حاول مرة أخرى');
          }
        },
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

                    // قسم شراء الأراضي
                    const Divider(),
                    const Text(
                      '🏡 شراء أرض جديدة',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),
                    ListTile(
                      leading: const Text(
                        '🌱',
                        style: TextStyle(fontSize: 28),
                      ),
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
            Text('زيادة وقت الزراعة: ${(level - 1) * 10} دقيقة'),
          ],
        ),
      ),
    );
  }

  Widget plotCard(int index) {
    final planted = plots[index];
    final crop = planted?.crop;
    final ready = planted?.ready ?? false;

    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF69A64B),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: const Color(0xFF397334),
          width: 2,
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          InkWell(
            onTap: () => plant(index),
            child: Column(
              children: [
                Text(
                  crop == null
                      ? '🟫'
                      : ready
                          ? crop.emoji
                          : '🌱',
                  style: const TextStyle(fontSize: 32),
                ),
                Text(
                  crop?.name ?? 'أرض فارغة',
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                if (planted != null)
                  Text(
                    ready
                        ? 'جاهز للحصاد'
                        : formatTime(planted.remaining),
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
              ],
            ),
          ),
          if (planted != null && !ready)
            TextButton(
              onPressed: adLoadingPlots.contains(index)
                  ? null
                  : () => watchAdToReduceTime(index),
              style: TextButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: 4),
                foregroundColor: Colors.white,
              ),
              child: Text(
                adLoadingPlots.contains(index)
                    ? 'جاري التحميل'
                    : '📺 إعلان -5 دقائق',
                style: const TextStyle(fontSize: 10),
              ),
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
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      building('🏡', 'البيت'),
                      building('🌳', 'الأشجار'),
                      building('🚜', 'المزرعة'),
                    ],
                  ),

                  const SizedBox(height: 18),
                  const Text(
                    '🌱 أرض الزراعة',
                    style: TextStyle(
                      fontSize: 21,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 10),
                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: plots.length,
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 3,
                      crossAxisSpacing: 9,
                      mainAxisSpacing: 9,
                      childAspectRatio: 0.85,
                    ),
                    itemBuilder: (context, index) {
                      return plotCard(index);
                    },
                  ),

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
                          '${formatTime(crop.growSeconds + ((level - 1) * levelTimeBonus))}',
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
