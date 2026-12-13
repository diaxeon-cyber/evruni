import 'package:flutter/material.dart';

void main() {
  runApp(const EvruniMobileApp());
}

const _background = Color(0xFF090711);
const _panel = Color(0xFF171326);
const _purple = Color(0xFF9B6BFF);
const _muted = Color(0xFFAAA3BD);

class EvruniMobileApp extends StatelessWidget {
  const EvruniMobileApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'EVRUNI',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: _background,
        colorScheme: ColorScheme.fromSeed(
          seedColor: _purple,
          brightness: Brightness.dark,
          surface: _panel,
        ),
        useMaterial3: true,
        fontFamily: 'Roboto',
      ),
      home: const MainShell(),
    );
  }
}

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _tab = 0;

  static const _titles = ['Главная', 'Создать', 'История', 'Профиль'];

  @override
  Widget build(BuildContext context) {
    final pages = [
      const HomePage(),
      const CreatePage(),
      const PlaceholderPage(
        icon: Icons.auto_awesome_motion_rounded,
        title: 'Мои генерации',
        subtitle: 'Здесь появятся результаты, созданные в вашем аккаунте EVRUNI.',
      ),
      const PlaceholderPage(
        icon: Icons.account_circle_outlined,
        title: 'Ваш аккаунт',
        subtitle: 'Войдите через существующий аккаунт EVRUNI. Подключение авторизации будет следующим этапом.',
      ),
    ];

    return Scaffold(
      body: SafeArea(
        child: IndexedStack(index: _tab, children: pages),
      ),
      bottomNavigationBar: NavigationBar(
        backgroundColor: const Color(0xFF100D1B),
        indicatorColor: _purple.withValues(alpha: .22),
        selectedIndex: _tab,
        onDestinationSelected: (value) => setState(() => _tab = value),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_rounded), label: 'Главная'),
          NavigationDestination(icon: Icon(Icons.auto_awesome_rounded), label: 'Создать'),
          NavigationDestination(icon: Icon(Icons.video_library_outlined), label: 'История'),
          NavigationDestination(icon: Icon(Icons.person_outline_rounded), label: 'Профиль'),
        ],
      ),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(20, 18, 20, 28),
          sliver: SliverList.list(children: [
            Row(
              children: [
                Container(
                  width: 42,
                  height: 42,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(14),
                    gradient: const LinearGradient(
                      colors: [Color(0xFFB88CFF), Color(0xFF6739D4)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    boxShadow: [
                      BoxShadow(color: _purple.withValues(alpha: .28), blurRadius: 22),
                    ],
                  ),
                  child: const Icon(Icons.bolt_rounded, color: Colors.white, size: 27),
                ),
                const SizedBox(width: 12),
                const Text('EVRUNI', style: TextStyle(fontSize: 21, fontWeight: FontWeight.w900, letterSpacing: 2.2)),
                const Spacer(),
                IconButton(
                  onPressed: () {},
                  icon: const Icon(Icons.notifications_none_rounded, color: Colors.white70),
                ),
              ],
            ),
            const SizedBox(height: 30),
            const Text('ТВОИ ИДЕИ.', style: TextStyle(fontSize: 29, height: 1.05, fontWeight: FontWeight.w900, letterSpacing: -.7)),
            const Text('БЕЗ ГРАНИЦ.', style: TextStyle(fontSize: 29, height: 1.05, fontWeight: FontWeight.w900, color: _purple, letterSpacing: -.7)),
            const SizedBox(height: 10),
            const Text('Творческая AI-платформа всегда под рукой.', style: TextStyle(color: _muted, fontSize: 14)),
            const SizedBox(height: 24),
            const BalanceCard(),
            const SizedBox(height: 28),
            const SectionHeading(title: 'Что создаём?', action: 'Все инструменты'),
            const SizedBox(height: 14),
            const GridViewTools(),
            const SizedBox(height: 28),
            const SectionHeading(title: 'Твои возможности'),
            const SizedBox(height: 14),
            const FeatureBanner(
              icon: Icons.live_tv_rounded,
              title: 'Инструменты для эфиров',
              subtitle: 'Модерация чата, интерактивное колесо и многое другое.',
              tag: 'STREAMER',
            ),
            const SizedBox(height: 12),
            const FeatureBanner(
              icon: Icons.trending_up_rounded,
              title: 'TikTok Trends',
              subtitle: 'Тренды, шаблоны и идеи для нового контента.',
              tag: 'TRENDS',
            ),
          ]),
        ),
      ],
    );
  }
}

class BalanceCard extends StatelessWidget {
  const BalanceCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(19),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        gradient: const LinearGradient(
          colors: [Color(0xFF34205C), Color(0xFF171326), Color(0xFF171326)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        border: Border.all(color: Colors.white.withValues(alpha: .12)),
        boxShadow: [BoxShadow(color: _purple.withValues(alpha: .12), blurRadius: 30, offset: const Offset(0, 12))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(children: [
            Icon(Icons.account_balance_wallet_outlined, color: Color(0xFFD8C5FF), size: 19),
            SizedBox(width: 8),
            Text('ЕДИНЫЙ БАЛАНС EVR', style: TextStyle(color: Color(0xFFD8C5FF), fontSize: 11, fontWeight: FontWeight.w800, letterSpacing: 1.1)),
            Spacer(),
            Icon(Icons.lock_outline_rounded, size: 16, color: Colors.white54),
          ]),
          const SizedBox(height: 17),
          const Text('Баланс появится после входа', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
          const SizedBox(height: 5),
          const Text('Синхронизация с вашим аккаунтом EVRUNI', style: TextStyle(color: _muted, fontSize: 12)),
          const SizedBox(height: 18),
          Align(
            alignment: Alignment.centerRight,
            child: FilledButton.tonal(
              onPressed: () {},
              style: FilledButton.styleFrom(
                backgroundColor: Colors.white.withValues(alpha: .12),
                foregroundColor: Colors.white,
              ),
              child: const Text('Войти в аккаунт'),
            ),
          ),
        ],
      ),
    );
  }
}

class GridViewTools extends StatelessWidget {
  const GridViewTools({super.key});

  @override
  Widget build(BuildContext context) {
    const tools = [
      (Icons.image_outlined, 'Изображения', 'AI ART'),
      (Icons.movie_creation_outlined, 'Видео', 'AI VIDEO'),
      (Icons.music_note_rounded, 'Музыка', 'AI AUDIO'),
      (Icons.chat_bubble_outline_rounded, 'Текст и код', 'AI TEXT'),
      (Icons.sports_esports_outlined, 'Game Studio', 'GAMES'),
      (Icons.graphic_eq_rounded, 'Аудио', 'SOUND'),
    ];
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: tools.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 11,
        crossAxisSpacing: 11,
        childAspectRatio: 1.55,
      ),
      itemBuilder: (context, index) {
        final item = tools[index];
        return Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: _panel.withValues(alpha: .88),
            borderRadius: BorderRadius.circular(19),
            border: Border.all(color: Colors.white.withValues(alpha: .075)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Icon(item.$1, color: const Color(0xFFC5A6FF), size: 24),
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(item.$2, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700)),
                const SizedBox(height: 3),
                Text(item.$3, style: const TextStyle(fontSize: 9, color: _muted, letterSpacing: 1.2)),
              ]),
            ],
          ),
        );
      },
    );
  }
}

class SectionHeading extends StatelessWidget {
  const SectionHeading({super.key, required this.title, this.action});
  final String title;
  final String? action;

  @override
  Widget build(BuildContext context) => Row(children: [
    Text(title, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w800)),
    const Spacer(),
    if (action != null) Text(action!, style: const TextStyle(color: _purple, fontSize: 11, fontWeight: FontWeight.w600)),
  ]);
}

class FeatureBanner extends StatelessWidget {
  const FeatureBanner({super.key, required this.icon, required this.title, required this.subtitle, required this.tag});
  final IconData icon;
  final String title;
  final String subtitle;
  final String tag;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      color: _panel,
      borderRadius: BorderRadius.circular(20),
      border: Border.all(color: Colors.white.withValues(alpha: .07)),
    ),
    child: Row(children: [
      Container(
        width: 45,
        height: 45,
        decoration: BoxDecoration(color: _purple.withValues(alpha: .15), borderRadius: BorderRadius.circular(14)),
        child: Icon(icon, color: const Color(0xFFC5A6FF)),
      ),
      const SizedBox(width: 13),
      Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(tag, style: const TextStyle(fontSize: 9, color: _purple, letterSpacing: 1.2, fontWeight: FontWeight.w800)),
        const SizedBox(height: 3),
        Text(title, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700)),
        const SizedBox(height: 3),
        Text(subtitle, style: const TextStyle(fontSize: 11, color: _muted, height: 1.35)),
      ])),
      const Icon(Icons.chevron_right_rounded, color: Colors.white38),
    ]),
  );
}

class CreatePage extends StatelessWidget {
  const CreatePage({super.key});

  @override
  Widget build(BuildContext context) => const PlaceholderPage(
    icon: Icons.auto_awesome_rounded,
    title: 'Что создаём сегодня?',
    subtitle: 'Выберите инструмент на главной странице. Подключение генераторов будет добавлено после проверки API EVRUNI.',
  );
}

class PlaceholderPage extends StatelessWidget {
  const PlaceholderPage({super.key, required this.icon, required this.title, required this.subtitle});
  final IconData icon;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) => Center(
    child: Padding(
      padding: const EdgeInsets.all(32),
      child: Column(mainAxisSize: MainAxisSize.min, children: [
        Container(
          width: 76,
          height: 76,
          decoration: BoxDecoration(
            color: _purple.withValues(alpha: .14),
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: _purple.withValues(alpha: .25)),
          ),
          child: Icon(icon, color: const Color(0xFFC5A6FF), size: 35),
        ),
        const SizedBox(height: 20),
        Text(title, textAlign: TextAlign.center, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w800)),
        const SizedBox(height: 9),
        Text(subtitle, textAlign: TextAlign.center, style: const TextStyle(color: _muted, height: 1.5, fontSize: 13)),
      ]),
    ),
  );
}
