import 'package:flutter/material.dart';

void main() => runApp(const CinemoraApp());

const ink = Color(0xFF090B10);
const panel = Color(0xFF141923);
const gold = Color(0xFFE5B85C);
const muted = Color(0xFF9AA3B2);

class Film {
  final String title, year, genre, description, poster, rating, kind;
  const Film(this.title, this.year, this.genre, this.description, this.poster,
      this.rating, this.kind);
}

const films = <Film>[
  Film('سایه‌های شهر', '۲۰۲۵', 'جنایی', 'یک کارآگاه در شهری که هیچ‌کس حقیقت را نمی‌گوید، سرنخی غیرمنتظره پیدا می‌کند.', 'https://images.unsplash.com/photo-1489599849927-2ee91cede3ba?w=700', '۸٫۷', 'فیلم'),
  Film('آخرین مدار', '۲۰۲۴', 'علمی‌تخیلی', 'گروهی از فضانوردان برای نجات زمین باید تصمیمی دشوار بگیرند.', 'https://images.unsplash.com/photo-1446776811953-b23d57bd21aa?w=700', '۸٫۴', 'فیلم'),
  Film('شب بی‌پایان', '۲۰۲۵', 'معمایی', 'ناپدیدشدن یک خبرنگار، رازهای قدیمی یک خانواده را آشکار می‌کند.', 'https://images.unsplash.com/photo-1519608487953-e999c86e7455?w=700', '۹٫۱', 'سریال'),
  Film('خط قرمز', '۲۰۲۳', 'هیجان‌انگیز', 'یک تصمیم چندثانیه‌ای مسیر زندگی چند نفر را تغییر می‌دهد.', 'https://images.unsplash.com/photo-1518709268805-4e9042af9f23?w=700', '۷٫۹', 'فیلم'),
  Film('اقیانوس خاموش', '۲۰۲۴', 'درام', 'بازگشت به زادگاه، فرصتی برای روبه‌روشدن با گذشته است.', 'https://images.unsplash.com/photo-1500375592092-40eb2168fd21?w=700', '۸٫۲', 'سریال'),
  Film('اتاق شماره ۹', '۲۰۲۵', 'ترسناک', 'مهمانان یک هتل متروکه متوجه می‌شوند هیچ‌کس تصادفی آنجا نیست.', 'https://images.unsplash.com/photo-1509248961158-e54f6934749c?w=700', '۸٫۰', 'فیلم'),
];

class CinemoraApp extends StatelessWidget {
  const CinemoraApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    title: 'CINEMORA',
    theme: ThemeData.dark(useMaterial3: true).copyWith(
      scaffoldBackgroundColor: ink,
      colorScheme: const ColorScheme.dark(primary: gold, surface: panel),
      textTheme: ThemeData.dark().textTheme.apply(fontFamily: 'Roboto'),
    ),
    home: const Directionality(textDirection: TextDirection.rtl, child: HomePage()),
  );
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int tab = 0;
  String genre = 'همه';
  String query = '';
  final Set<String> saved = {};
  final genres = const ['همه','جنایی','معمایی','هیجان‌انگیز','علمی‌تخیلی','درام','ترسناک'];
  List<Film> get visible => films.where((f) =>
    (genre == 'همه' || f.genre == genre) &&
    ('${f.title} ${f.genre} ${f.kind}'.contains(query))).toList();

  @override
  Widget build(BuildContext context) {
    final isSaved = tab == 1;
    return Scaffold(
      body: SafeArea(child: CustomScrollView(slivers: [
        SliverToBoxAdapter(child: _header()),
        if (tab == 0) ...[
          SliverToBoxAdapter(child: _hero()),
          SliverToBoxAdapter(child: _sectionTitle('پیشنهاد ویژه سینمورا', 'انتخاب سردبیر')),
          SliverToBoxAdapter(child: _horizontal(films.take(4).toList())),
          SliverToBoxAdapter(child: _sectionTitle('براساس حال‌وهوای تو', 'ژانرها')),
          SliverToBoxAdapter(child: _genres()),
          SliverToBoxAdapter(child: _sectionTitle('محبوب‌های این هفته', 'بیشتر ببین')),
          _grid(visible),
        ] else if (isSaved) ...[
          SliverToBoxAdapter(child: _sectionTitle('فهرست تماشای من', '${saved.length} عنوان')),
          _grid(films.where((f) => saved.contains(f.title)).toList()),
        ] else if (tab == 2) ...[
          SliverToBoxAdapter(child: _sectionTitle('جست‌وجوی فیلم و سریال', 'کشف کن')),
          SliverToBoxAdapter(child: _search()),
          SliverToBoxAdapter(child: _genres()),
          _grid(visible),
        ] else ...[
          SliverToBoxAdapter(child: _account()),
        ],
        const SliverToBoxAdapter(child: SizedBox(height: 28)),
      ])),
      bottomNavigationBar: NavigationBar(
        backgroundColor: panel, indicatorColor: gold.withOpacity(.16),
        selectedIndex: tab,
        onDestinationSelected: (v) => setState(() => tab = v),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home), label: 'خانه'),
          NavigationDestination(icon: Icon(Icons.bookmark_border), selectedIcon: Icon(Icons.bookmark), label: 'لیست من'),
          NavigationDestination(icon: Icon(Icons.search), label: 'جست‌وجو'),
          NavigationDestination(icon: Icon(Icons.person_outline), label: 'حساب من'),
        ],
      ),
    );
  }

  Widget _account() => Padding(
    padding: const EdgeInsets.symmetric(horizontal: 18),
    child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      const SizedBox(height: 18),
      Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(color: panel, borderRadius: BorderRadius.circular(20)),
        child: const Row(children: [
          CircleAvatar(radius: 28, backgroundColor: gold, child: Icon(Icons.person, color: ink, size: 30)),
          SizedBox(width: 14),
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('خوش آمدی به سینمورا', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            SizedBox(height: 5),
            Text('برای ذخیره سلیقه و همگام‌سازی فهرستت وارد حساب شو', style: TextStyle(color: muted, fontSize: 11, height: 1.6)),
          ])),
        ]),
      ),
      const SizedBox(height: 14),
      Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(18),
          gradient: const LinearGradient(colors: [Color(0xFF49371D), Color(0xFF201B15)])),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const Row(children: [Icon(Icons.workspace_premium, color: gold), SizedBox(width: 8),
            Text('سینمورا پلاس', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16))]),
          const SizedBox(height: 8),
          const Text('تجربه‌ای بدون تبلیغ، پیشنهادهای دقیق‌تر و امکانات اختصاصی؛ اشتراک پس از راه‌اندازی پرداخت فعال می‌شود.',
            style: TextStyle(color: Colors.white70, fontSize: 12, height: 1.7)),
          const SizedBox(height: 12),
          OutlinedButton(onPressed: () => _message('بخش اشتراک پس از اتصال درگاه پرداخت فعال می‌شود.'),
            child: const Text('آشنایی با اشتراک')),
        ]),
      ),
      const SizedBox(height: 14),
      _accountTile(Icons.bookmarks_outlined, 'فهرست تماشای من', 'عنوان‌های ذخیره‌شده', () => setState(() => tab = 1)),
      _accountTile(Icons.tune, 'تنظیم سلیقه تماشا', 'انتخاب ژانرهای مورد علاقه', () => _message('تنظیم سلیقه در مرحله پیشنهاد هوشمند اضافه می‌شود.')),
      _accountTile(Icons.notifications_none, 'اعلان‌ها', 'خبر انتشار و پیشنهادهای تازه', () => _message('اعلان‌ها هنوز فعال نشده‌اند.')),
      _accountTile(Icons.privacy_tip_outlined, 'حریم خصوصی', 'مدیریت داده‌ها و حساب کاربری', () => _message('تنظیمات حریم خصوصی در نسخه اتصال حساب فعال می‌شود.')),
      const SizedBox(height: 16),
      const Center(child: Text('CINEMORA  •  نسخه آزمایشی ۰.۱.۰', style: TextStyle(color: muted, fontSize: 10))),
      const SizedBox(height: 24),
    ]),
  );

  Widget _accountTile(IconData icon, String title, String subtitle, VoidCallback onTap) =>
    Card(color: panel, elevation: 0, margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(leading: Icon(icon, color: gold),
        title: Text(title, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600)),
        subtitle: Text(subtitle, style: const TextStyle(color: muted, fontSize: 10)),
        trailing: const Icon(Icons.chevron_left, color: muted), onTap: onTap));

  Widget _header() => Padding(
    padding: const EdgeInsets.fromLTRB(18, 18, 18, 14),
    child: Row(children: [
      Container(width: 42, height: 42, decoration: BoxDecoration(color: gold, borderRadius: BorderRadius.circular(13)),
        child: const Icon(Icons.local_movies_rounded, color: ink, size: 25)),
      const SizedBox(width: 10),
      const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text('CINEMORA', style: TextStyle(letterSpacing: 2.2, fontWeight: FontWeight.w900, fontSize: 17)),
        Text('هر شب، یک انتخاب بهتر', style: TextStyle(color: muted, fontSize: 10)),
      ]),
      const Spacer(),
      IconButton(onPressed: () => setState(() => tab = 2), icon: const Icon(Icons.search, color: gold)),
      IconButton(onPressed: () => _message('اعلان‌ها در نسخه بعدی فعال می‌شوند.'), icon: const Icon(Icons.notifications_none)),
    ]),
  );

  Widget _hero() => Padding(
    padding: const EdgeInsets.symmetric(horizontal: 16),
    child: Container(height: 205, decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(22),
      gradient: const LinearGradient(begin: Alignment.topRight, end: Alignment.bottomLeft, colors: [Color(0xFF344154), Color(0xFF111722), Color(0xFF5A4020)]),
    ), child: Stack(children: [
      Positioned(left: 14, top: 14, child: Icon(Icons.movie_filter_outlined, size: 105, color: Colors.white.withOpacity(.09))),
      Padding(padding: const EdgeInsets.all(20), child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisAlignment: MainAxisAlignment.end, children: [
        const Text('شب فیلمه!', style: TextStyle(color: gold, fontWeight: FontWeight.bold)),
        const SizedBox(height: 7),
        const Text('فیلم بعدی‌ات را هوشمندانه انتخاب کن', style: TextStyle(fontSize: 23, height: 1.4, fontWeight: FontWeight.w900)),
        const SizedBox(height: 12),
        FilledButton.icon(onPressed: () => setState(() => tab = 2), icon: const Icon(Icons.auto_awesome, size: 17), label: const Text('پیشنهاد فیلم'), style: FilledButton.styleFrom(backgroundColor: gold, foregroundColor: ink)),
      ])),
    ])),
  );

  Widget _sectionTitle(String title, String action) => Padding(
    padding: const EdgeInsets.fromLTRB(18, 24, 18, 12),
    child: Row(children: [Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)), const Spacer(), Text(action, style: const TextStyle(color: gold, fontSize: 11))]),
  );

  Widget _horizontal(List<Film> items) => SizedBox(height: 205, child: ListView.separated(
    padding: const EdgeInsets.symmetric(horizontal: 16), scrollDirection: Axis.horizontal,
    itemCount: items.length, separatorBuilder: (_, __) => const SizedBox(width: 12),
    itemBuilder: (_, i) => SizedBox(width: 126, child: _poster(items[i])),
  ));

  Widget _genres() => SizedBox(height: 43, child: ListView.separated(
    padding: const EdgeInsets.symmetric(horizontal: 16), scrollDirection: Axis.horizontal,
    itemCount: genres.length, separatorBuilder: (_, __) => const SizedBox(width: 8),
    itemBuilder: (_, i) => ChoiceChip(label: Text(genres[i]), selected: genre == genres[i],
      onSelected: (_) => setState(() => genre = genres[i]),
      selectedColor: gold, backgroundColor: panel, labelStyle: TextStyle(color: genre == genres[i] ? ink : Colors.white, fontSize: 12))),
  );

  Widget _search() => Padding(padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
    child: TextField(onChanged: (v) => setState(() => query = v), decoration: InputDecoration(
      hintText: 'نام فیلم، ژانر یا حال‌وهوای دلخواه...',
      prefixIcon: const Icon(Icons.search, color: gold),
      filled: true, fillColor: panel, border: OutlineInputBorder(borderRadius: BorderRadius.circular(15), borderSide: BorderSide.none),
    )),
  );

  Widget _grid(List<Film> items) {
    if (items.isEmpty) {
      return SliverToBoxAdapter(child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 42),
        child: Column(children: [
          const Icon(Icons.movie_filter_outlined, size: 42, color: muted),
          const SizedBox(height: 12),
          Text(tab == 1 ? 'هنوز عنوانی به فهرستت اضافه نکرده‌ای' : 'نتیجه‌ای پیدا نشد',
            textAlign: TextAlign.center, style: const TextStyle(color: muted, fontSize: 13)),
          const SizedBox(height: 12),
          OutlinedButton(onPressed: () => setState(() { tab = 2; query = ''; genre = 'همه'; }),
            child: const Text('کشف فیلم‌ها')),
        ]),
      ));
    }
    return SliverPadding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      sliver: SliverGrid(delegate: SliverChildBuilderDelegate(
        (context, i) => _poster(items[i]), childCount: items.length),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 3, mainAxisSpacing: 14, crossAxisSpacing: 11, childAspectRatio: .57)),
    );
  }

  Widget _poster(Film f) => GestureDetector(onTap: () => _details(f), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
    Expanded(child: Stack(fit: StackFit.expand, children: [
      ClipRRect(borderRadius: BorderRadius.circular(13), child: Image.network(f.poster, fit: BoxFit.cover,
        errorBuilder: (_, __, ___) => Container(color: panel, child: const Icon(Icons.movie, color: muted, size: 34)))),
      Positioned(right: 6, top: 6, child: Container(padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3), decoration: BoxDecoration(color: ink.withOpacity(.8), borderRadius: BorderRadius.circular(6)), child: Text('★ ${f.rating}', style: const TextStyle(color: gold, fontSize: 10)))),
      Positioned(left: 3, top: 2, child: IconButton(onPressed: () => setState(() => saved.contains(f.title) ? saved.remove(f.title) : saved.add(f.title)),
        icon: Icon(saved.contains(f.title) ? Icons.bookmark : Icons.bookmark_border, color: gold, size: 20))),
    ])),
    const SizedBox(height: 7),
    Text(f.title, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
    Text('${f.year}  •  ${f.genre}', maxLines: 1, style: const TextStyle(color: muted, fontSize: 10)),
  ]));

  void _details(Film f) => showModalBottomSheet(context: context, isScrollControlled: true, backgroundColor: panel,
    builder: (_) => Directionality(textDirection: TextDirection.rtl, child: Padding(padding: const EdgeInsets.all(20), child: Column(
      mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
        ClipRRect(borderRadius: BorderRadius.circular(16), child: SizedBox(height: 180, width: double.infinity, child: Image.network(f.poster, fit: BoxFit.cover, errorBuilder: (_, __, ___) => const ColoredBox(color: ink)))),
        const SizedBox(height: 16),
        Text(f.title, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
        const SizedBox(height: 6),
        Text('${f.kind}  •  ${f.year}  •  ${f.genre}  •  ★ ${f.rating}', style: const TextStyle(color: gold)),
        const SizedBox(height: 12),
        Text(f.description, style: const TextStyle(color: muted, height: 1.8)),
        const SizedBox(height: 18),
        Row(children: [
          Expanded(child: FilledButton.icon(onPressed: () { setState(() => saved.add(f.title)); Navigator.pop(context); }, icon: const Icon(Icons.bookmark_add), label: const Text('افزودن به لیست من'), style: FilledButton.styleFrom(backgroundColor: gold, foregroundColor: ink))),
          const SizedBox(width: 10),
          OutlinedButton(onPressed: () { Navigator.pop(context); _message('پخش آنلاین پس از اتصال تأمین‌کننده دارای مجوز فعال می‌شود.'); }, child: const Text('تماشا')),
        ]),
        const SizedBox(height: 12),
      ],
    ))));

  void _message(String value) => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(value), backgroundColor: panel));
}
