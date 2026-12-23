import 'dart:async';
import 'dart:math' as math;
import 'package:flutter/material.dart';

void main() {
  runApp(const BaltoApp());
}

class BaltoApp extends StatelessWidget {
  const BaltoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'بالطو - أكاديمية التحاليل الطبية',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF0284C7),
          brightness: Brightness.light,
        ),
        scaffoldBackgroundColor: const Color(0xFFF0F7FF),
        fontFamily: 'Roboto',
      ),
      home: const Directionality(
        textDirection: TextDirection.rtl,
        child: MainShell(),
      ),
    );
  }
}

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _navIndex = 0;
  bool _isPro = false;
  int _completedLessons = 1;
  final String _studentName = 'د. أحمد محمد';
  final String _studentPhone = '01012345678';

  void _unlockPro() {
    setState(() {
      _isPro = true;
    });
  }

  void _completeLesson(int lessonNumber) {
    if (lessonNumber > _completedLessons) {
      setState(() {
        _completedLessons = lessonNumber;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      HomeScreen(
        isPro: _isPro,
        completedLessons: _completedLessons,
        studentName: _studentName,
        onOpenCourse: () => setState(() => _navIndex = 1),
        onOpenActivate: () => setState(() => _navIndex = 2),
      ),
      CourseScreen(
        completedLessons: _completedLessons,
        studentName: _studentName,
        studentPhone: _studentPhone,
        onCompleteLesson: _completeLesson,
      ),
      ActivateScreen(
        isPro: _isPro,
        onUnlockPro: _unlockPro,
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        surfaceTintColor: Colors.transparent,
        title: Row(
          children: [
            Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF0EA5E9), Color(0xFF1D4ED8)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(Icons.medical_services_rounded, color: Colors.white, size: 22),
            ),
            const SizedBox(width: 10),
            const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'بالطو',
                  style: TextStyle(fontWeight: FontWeight.w900, fontSize: 18, color: Color(0xFF0F172A)),
                ),
                Text(
                  'أكاديمية التحاليل الطبية',
                  style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: Color(0xFF0284C7)),
                ),
              ],
            ),
          ],
        ),
        actions: [
          Container(
            margin: const EdgeInsets.only(left: 14),
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            decoration: BoxDecoration(
              color: _isPro ? const Color(0xFFECFDF5) : const Color(0xFFF0F9FF),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: _isPro ? const Color(0xFFA7F3D0) : const Color(0xFFBAE6FD)),
            ),
            child: Text(
              _isPro ? 'مشترك PRO' : 'حساب مجاني',
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.bold,
                color: _isPro ? const Color(0xFF047857) : const Color(0xFF0369A1),
              ),
            ),
          ),
        ],
      ),
      body: Stack(
        children: [
          const Positioned.fill(
            child: CustomPaint(painter: MedicalDoodlePainter()),
          ),
          pages[_navIndex],
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _navIndex,
        backgroundColor: Colors.white,
        indicatorColor: const Color(0xFFE0F2FE),
        onDestinationSelected: (idx) => setState(() => _navIndex = idx),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home_rounded, color: Color(0xFF0284C7)),
            label: 'الرئيسية',
          ),
          NavigationDestination(
            icon: Icon(Icons.menu_book_outlined),
            selectedIcon: Icon(Icons.menu_book_rounded, color: Color(0xFF0284C7)),
            label: 'دروسي',
          ),
          NavigationDestination(
            icon: Icon(Icons.vpn_key_outlined),
            selectedIcon: Icon(Icons.vpn_key_rounded, color: Color(0xFF0284C7)),
            label: 'الاشتراك',
          ),
        ],
      ),
    );
  }
}

class MedicalDoodlePainter extends CustomPainter {
  const MedicalDoodlePainter();

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFF0284C7).withOpacity(0.07)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.6
      ..strokeCap = StrokeCap.round;

    const step = 130.0;
    for (double y = 20; y < size.height; y += step) {
      for (double x = 20; x < size.width; x += step) {
        // Test tube
        canvas.drawRRect(
          RRect.fromRectAndRadius(Rect.fromLTWH(x, y, 12, 30), const Radius.circular(6)),
          paint,
        );
        canvas.drawLine(Offset(x - 3, y), Offset(x + 15, y), paint);

        // Syringe
        final sx = x + 65;
        final sy = y + 25;
        canvas.drawRect(Rect.fromLTWH(sx, sy, 8, 22), paint);
        canvas.drawLine(Offset(sx + 4, sy - 8), Offset(sx + 4, sy), paint);
        canvas.drawLine(Offset(sx + 4, sy + 22), Offset(sx + 4, sy + 32), paint);

        // Microscope / Cell circle
        canvas.drawCircle(Offset(x + 35, y + 75), 9, paint);
        canvas.drawCircle(Offset(x + 35, y + 75), 3, paint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class HomeScreen extends StatelessWidget {
  final bool isPro;
  final int completedLessons;
  final String studentName;
  final VoidCallback onOpenCourse;
  final VoidCallback onOpenActivate;

  const HomeScreen({
    super.key,
    required this.isPro,
    required this.completedLessons,
    required this.studentName,
    required this.onOpenCourse,
    required this.onOpenActivate,
  });

  @override
  Widget build(BuildContext context) {
    final progress = (completedLessons / 4).clamp(0.0, 1.0);
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFF0284C7), Color(0xFF1D4ED8)],
              begin: Alignment.topRight,
              end: Alignment.bottomLeft,
            ),
            borderRadius: BorderRadius.circular(24),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFF0284C7).withOpacity(0.28),
                blurRadius: 18,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Text('المستوى الأول', style: TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.bold)),
                    ),
                    const SizedBox(height: 8),
                    Text('أهلاً $studentName', style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 4),
                    Text('أكملت $completedLessons من 4 محاضرات أساسية', style: const TextStyle(color: Color(0xFFE0F2FE), fontSize: 12)),
                  ],
                ),
              ),
              SizedBox(
                width: 66,
                height: 66,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    CircularProgressIndicator(
                      value: progress,
                      strokeWidth: 6,
                      backgroundColor: Colors.white.withOpacity(0.25),
                      valueColor: const AlwaysStoppedAnimation<Color>(Colors.white),
                    ),
                    Text('${(progress * 100).round()}%', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 13)),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        const Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('المسارات التعليمية', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w800, color: Color(0xFF0F172A))),
            Text('3 كورسات', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Color(0xFF0284C7))),
          ],
        ),
        const SizedBox(height: 12),
        _CourseCard(
          title: '1. أساسيات صورة الدم (CBC)',
          subtitle: '4 محاضرات فيديو • 2 امتحان',
          badgeText: 'متاح مجاناً',
          badgeColor: const Color(0xFF047857),
          badgeBg: const Color(0xFFD1FAE5),
          icon: Icons.bloodtype_rounded,
          iconColor: const Color(0xFFE11D48),
          locked: false,
          progress: progress,
          onTap: onOpenCourse,
        ),
        const SizedBox(height: 12),
        _CourseCard(
          title: '2. وظائف الكبد والكلى',
          subtitle: '6 محاضرات فيديو • 3 امتحانات',
          badgeText: isPro ? 'مفتوح الآن' : 'مقفول • اشتراك',
          badgeColor: isPro ? const Color(0xFF047857) : const Color(0xFFB45309),
          badgeBg: isPro ? const Color(0xFFD1FAE5) : const Color(0xFFFEF3C7),
          icon: Icons.science_rounded,
          iconColor: const Color(0xFF0284C7),
          locked: !isPro,
          progress: isPro ? 0.1 : 0.0,
          onTap: isPro ? onOpenCourse : onOpenActivate,
        ),
        const SizedBox(height: 12),
        _CourseCard(
          title: '3. الهرمونات والميكروبيولوجي',
          subtitle: '8 محاضرات فيديو • 4 امتحانات',
          badgeText: isPro ? 'مفتوح الآن' : 'مقفول • اشتراك',
          badgeColor: isPro ? const Color(0xFF047857) : const Color(0xFFB45309),
          badgeBg: isPro ? const Color(0xFFD1FAE5) : const Color(0xFFFEF3C7),
          icon: Icons.biotech_rounded,
          iconColor: const Color(0xFF4F46E5),
          locked: !isPro,
          progress: 0.0,
          onTap: isPro ? onOpenCourse : onOpenActivate,
        ),
      ],
    );
  }
}

class _CourseCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final String badgeText;
  final Color badgeColor;
  final Color badgeBg;
  final IconData icon;
  final Color iconColor;
  final bool locked;
  final double progress;
  final VoidCallback onTap;

  const _CourseCard({
    required this.title,
    required this.subtitle,
    required this.badgeText,
    required this.badgeColor,
    required this.badgeBg,
    required this.icon,
    required this.iconColor,
    required this.locked,
    required this.progress,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(22),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.95),
          borderRadius: BorderRadius.circular(22),
          border: Border.all(color: locked ? const Color(0xFFE2E8F0) : const Color(0xFFBAE6FD)),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF0284C7).withOpacity(0.06),
              blurRadius: 14,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          children: [
            Row(
              children: [
                Container(
                  width: 54,
                  height: 54,
                  decoration: BoxDecoration(
                    color: iconColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Icon(icon, color: iconColor, size: 28),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                            decoration: BoxDecoration(color: badgeBg, borderRadius: BorderRadius.circular(20)),
                            child: Text(badgeText, style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: badgeColor)),
                          ),
                          Icon(locked ? Icons.lock_rounded : Icons.arrow_forward_ios_rounded, size: 16, color: const Color(0xFF64748B)),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Text(title, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 14, color: Color(0xFF0F172A))),
                      Text(subtitle, style: const TextStyle(fontSize: 12, color: Color(0xFF64748B))),
                    ],
                  ),
                ),
              ],
            ),
            if (!locked) ...[
              const SizedBox(height: 12),
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: LinearProgressIndicator(
                  value: progress,
                  minHeight: 6,
                  backgroundColor: const Color(0xFFF1F5F9),
                  valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFF0284C7)),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class CourseScreen extends StatelessWidget {
  final int completedLessons;
  final String studentName;
  final String studentPhone;
  final ValueChanged<int> onCompleteLesson;

  const CourseScreen({
    super.key,
    required this.completedLessons,
    required this.studentName,
    required this.studentPhone,
    required this.onCompleteLesson,
  });

  @override
  Widget build(BuildContext context) {
    final lessons = [
      ('الدرس 1: مكونات الدم', 'فيديو 10 د • تم الاجتياز', 1),
      ('الدرس 2: الهيموجلوبين والأنيميا', 'فيديو 12 د • امتحان متاح', 2),
      ('الدرس 3: كرات الدم البيضاء (WBCs)', 'يفتح بعد امتحان الدرس 2', 3),
    ];

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: const Color(0xFFBAE6FD)),
          ),
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('أساسيات صورة الدم (CBC)', style: TextStyle(fontWeight: FontWeight.w800, fontSize: 16)),
              SizedBox(height: 4),
              Text('شاهد المحاضرة ثم اجتز الامتحان لفتح الدرس التالي', style: TextStyle(fontSize: 12, color: Color(0xFF64748B))),
            ],
          ),
        ),
        const SizedBox(height: 14),
        for (final item in lessons) ...[
          _LessonTile(
            title: item.$1,
            subtitle: item.$2,
            isDone: item.$3 <= completedLessons,
            isUnlocked: item.$3 <= completedLessons + 1,
            onTap: () {
              if (item.$3 <= completedLessons + 1) {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => Directionality(
                      textDirection: TextDirection.rtl,
                      child: LectureScreen(
                        title: item.$1,
                        studentName: studentName,
                        studentPhone: studentPhone,
                        onPassQuiz: () => onCompleteLesson(item.$3),
                      ),
                    ),
                  ),
                );
              }
            },
          ),
          const SizedBox(height: 10),
        ],
      ],
    );
  }
}

class _LessonTile extends StatelessWidget {
  final String title;
  final String subtitle;
  final bool isDone;
  final bool isUnlocked;
  final VoidCallback onTap;

  const _LessonTile({
    required this.title,
    required this.subtitle,
    required this.isDone,
    required this.isUnlocked,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: isUnlocked ? onTap : null,
      borderRadius: BorderRadius.circular(18),
      child: Opacity(
        opacity: isUnlocked ? 1.0 : 0.6,
        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: isDone ? const Color(0xFFA7F3D0) : const Color(0xFFBAE6FD)),
          ),
          child: Row(
            children: [
              Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  color: isDone
                      ? const Color(0xFFD1FAE5)
                      : (isUnlocked ? const Color(0xFF0284C7) : const Color(0xFFF1F5F9)),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  isDone ? Icons.check_rounded : (isUnlocked ? Icons.play_arrow_rounded : Icons.lock_rounded),
                  color: isDone ? const Color(0xFF047857) : (isUnlocked ? Colors.white : const Color(0xFF94A3B8)),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                    Text(subtitle, style: const TextStyle(fontSize: 12, color: Color(0xFF64748B))),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class LectureScreen extends StatefulWidget {
  final String title;
  final String studentName;
  final String studentPhone;
  final VoidCallback onPassQuiz;

  const LectureScreen({
    super.key,
    required this.title,
    required this.studentName,
    required this.studentPhone,
    required this.onPassQuiz,
  });

  @override
  State<LectureScreen> createState() => _LectureScreenState();
}

class _LectureScreenState extends State<LectureScreen> {
  Timer? _timer;
  double _top = 20;
  double _left = 20;
  final _rng = math.Random();

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 3), (_) {
      if (!mounted) return;
      setState(() {
        _top = 15 + _rng.nextDouble() * 130;
        _left = 15 + _rng.nextDouble() * 140;
      });
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
        actions: const [
          Padding(
            padding: EdgeInsets.only(left: 12),
            child: Chip(
              label: Text('منع التصوير مفعل', style: TextStyle(fontSize: 10, color: Color(0xFFBE123C), fontWeight: FontWeight.bold)),
              backgroundColor: Color(0xFFFFE4E6),
              side: BorderSide.none,
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            height: 210,
            decoration: BoxDecoration(
              gradient: const LinearGradient(colors: [Color(0xFF0F172A), Color(0xFF0C4A6E)]),
              borderRadius: BorderRadius.circular(22),
            ),
            child: Stack(
              children: [
                const Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.play_circle_fill_rounded, color: Colors.white, size: 54),
                      SizedBox(height: 8),
                      Text('مشغل المحاضرة المحمي', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                    ],
                  ),
                ),
                AnimatedPositioned(
                  duration: const Duration(seconds: 2),
                  top: _top,
                  left: _left,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.18),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(
                      '${widget.studentName} • ${widget.studentPhone}',
                      style: TextStyle(color: Colors.white.withOpacity(0.85), fontSize: 11, fontFamily: 'monospace'),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: const Color(0xFFBAE6FD)),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('ملخص المحاضرة:', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                SizedBox(height: 8),
                Text('• MCV الطبيعي من 80 إلى 100 fL.\n• أقل من 80 = Microcytic Anemia (نقص الحديد).\n• أكبر من 100 = Macrocytic Anemia (نقص B12).', style: TextStyle(fontSize: 13, height: 1.6)),
              ],
            ),
          ),
          const SizedBox(height: 18),
          FilledButton.icon(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => Directionality(
                    textDirection: TextDirection.rtl,
                    child: QuizScreen(onPass: widget.onPassQuiz),
                  ),
                ),
              );
            },
            style: FilledButton.styleFrom(
              backgroundColor: const Color(0xFF0284C7),
              padding: const EdgeInsets.symmetric(vertical: 14),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            ),
            icon: const Icon(Icons.quiz_rounded),
            label: const Text('دخول امتحان المحاضرة', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
          ),
        ],
      ),
    );
  }
}

class QuizScreen extends StatefulWidget {
  final VoidCallback onPass;
  const QuizScreen({super.key, required this.onPass});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  int? _selected;
  final int _correctIndex = 1;

  @override
  Widget build(BuildContext context) {
    final options = [
      'أ) Macrocytic Anemia (نقص B12)',
      'ب) Microcytic Anemia (نقص الحديد)',
      'ج) Normocytic Anemia (نزيف حاد)',
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('امتحان المحاضرة', style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold))),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: const Color(0xFFBAE6FD)),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('حالة سريرية:', style: TextStyle(color: Color(0xFF0284C7), fontWeight: FontWeight.bold, fontSize: 12)),
                  SizedBox(height: 6),
                  Text('مريض نتيجة تحليله:\nHb = 9.2 g/dL  |  MCV = 68 fL\nما هو التصنيف الأقرب؟', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15, height: 1.5)),
                ],
              ),
            ),
            const SizedBox(height: 16),
            for (int i = 0; i < options.length; i++) ...[
              InkWell(
                onTap: _selected == null
                    ? () {
                        setState(() => _selected = i);
                        if (i == _correctIndex) widget.onPass();
                      }
                    : null,
                child: Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: _selected == i
                        ? (i == _correctIndex ? const Color(0xFFD1FAE5) : const Color(0xFFFFE4E6))
                        : Colors.white,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                      color: _selected == i
                          ? (i == _correctIndex ? const Color(0xFF10B981) : const Color(0xFFF43F5E))
                          : const Color(0xFFE2E8F0),
                    ),
                  ),
                  child: Text(options[i], style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                ),
              ),
              const SizedBox(height: 10),
            ],
            if (_selected != null) ...[
              const SizedBox(height: 10),
              Text(
                _selected == _correctIndex ? '🎉 إجابة صحيحة! تم فتح الدرس التالي.' : '❌ إجابة غير صحيحة، MCV أقل من 80 يعني Microcytic.',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: _selected == _correctIndex ? const Color(0xFF047857) : const Color(0xFFBE123C),
                ),
              ),
              const SizedBox(height: 12),
              FilledButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('رجوع للمحاضرة'),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class ActivateScreen extends StatefulWidget {
  final bool isPro;
  final VoidCallback onUnlockPro;
  const ActivateScreen({super.key, required this.isPro, required this.onUnlockPro});

  @override
  State<ActivateScreen> createState() => _ActivateScreenState();
}

class _ActivateScreenState extends State<ActivateScreen> {
  final _ctrl = TextEditingController();
  String? _msg;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(22),
            border: Border.all(color: const Color(0xFFBAE6FD)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text('تفعيل الاشتراك بالكود', style: TextStyle(fontWeight: FontWeight.w800, fontSize: 16)),
              const SizedBox(height: 6),
              const Text('أدخل كود التفعيل لفتح جميع الكورسات. (للتجربة: BALTO-2026)', style: TextStyle(fontSize: 12, color: Color(0xFF64748B))),
              const SizedBox(height: 12),
              TextField(
                controller: _ctrl,
                decoration: InputDecoration(
                  hintText: 'BALTO-2026',
                  filled: true,
                  fillColor: const Color(0xFFF8FAFC),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
                ),
              ),
              const SizedBox(height: 12),
              FilledButton(
                onPressed: () {
                  if (_ctrl.text.trim().toUpperCase() == 'BALTO-2026') {
                    widget.onUnlockPro();
                    setState(() => _msg = '✅ تم التفعيل بنجاح! كل الكورسات مفتوحة الآن.');
                  } else {
                    setState(() => _msg = '❌ الكود غير صحيح.');
                  }
                },
                style: FilledButton.styleFrom(
                  backgroundColor: const Color(0xFF0284C7),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                ),
                child: const Text('تفعيل الآن', style: TextStyle(fontWeight: FontWeight.bold)),
              ),
              if (_msg != null) ...[
                const SizedBox(height: 10),
                Text(_msg!, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
              ],
            ],
          ),
        ),
      ],
    );
  }
}
