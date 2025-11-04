import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            _buildTopBar(),
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 16),
                    _buildTodayProblemCard(),
                    const SizedBox(height: 24),
                    _buildFilterChips(),
                    const SizedBox(height: 16),
                    _buildSearchBar(),
                    const SizedBox(height: 24),
                    _buildRankingSection(),
                    const SizedBox(height: 100),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: const Color(0xFFFFC107),
        elevation: 6,
        child: const Icon(Icons.school, color: Colors.white, size: 32),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: _buildBottomNavBar(),
    );
  }

  Widget _buildTopBar() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          IconButton(
            icon: const Icon(Icons.grid_view_rounded, size: 24),
            onPressed: () {},
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(),
          ),
          // 알록달록 로고 - SVG 이미지
          SvgPicture.asset(
            'assets/images/logo.svg',
            height: 41,
            fit: BoxFit.contain,
          ),
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: const Color(0xFF64B5F6),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.person, color: Colors.white, size: 24),
          ),
        ],
      ),
    );
  }

  Widget _buildColoredText(String text, Color color) {
    return Text(
      text,
      style: TextStyle(
        fontSize: 24,
        fontWeight: FontWeight.w900,
        color: color,
        fontFamily: 'Arial',
        shadows: [
          Shadow(
            offset: const Offset(0, 1),
            blurRadius: 2,
            color: Colors.black.withValues(alpha: 0.1),
          ),
        ],
      ),
    );
  }

  Widget _buildTodayProblemCard() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 34),
      height: 167,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF77ABF3), Color(0xFFA9CBFF)],
          begin: Alignment.bottomRight,
          end: Alignment.topLeft,
        ),
        borderRadius: BorderRadius.circular(30),
      ),
      child: Stack(
        children: [
          const Positioned(
            left: 20,
            top: 30,
            child: Text(
              '오늘의\n문제',
              style: TextStyle(
                fontSize: 36,
                fontWeight: FontWeight.bold,
                color: Colors.white,
                height: 1.04,
              ),
            ),
          ),
          // 수학 기호들을 우측에 배치 (일러스트 대신)
          Positioned(
            right: 40,
            top: 20,
            child: Text(
              'Σ 5',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.w600,
                color: Colors.grey[700],
              ),
            ),
          ),
          Positioned(
            right: 130,
            top: 30,
            child: Text(
              'Λ',
              style: TextStyle(
                fontSize: 36,
                fontWeight: FontWeight.bold,
                color: Colors.red[300],
              ),
            ),
          ),
          Positioned(
            right: 60,
            top: 55,
            child: Text(
              '+',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.grey[700],
              ),
            ),
          ),
          Positioned(
            right: 110,
            bottom: 35,
            child: Text(
              '√',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Colors.grey[600],
              ),
            ),
          ),
          Positioned(
            right: 40,
            bottom: 25,
            child: Text(
              'x²',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w600,
                color: Colors.grey[600],
              ),
            ),
          ),
          Positioned(
            right: 90,
            top: 70,
            child: Text(
              '4',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.grey[800],
              ),
            ),
          ),
          Positioned(
            right: 60,
            bottom: 60,
            child: Text(
              'π',
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: Colors.grey[700],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterChips() {
    final filters = ['도형', '방정식', '함수', '루트계산', '계산법'];
    return SizedBox(
      height: 40,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 46),
        itemCount: filters.length,
        itemBuilder: (context, index) {
          return Container(
            margin: const EdgeInsets.only(right: 8),
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
            decoration: BoxDecoration(
              color: const Color(0xFFF4F4F4),
              borderRadius: BorderRadius.circular(11),
            ),
            child: Center(
              child: Text(
                filters[index],
                style: const TextStyle(
                  color: Color(0xFF5F5F5F),
                  fontWeight: FontWeight.w400,
                  fontSize: 14,
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildSearchBar() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 37),
      height: 44,
      padding: const EdgeInsets.symmetric(horizontal: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFDFDFDF)),
      ),
      child: Row(
        children: [
          Icon(Icons.search, color: Colors.grey[400], size: 20),
          const SizedBox(width: 12),
          const Text(
            '검색어를 입력하세요.',
            style: TextStyle(
              color: Color(0xFF9A9A9A),
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRankingSection() {
    // 더미 데이터 - 나중에 DB에서 가져올 예정
    final List<Map<String, dynamic>> rankings = [
      {'name': '황윤정', 'count': '8개', 'avatarColor': const Color(0xFFEFB8C8)},
      {'name': '김서영', 'count': '6개', 'avatarColor': const Color(0xFFEF8375)},
      {'name': '김영훈', 'count': '4개', 'avatarColor': const Color(0xFF82E2FF)},
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 39, right: 39, bottom: 4),
          child: Row(
            children: [
              Container(
                width: 1,
                height: 22,
                color: Colors.black,
              ),
              const SizedBox(width: 6),
              const Text(
                '오늘의 랭킹 : 수학 문제를 많이 푼 학생',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: Colors.black,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        SizedBox(
          height: 196,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.only(left: 34, right: 34),
            itemCount: rankings.length,
            itemBuilder: (context, index) {
              return _buildRankingCard(
                rankings[index]['name'],
                rankings[index]['count'],
                rankings[index]['avatarColor'],
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildRankingCard(String name, String count, Color avatarColor) {
    return Container(
      width: 150,
      height: 195,
      margin: const EdgeInsets.only(right: 15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF7281DF).withValues(alpha: 0.12),
            blurRadius: 17,
            offset: const Offset(0, 17),
          ),
          BoxShadow(
            color: const Color(0xFF7281DF).withValues(alpha: 0.08),
            blurRadius: 22.204,
            offset: const Offset(0, 3.844),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 115,
            height: 115,
            decoration: BoxDecoration(
              color: avatarColor.withValues(alpha: 0.16),
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Icon(
                Icons.person,
                size: 60,
                color: avatarColor,
              ),
            ),
          ),
          const SizedBox(height: 12),
          Text(
            name,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            count,
            style: const TextStyle(
              fontSize: 14,
              color: Color(0xFF5F5F5F),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomNavBar() {
    return BottomAppBar(
      color: Colors.white,
      shape: const CircularNotchedRectangle(),
      notchMargin: 12,
      elevation: 8,
      child: SizedBox(
        height: 60,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _buildNavItem(Icons.home, 0),
            _buildNavItem(Icons.chat_bubble_outline, 1),
            const SizedBox(width: 60),
            _buildNavItem(Icons.sports_esports_outlined, 3),
            _buildNavItem(Icons.person_outline, 4),
          ],
        ),
      ),
    );
  }

  Widget _buildNavItem(IconData icon, int index) {
    final isSelected = _selectedIndex == index;
    return IconButton(
      icon: Icon(
        icon,
        color: isSelected ? const Color(0xFF006DFF) : Colors.grey[400],
        size: 28,
      ),
      onPressed: () {
        setState(() {
          _selectedIndex = index;
        });
      },
    );
  }
}
