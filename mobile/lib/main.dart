import 'package:flutter/material.dart';

void main() => runApp(const EvruniMobileApp());

const _paper = Color(0xFFF5F3EE);
const _white = Color(0xFFFFFEFC);
const _ink = Color(0xFF20211F);
const _muted = Color(0xFF777871);
const _line = Color(0xFFE7E4DC);
const _accent = Color(0xFFE36F45);
const _dark = Color(0xFF252724);

class EvruniMobileApp extends StatelessWidget {
  const EvruniMobileApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
        title: 'EVRUNI',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          useMaterial3: true,
          brightness: Brightness.light,
          scaffoldBackgroundColor: _paper,
          colorScheme: ColorScheme.fromSeed(
            seedColor: _accent,
            brightness: Brightness.light,
            surface: _white,
          ),
          fontFamily: 'Roboto',
          appBarTheme: const AppBarTheme(
            backgroundColor: _paper,
            foregroundColor: _ink,
            elevation: 0,
          ),
        ),
        home: const MainShell(),
      );
}

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _tab = 0;

  @override
  Widget build(BuildContext context) {
    final pages = [
      const HomePage(),
      const CreatePage(),
      const PlaceholderPage(
        icon: Icons.folder_open_outlined,
        title: 'Мои проекты',
        subtitle: 'Здесь будут собраны твои работы и результаты.',
      ),
      const PlaceholderPage(
        icon: Icons.person_outline_rounded,
        title: 'Профиль',
        subtitle: 'Настройки аккаунта и личная информация EVRUNI.',
      ),
    ];

    return Scaffold(
      body: SafeArea(child: IndexedStack(index: _tab, children: pages)),
      bottomNavigationBar: NavigationBar(
        backgroundColor: _white,
        surfaceTintColor: Colors.transparent,
        indicatorColor: const Color(0xFFFCE9E1),
        selectedIndex: _tab,
        onDestinationSelected: (value) => setState(() => _tab = value),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home_rounded),
            label: 'Главная',
          ),
          NavigationDestination(
            icon: Icon(Icons.add_box_outlined),
            selectedIcon: Icon(Icons.add_box_rounded),
            label: 'Создать',
          ),
          NavigationDestination(
            icon: Icon(Icons.folder_outlined),
            selectedIcon: Icon(Icons.folder_rounded),
            label: 'Проекты',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline_rounded),
            selectedIcon: Icon(Icons.person_rounded),
            label: 'Профиль',
          ),
        ],
      ),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) => CustomScrollView(
        slivers: [
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 14, 20, 30),
            sliver: SliverList.list(children: [
              Row(children: [
                const Text(
                  'evruni',
                  style: TextStyle(
                    color: _ink,
                    fontSize: 25,
                    fontWeight: FontWeight.w900,
                    letterSpacing: -1.5,
                  ),
                ),
                const Text(
                  '.',
                  style: TextStyle(
                    color: _accent,
                    fontSize: 29,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const Spacer(),
                Container(
                  decoration: BoxDecoration(
                    color: _white,
                    border: Border.all(color: _line),
                    shape: BoxShape.circle,
                  ),
                  child: IconButton(
                    onPressed: () {},
                    icon: const Icon(Icons.notifications_none_rounded, color: _ink),
                  ),
                ),
              ]),
              const SizedBox(height: 30),
              const Text(
                'ТВОЁ ПРОСТРАНСТВО',
                style: TextStyle(
                  color: _muted,
                  fontSize: 10,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 1.8,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Создавай.\nПробуй новое.',
                style: TextStyle(
                  color: _ink,
                  fontSize: 34,
                  height: 1.08,
                  fontWeight: FontWeight.w800,
                  letterSpacing: -1.2,
                ),
              ),
              const SizedBox(height: 10),
              const Text(
                'Все инструменты для твоих идей и контента — в одном приложении.',
                style: TextStyle(color: _muted, fontSize: 14, height: 1.45),
              ),
              const SizedBox(height: 24),
              const BalanceCard(),
              const SizedBox(height: 30),
              const SectionHeading(title: 'Инструменты'),
              const SizedBox(height: 13),
              const ToolsGrid(),
              const SizedBox(height: 30),
              const SectionHeading(title: 'Для авторов и стримеров'),
              const SizedBox(height: 13),
              const CreatorCard(),
              const SizedBox(height: 12),
              const TrendCard(),
            ]),
          ),
        ],
      );
}

class BalanceCard extends StatelessWidget {
  const BalanceCard({super.key});

  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.all(19),
        decoration: BoxDecoration(
          color: _white,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: _line),
        ),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const Row(children: [
            Icon(Icons.account_balance_wallet_outlined, color: _muted, size: 18),
            SizedBox(width: 8),
            Text(
              'ТВОЙ БАЛАНС',
              style: TextStyle(
                color: _muted,
                fontSize: 10,
                fontWeight: FontWeight.w800,
                letterSpacing: 1.2,
              ),
            ),
            Spacer(),
            Text('EVR', style: TextStyle(color: _accent, fontWeight: FontWeight.w800)),
          ]),
          const SizedBox(height: 17),
          const Text(
            'После входа в аккаунт',
            style: TextStyle(color: _ink, fontSize: 19, fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 5),
          const Text(
            'Баланс синхронизируется с твоим аккаунтом EVRUNI.',
            style: TextStyle(color: _muted, fontSize: 12, height: 1.4),
          ),
          const SizedBox(height: 17),
          SizedBox(
            width: double.infinity,
            child: FilledButton(
              onPressed: () {},
              style: FilledButton.styleFrom(
                backgroundColor: _ink,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 13),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(11)),
              ),
              child: const Text('Войти в аккаунт'),
            ),
          ),
        ]),
      );
}

class ToolsGrid extends StatelessWidget {
  const ToolsGrid({super.key});

  @override
  Widget build(BuildContext context) {
    const tools = [
      (Icons.image_outlined, 'Изображения', 'Картинки и дизайн'),
      (Icons.movie_outlined, 'Видео', 'Ролики и клипы'),
      (Icons.graphic_eq_rounded, 'Звук', 'Голос и музыка'),
      (Icons.edit_note_rounded, 'Текст', 'Тексты и идеи'),
      (Icons.sports_esports_outlined, 'Game Studio', 'Игровой контент'),
      (Icons.tune_rounded, 'Инструменты', 'Другие возможности'),
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: tools.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 10,
        crossAxisSpacing: 10,
        childAspectRatio: 1.42,
      ),
      itemBuilder: (context, index) {
        final item = tools[index];
        return Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: _white,
            borderRadius: BorderRadius.circular(15),
            border: Border.all(color: _line),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Icon(item.$1, size: 25, color: _accent),
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(
                  item.$2,
                  style: const TextStyle(
                    color: _ink,
                    fontSize: 14,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 4),
                Text(item.$3, style: const TextStyle(color: _muted, fontSize: 10)),
              ]),
            ],
          ),
        );
      },
    );
  }
}

class SectionHeading extends StatelessWidget {
  const SectionHeading({super.key, required this.title});
  final String title;

  @override
  Widget build(BuildContext context) => Text(
        title,
        style: const TextStyle(
          color: _ink,
          fontSize: 19,
          fontWeight: FontWeight.w800,
          letterSpacing: -.4,
        ),
      );
}

class CreatorCard extends StatelessWidget {
  const CreatorCard({super.key});

  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: _dark,
          borderRadius: BorderRadius.circular(17),
        ),
        child: Row(children: [
          const Expanded(child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'STREAMER TOOLS',
                style: TextStyle(
                  color: Color(0xFFF1A17F),
                  fontSize: 9,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 1.4,
                ),
              ),
              SizedBox(height: 7),
              Text(
                'Твой эфир.\nТвои правила.',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  height: 1.12,
                  fontWeight: FontWeight.w800,
                ),
              ),
              SizedBox(height: 7),
              Text(
                'Инструменты для стримов и общения с аудиторией.',
                style: TextStyle(color: Color(0xFFC5C6C1), fontSize: 11, height: 1.4),
              ),
            ],
          )),
          const SizedBox(width: 8),
          Container(
            width: 58,
            height: 58,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: .08),
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Icon(Icons.mic_none_rounded, color: Color(0xFFF1A17F), size: 30),
          ),
        ]),
      );
}

class TrendCard extends StatelessWidget {
  const TrendCard({super.key});

  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: _white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: _line),
        ),
        child: Row(children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: const Color(0xFFFCE9E1),
              borderRadius: BorderRadius.circular(13),
            ),
            child: const Icon(Icons.trending_up_rounded, color: _accent),
          ),
          const SizedBox(width: 13),
          const Expanded(child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('TikTok Trends', style: TextStyle(color: _ink, fontWeight: FontWeight.w800, fontSize: 14)),
              SizedBox(height: 4),
              Text('Тренды, шаблоны и идеи для видео', style: TextStyle(color: _muted, fontSize: 11)),
            ],
          )),
          const Icon(Icons.arrow_forward_rounded, color: _muted, size: 19),
        ]),
      );
}

class CreatePage extends StatelessWidget {
  const CreatePage({super.key});

  @override
  Widget build(BuildContext context) => const PlaceholderPage(
        icon: Icons.add_box_outlined,
        title: 'Что будем создавать?',
        subtitle: 'Выбери инструмент на главной странице. Подключение генераторов добавим следующим этапом.',
      );
}

class PlaceholderPage extends StatelessWidget {
  const PlaceholderPage({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  final IconData icon;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) => Center(
        child: Padding(
          padding: const EdgeInsets.all(30),
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            Container(
              width: 68,
              height: 68,
              decoration: BoxDecoration(
                color: _white,
                borderRadius: BorderRadius.circular(19),
                border: Border.all(color: _line),
              ),
              child: Icon(icon, color: _accent, size: 30),
            ),
            const SizedBox(height: 19),
            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(color: _ink, fontSize: 22, fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 8),
            Text(
              subtitle,
              textAlign: TextAlign.center,
              style: const TextStyle(color: _muted, height: 1.5, fontSize: 13),
            ),
          ]),
        ),
      );
}
