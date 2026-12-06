import 'package:flutter/material.dart';

void main() => runApp(const GenealogyDiaryApp());

const ink = Color(0xFF25352D);
const forest = Color(0xFF426B53);
const cream = Color(0xFFF7F5EF);
const sage = Color(0xFFE7EDE4);

class GenealogyDiaryApp extends StatelessWidget {
  const GenealogyDiaryApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
        title: '우리 가족 이야기',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          useMaterial3: true,
          scaffoldBackgroundColor: cream,
          colorScheme: ColorScheme.fromSeed(seedColor: forest, surface: cream),
          fontFamily: 'Roboto',
          appBarTheme: const AppBarTheme(
            backgroundColor: cream,
            foregroundColor: ink,
            elevation: 0,
            centerTitle: false,
          ),
        ),
        home: const HomeShell(),
      );
}

class HomeShell extends StatefulWidget {
  const HomeShell({super.key});

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  int selected = 0;
  final pages = const [FamilyTreePage(), DiaryPage(), BirthdayPage()];

  @override
  Widget build(BuildContext context) => Scaffold(
        body: SafeArea(child: IndexedStack(index: selected, children: pages)),
        bottomNavigationBar: NavigationBar(
          selectedIndex: selected,
          onDestinationSelected: (index) => setState(() => selected = index),
          backgroundColor: Colors.white,
          indicatorColor: sage,
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.account_tree_outlined),
              selectedIcon: Icon(Icons.account_tree),
              label: '족보',
            ),
            NavigationDestination(
              icon: Icon(Icons.auto_stories_outlined),
              selectedIcon: Icon(Icons.auto_stories),
              label: '가족 일기',
            ),
            NavigationDestination(
              icon: Icon(Icons.cake_outlined),
              selectedIcon: Icon(Icons.cake),
              label: '생일 일정',
            ),
          ],
        ),
      );
}

class FamilyTreePage extends StatelessWidget {
  const FamilyTreePage({super.key});

  @override
  Widget build(BuildContext context) => ListView(
        padding: const EdgeInsets.fromLTRB(22, 18, 22, 28),
        children: [
          const _TopTitle(kicker: '우리의 뿌리', title: '가족 족보'),
          const SizedBox(height: 8),
          const Text('세대를 이어 온 우리 가족 이야기', style: TextStyle(color: Colors.black54)),
          const SizedBox(height: 22),
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(color: sage, borderRadius: BorderRadius.circular(22)),
            child: const Row(
              children: [
                Icon(Icons.park_rounded, color: forest, size: 30),
                SizedBox(width: 12),
                Expanded(child: Text('김해 김씨 · 3대 가족', style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700, color: ink))),
                Icon(Icons.chevron_right, color: forest),
              ],
            ),
          ),
          const SizedBox(height: 26),
          const Center(child: _PersonCard(name: '김영수', relation: '할아버지', emoji: '👴', accent: Color(0xFFE9D9C6))),
          const _TreeConnector(),
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _PersonCard(name: '김민준', relation: '아버지', emoji: '👨', accent: Color(0xFFDCE8D8)),
              _PersonCard(name: '김민지', relation: '고모', emoji: '👩', accent: Color(0xFFF0DFE2)),
            ],
          ),
          const _TreeConnector(),
          const Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _PersonCard(name: '김하늘', relation: '나', emoji: '🧑', accent: Color(0xFFDDE7F0)),
              SizedBox(width: 14),
              _PersonCard(name: '김바다', relation: '동생', emoji: '👧', accent: Color(0xFFF3E8C9)),
            ],
          ),
          const SizedBox(height: 26),
          OutlinedButton.icon(
            onPressed: () => _message(context, '가족 구성원 추가 기능을 준비 중이에요.'),
            icon: const Icon(Icons.person_add_alt_1),
            label: const Text('가족 구성원 추가'),
            style: OutlinedButton.styleFrom(foregroundColor: forest, padding: const EdgeInsets.symmetric(vertical: 14)),
          ),
        ],
      );
}

class _TreeConnector extends StatelessWidget {
  const _TreeConnector();

  @override
  Widget build(BuildContext context) => const SizedBox(
        height: 36,
        child: Center(child: SizedBox(height: 36, child: VerticalDivider(color: Color(0xFFB8C8B8), thickness: 1.5))),
      );
}

class _PersonCard extends StatelessWidget {
  const _PersonCard({required this.name, required this.relation, required this.emoji, required this.accent});
  final String name;
  final String relation;
  final String emoji;
  final Color accent;

  @override
  Widget build(BuildContext context) => Container(
        width: 142,
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 13),
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20), boxShadow: const [BoxShadow(color: Color(0x0C000000), blurRadius: 12, offset: Offset(0, 4))]),
        child: Column(
          children: [
            CircleAvatar(radius: 25, backgroundColor: accent, child: Text(emoji, style: const TextStyle(fontSize: 25))),
            const SizedBox(height: 8),
            Text(name, style: const TextStyle(fontWeight: FontWeight.w700, color: ink)),
            const SizedBox(height: 2),
            Text(relation, style: const TextStyle(fontSize: 12, color: Colors.black54)),
          ],
        ),
      );
}

class DiaryPage extends StatelessWidget {
  const DiaryPage({super.key});

  @override
  Widget build(BuildContext context) => ListView(
        padding: const EdgeInsets.fromLTRB(22, 18, 22, 28),
        children: [
          const _TopTitle(kicker: '함께한 순간들', title: '가족 일기'),
          const SizedBox(height: 8),
          const Text('소중한 하루를 가족과 나눠 보세요', style: TextStyle(color: Colors.black54)),
          const SizedBox(height: 22),
          FilledButton.icon(
            onPressed: () => _message(context, '새 일기 작성 기능을 준비 중이에요.'),
            icon: const Icon(Icons.edit_note),
            label: const Text('오늘의 추억 기록하기'),
            style: FilledButton.styleFrom(backgroundColor: forest, padding: const EdgeInsets.symmetric(vertical: 14)),
          ),
          const SizedBox(height: 22),
          const _DiaryCard(date: '2026년 5월 5일 · 어린이날', title: '할머니 댁에서 보낸 하루', body: '마당에 핀 꽃을 구경하고 다 같이 맛있는 점심을 먹었어요. 하늘이는 할머니와 그림도 그렸답니다.', emoji: '🌷', color: Color(0xFFF1E7D7), author: '엄마'),
          const SizedBox(height: 14),
          const _DiaryCard(date: '2026년 4월 12일 · 봄 소풍', title: '우리 가족 첫 봄 나들이', body: '돗자리를 펴고 도시락을 나눠 먹었어요. 바람은 따뜻하고 웃음소리는 끊이지 않았던 날.', emoji: '🧺', color: Color(0xFFE3EBDD), author: '아빠'),
          const SizedBox(height: 14),
          const _DiaryCard(date: '2026년 3월 1일 · 가족 모임', title: '오랜만에 모인 사촌들', body: '어릴 적 이야기를 나누다 보니 시간 가는 줄 몰랐어요. 다음에는 모두 함께 사진도 찍기로 했어요.', emoji: '📷', color: Color(0xFFE6EAF1), author: '김민지'),
        ],
      );
}

class _DiaryCard extends StatelessWidget {
  const _DiaryCard({required this.date, required this.title, required this.body, required this.emoji, required this.color, required this.author});
  final String date, title, body, emoji, author;
  final Color color;

  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(22)),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [Expanded(child: Text(date, style: const TextStyle(fontSize: 12, color: forest, fontWeight: FontWeight.w600))), const Icon(Icons.more_horiz, color: Colors.black45)]),
          const SizedBox(height: 12),
          Container(height: 116, width: double.infinity, decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(16)), child: Center(child: Text(emoji, style: const TextStyle(fontSize: 48)))),
          const SizedBox(height: 13),
          Text(title, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w700, color: ink)),
          const SizedBox(height: 6),
          Text(body, style: const TextStyle(height: 1.5, color: Colors.black54)),
          const SizedBox(height: 12),
          Row(children: [const CircleAvatar(radius: 12, backgroundColor: sage, child: Icon(Icons.person, size: 15, color: forest)), const SizedBox(width: 7), Text(author, style: const TextStyle(fontSize: 12, color: Colors.black54)), const Spacer(), const Icon(Icons.favorite_border, size: 18, color: Colors.black45), const SizedBox(width: 5), const Text('좋아요', style: TextStyle(fontSize: 12, color: Colors.black54))]),
        ]),
      );
}

class BirthdayPage extends StatelessWidget {
  const BirthdayPage({super.key});

  @override
  Widget build(BuildContext context) => ListView(
        padding: const EdgeInsets.fromLTRB(22, 18, 22, 28),
        children: [
          const _TopTitle(kicker: '잊지 말아야 할 날', title: '생일 일정'),
          const SizedBox(height: 8),
          const Text('가족의 특별한 날을 함께 축하해요', style: TextStyle(color: Colors.black54)),
          const SizedBox(height: 22),
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(gradient: const LinearGradient(colors: [Color(0xFF557A5F), Color(0xFF365843)]), borderRadius: BorderRadius.circular(24)),
            child: const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('이번 달의 가족 생일', style: TextStyle(color: Colors.white70)),
              SizedBox(height: 8),
              Text('5월', style: TextStyle(color: Colors.white, fontSize: 32, fontWeight: FontWeight.w700)),
              SizedBox(height: 8),
              Row(children: [Icon(Icons.celebration_outlined, color: Color(0xFFF6D98A)), SizedBox(width: 8), Text('축하할 날이 2번 있어요', style: TextStyle(color: Colors.white))]),
            ]),
          ),
          const SizedBox(height: 26),
          const Text('다가오는 생일', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: ink)),
          const SizedBox(height: 12),
          const _BirthdayTile(day: '12', month: '5월', name: '김영수', relation: '할아버지', emoji: '👴', daysLeft: '6일 남았어요'),
          const SizedBox(height: 10),
          const _BirthdayTile(day: '23', month: '5월', name: '김하늘', relation: '나', emoji: '🧑', daysLeft: '17일 남았어요'),
          const SizedBox(height: 10),
          const _BirthdayTile(day: '08', month: '6월', name: '김민준', relation: '아버지', emoji: '👨', daysLeft: '다음 달'),
          const SizedBox(height: 22),
          OutlinedButton.icon(
            onPressed: () => _message(context, '생일 일정 추가 기능을 준비 중이에요.'),
            icon: const Icon(Icons.add),
            label: const Text('생일 추가'),
            style: OutlinedButton.styleFrom(foregroundColor: forest, padding: const EdgeInsets.symmetric(vertical: 14)),
          ),
        ],
      );
}

class _BirthdayTile extends StatelessWidget {
  const _BirthdayTile({required this.day, required this.month, required this.name, required this.relation, required this.emoji, required this.daysLeft});
  final String day, month, name, relation, emoji, daysLeft;

  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(18)),
        child: Row(children: [
          Container(width: 54, height: 58, decoration: BoxDecoration(color: sage, borderRadius: BorderRadius.circular(14)), child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [Text(month, style: const TextStyle(fontSize: 11, color: forest)), Text(day, style: const TextStyle(fontSize: 21, fontWeight: FontWeight.w700, color: ink))]),
          const SizedBox(width: 12),
          CircleAvatar(radius: 22, backgroundColor: const Color(0xFFF3E8D8), child: Text(emoji, style: const TextStyle(fontSize: 22))),
          const SizedBox(width: 11),
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(name, style: const TextStyle(fontWeight: FontWeight.w700, color: ink)), Text(relation, style: const TextStyle(fontSize: 12, color: Colors.black54))])),
          Column(crossAxisAlignment: CrossAxisAlignment.end, children: [const Icon(Icons.notifications_none, size: 18, color: forest), Text(daysLeft, style: const TextStyle(fontSize: 10, color: forest))]),
        ]),
      );
}

class _TopTitle extends StatelessWidget {
  const _TopTitle({required this.kicker, required this.title});
  final String kicker, title;

  @override
  Widget build(BuildContext context) => Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(kicker, style: const TextStyle(color: forest, fontWeight: FontWeight.w600)), const SizedBox(height: 5), Text(title, style: const TextStyle(fontSize: 29, fontWeight: FontWeight.w800, color: ink))]);
}

void _message(BuildContext context, String text) => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text)));
