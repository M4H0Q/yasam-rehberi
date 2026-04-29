import 'package:flutter/material.dart';

// MMOT112 - Final Projesi: SmartLife Rehberi
// Geliştirici: Mahmut Süleyman Kılıç

void main() {
  runApp(const SmartLifeApp());
}

class SmartLifeApp extends StatelessWidget {
  const SmartLifeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'SmartLife',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.teal, // Yaşam teması için huzurlu bir yeşil/mavi tonu
          brightness: Brightness.light,
        ),
      ),
      home: const YasamRehberiAnaSayfa(),
    );
  }
}

// --- QUIZ VERİLERİ  ---
final List<Map<String, dynamic>> quizSorulari = [
  {
    'soru': 'Paşa Kılıcı bitkisinin en önemli özelliği nedir?',
    'secenekler': ['Gündüz çiçek açması', 'Gece oksijen üretmesi', 'Sadece suda büyümesi', 'Karanlıkta ölmesi'],
    'cevap': 1,
  },
  {
    'soru': 'Kedilerin su kabı nerede durmalıdır?',
    'secenekler': ['Mamanın yanında', 'Dış kapı önünde', 'Mama kabından uzak noktada', 'Yüksek bir rafta'],
    'cevap': 2,
  },
  {
    'soru': 'Erzak takibinde "İlk Giren İlk Çıkar" kuralı neyi ifade eder?',
    'secenekler': ['Yeni ürünü öne koymayı', 'Eski ürünü öne koymayı', 'Karıştırmayı', 'Sadece yenileri kullanmayı'],
    'cevap': 1,
  },
  {
    'soru': 'LED ampuller normal ampullere göre yüzde kaç daha az enerji harcar?',
    'secenekler': ['%10', '%30', '%50', '%80'],
    'cevap': 3,
  },
  {
    'soru': 'Deve Tabanı bitkisi nasıl bir ışık sever?',
    'secenekler': ['Tam karanlık', 'Direkt güneş ışığı', 'Parlak ama dolaylı ışık', 'Sadece yapay ışık'],
    'cevap': 2,
  },
  {
    'soru': 'Kıyafetleri dikey katlamak ne sağlar?',
    'secenekler': ['Kırışmayı artırır', 'Her şeyi tek bakışta görmeyi', 'Daha az kıyafet almayı', 'Ütü gerektirmez'],
    'cevap': 1,
  },
  {
    'soru': 'Akvaryum suyunu haftalık ne oranda değiştirmek sağlıklıdır?',
    'secenekler': ['%20', '%50', '%80', '%100'],
    'cevap': 0,
  },
  {
    'soru': 'Hangisi su tasarrufu sağlayan bir yöntemdir?',
    'secenekler': ['Suyu açık bırakmak', 'Perlatör kullanmak', 'Elde yıkama yapmak', 'Günde 3 kez duş'],
    'cevap': 1,
  },
  {
    'soru': 'Aloe Vera bitkisinin jeli ne için kullanılabilir?',
    'secenekler': ['Yemek yapmak', 'Temizlik', 'Cilt bakımı', 'Mobilya cilalamak'],
    'cevap': 2,
  },
  {
    'soru': 'Klima filtreleri ne kadar sürede bir temizlenmelidir?',
    'secenekler': ['Haftada bir', '3 ayda bir', 'Yılda bir', 'Asla'],
    'cevap': 1,
  },
];

class YasamRehberiAnaSayfa extends StatelessWidget {
  const YasamRehberiAnaSayfa({super.key});

  // Uygulama 3'teki Map yapısını Ev ve Yaşam kategorilerine uyarladık
  final Map<String, List<Map<String, dynamic>>> rehberIcerigi = const {
    '🌿 Bitki Bakımı': [
      {
        'id': 'PLANT-001',
        'baslik': 'Paşa Kılıcı (Sansevieria)',
        'ozet': 'Bakımı en kolay, hava temizleyici bitki.',
        'detay': '• Işık: Hem düşük ışığa hem de direkt güneşe dayanıklıdır.\n'
                  '• Su: Toprağı tamamen kurumadan su vermeyin (2-3 haftada bir).\n'
                  '• Özellik: Geceleri oksijen üreterek yatak odası havasını temizler.',
        'ikon': Icons.wb_sunny_outlined,
      },
      {
        'id': 'PLANT-002',
        'baslik': 'Deve Tabanı (Monstera)',
        'ozet': 'Görkemli yapraklarıyla evlerin vazgeçilmezi.',
        'detay': '• Işık: Parlak ama dolaylı ışığı sever. Yapraklar yanabilir.\n'
                  '• Su: Haftada bir kez, toprağın üst kısmı kuruyunca sulayın.\n'
                  '• Nem: Geniş yapraklarını nemli bir bezle silmek gelişimi artırır.',
        'ikon': Icons.forest_outlined,
      },
      {
        'id': 'PLANT-003',
        'baslik': 'Barış Çiçeği (Spathiphyllum)',
        'ozet': 'Beyaz çiçekleriyle huzur veren bir tür.',
        'detay': '• Işık: Yarı gölge alanları sever, direkt güneşten kaçının.\n'
                  '• Su: Susadığında yapraklarını aşağı salar, hemen su ister.\n'
                  '• Bakım: Çiçekleri solduğunda sapından keserek yenilenmesini sağlayın.',
        'ikon': Icons.local_florist_outlined,
      },
      {
        'id': 'PLANT-004',
        'baslik': 'Salon Sarmaşığı (Pothos)',
        'ozet': 'Hızlı büyüyen ve her yere uyum sağlayan sarmaşık.',
        'detay': '• Işık: Her türlü ışık koşulunda yaşayabilir.\n'
                  '• Su: Toprak kurudukça su verilmelidir.\n'
                  '• Stil: Kitaplıklardan aşağı sarkıtılarak harika bir görünüm sunar.',
        'ikon': Icons.local_florist_rounded,
      },
      {
        'id': 'PLANT-005',
        'baslik': 'Dua Çiçeği (Maranta)',
        'ozet': 'Geceleri yapraklarını kapatan ilginç bir tür.',
        'detay': '• Işık: Orta derece ışık ister, aşırı güneş yaprak rengini soldurur.\n'
                  '• Nem: Yüksek nem sever. Çevresine su püskürtmek faydalıdır.\n'
                  '• Su: Toprağını her zaman hafif nemli tutmaya özen gösterin.',
        'ikon': Icons.nightlight_round,
      },
      {
        'id': 'PLANT-006',
        'baslik': 'Aloe Vera',
        'ozet': 'Hem şifalı hem de dekoratif bir sukulent.',
        'detay': '• Işık: Bol güneşli ve aydınlık cam kenarlarını çok sever.\n'
                  '• Su: Toprağı tamamen kurumadan asla sulanmamalıdır. Yapraklarında su depolar.\n'
                  '• Şifa: Yapraklarındaki jel, ufak yanıklar ve cilt bakımı için kullanılabilir.\n'
                  '• Saksı: Drenaj delikleri olan bir saksı hayati önem taşır.',
        'ikon': Icons.health_and_safety_outlined,
      },
    ],
    '🏠 Ev Yönetimi & Organizasyon': [
      {
        'id': 'HOME-201',
        'baslik': 'Mutfak Düzeni ve Erzak Takibi',
        'ozet': 'Mutfakta vakit kazandıran yerleşim tüyoları.',
        'detay': '• Cam Kavanoz: Bakliyatları cam kavanozlarda saklamak hem ömrü uzatır hem de şık durur.\n'
                  '• Etiketleme: Kavanozların üzerine son kullanma tarihleri mutlaka yazılmalıdır.\n'
                  '• İlk Giren İlk Çıkar: Yeni alınan ürünleri arkaya, eski olanları öne yerleştirin.',
        'ikon': Icons.kitchen_outlined,
      },
      {
        'id': 'HOME-202',
        'baslik': 'Kıyafet ve Gardırop Düzeni',
        'ozet': 'Minimalist bir gardırop için katlama yöntemleri.',
        'detay': '• Askı Birliği: Tek tip askı kullanmak görsel karmaşayı %50 azaltır.\n'
                  '• Dikey Katlama: KonMari yöntemiyle tişörtleri dikey katlayarak her şeyi tek bakışta görün.\n'
                  '• Mevsimlik Ayırma: Kullanılmayan mevsimlik kıyafetleri vakumlu poşetlerle kaldırın.',
        'ikon': Icons.checkroom_outlined,
      },
      {
        'id': 'SAFE-201',
        'baslik': 'Ev Güvenliği ve Bakım Takvimi',
        'ozet': 'Evinizin ömrünü uzatan periyodik kontroller.',
        'detay': '• Filtre Temizliği: Klima ve aspiratör filtrelerini 3 ayda bir temizleyin.\n'
                  '• Sigorta Kontrolü: Kombi ve beyaz eşyaların yıllık bakımlarını aksatmayın.\n'
                  '• Acil Durum: Yangın tüpünün ve ilk yardım çantasının yerini herkesin bildiğinden emin olun.',
        'ikon': Icons.build_circle_outlined,
      },
      {
        'id': 'CLEAN-201',
        'baslik': 'Hızlı Temizlik Rutini',
        'ozet': 'Günde sadece 15 dakikada temiz bir ev.',
        'detay': '• 15 Dakika Kuralı: Her akşam yatmadan önce 15 dakika ortalığı toplama rutini edinin.\n'
                  '• Dağınıklık Sepeti: Başka odaya ait olan eşyaları bir sepette toplayıp tek seferde dağıtın.',
        'ikon': Icons.auto_awesome_mosaic_outlined,
      },
    ],
    '🐾 Evcil Hayvan Bakımı': [
      {
        'id': 'PET-301',
        'baslik': 'Kediler İçin Temel Bakım',
        'ozet': 'Mutlu ve sağlıklı bir kedi için ipuçları.',
        'detay': '• Beslenme: Yaşa uygun kaliteli kuru mama tercih edilmelidir.\n• Su: Kediler akan suyu sever; su kabını mama kabından uzak tutun.\n• Tüy Bakımı: Haftada en az 2 kez taramak tüy yumağı oluşumunu engeller.',
        'ikon': Icons.pets_rounded,
      },
      {
        'id': 'PET-302',
        'baslik': 'Köpek Eğitim ve Egzersiz',
        'ozet': 'Dostunuzun enerjisini doğru yönlendirin.',
        'detay': '• Yürüyüş: Günlük en az 30 dakika dışarı çıkmak zihinsel sağlık için şarttır.\n• Sosyalleşme: Diğer köpeklerle kontrollü etkileşim kurmasını sağlayın.\n• Ödül: Pozitif pekiştirme için ödül mamalarını stratejik kullanın.',
        'ikon': Icons.shutter_speed_outlined,
      },
      {
        'id': 'PET-303',
        'baslik': 'Kuş ve Küçük Evcil Hayvanlar',
        'ozet': 'Kuşlar ve hamsterlar için ortam hazırlığı.',
        'detay': '• Kafes Konumu: Cereyandan uzak, aydınlık bir yere koyun.\n• Hijyen: Kafes tabanını ve su kaplarını günlük olarak temizleyin.\n• İlgi: Kuşlar sosyal canlılardır, onlarla gün içinde konuşmayı ihmal etmeyin.',
        'ikon': Icons.flutter_dash_rounded,
      },
      {
        'id': 'PET-304',
        'baslik': 'Akvaryum Dünyası',
        'ozet': 'Balık bakımı ve su dengesi rehberi.',
        'detay': '• Su Değişimi: Haftalık %20 oranında dinlenmiş su ile değişim yapın.\n• Filtre: Akvaryum hacmine uygun bir filtre sistemi hayati önem taşır.\n• Yemleme: Balıkların 2 dakikada bitirebileceği kadar yem verin.',
        'ikon': Icons.water_drop_outlined,
      },
    ],
    '💰 Evde Tasarruf Rehberi': [
      {
        'id': 'SAVE-401',
        'baslik': 'Elektrik Tasarrufu',
        'ozet': 'Faturayı düşüren akıllı alışkanlıklar.',
        'detay': '• Aydınlatma: Tüm ampulleri LED ile değiştirin; %80 daha az enerji harcar.\n• Standby Modu: Cihazları uykuda bırakmayın, fişten çekin. "Vampir güç" tüketimini durdurun.\n• Beyaz Eşya: Çamaşır ve bulaşık makinesini tam dolmadan çalıştırmayın.',
        'ikon': Icons.electric_bolt_outlined,
      },
      {
        'id': 'SAVE-402',
        'baslik': 'Mutfakta Su Tasarrufu',
        'ozet': 'Gelecek için her damla kıymetli.',
        'detay': '• Sebze Yıkama: Sebzeleri akan su altında değil, bir kap içinde yıkayın.\n• Perlatör: Musluk başlıklarına perlatör takarak su akışını %50 azaltın.\n• Bulaşık: Elde yıkamak yerine makine kullanarak ciddi oranda su tasarrufu yapın.',
        'ikon': Icons.water_drop_outlined,
      },
      {
        'id': 'SAVE-403',
        'baslik': 'Isı Yalıtımı ve Isınma',
        'ozet': 'Evin sıcaklığını korumanın yolları.',
        'detay': '• Kapı Altları: Kapı ve pencere kenarlarındaki boşlukları yalıtım süngerleriyle kapatın.\n• Güneş Isısı: Kışın güneşli saatlerde perdeleri açın, gece ise ısıyı hapsetmek için kapatın.',
        'ikon': Icons.thermostat_outlined,
      },
    ]
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('SmartLife Rehberi'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            _anaBanner(context),
            for (var entry in rehberIcerigi.entries)
              _kategoriOlustur(context, entry.key, entry.value),
          ],
        ),
      ),
    );
  }

  Widget _anaBanner(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(25),
      decoration: BoxDecoration(
        gradient: const LinearGradient(colors: [Colors.teal, Colors.tealAccent]),
        borderRadius: BorderRadius.circular(25),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("Merhaba Mahmut,", style: TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 5),
          const Text("Bugün ne öğrenmek istersin?", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          const SizedBox(height: 15),
          ElevatedButton.icon(
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const QuizSayfasi())),
            icon: const Icon(Icons.quiz),
            label: const Text("Bilgini Test Et!"),
            style: ElevatedButton.styleFrom(backgroundColor: Colors.white, foregroundColor: Colors.teal),
          )
        ],
      ),
    );
  }

  Widget _kategoriOlustur(BuildContext context, String baslik, List<Map<String, dynamic>> liste) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          child: Text(baslik, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.teal)),
        ),
        for (var item in liste)
          Card(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
            child: ListTile(
              leading: Icon(item['ikon'], color: Colors.teal),
              title: Text(item['baslik'], style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text(item['ozet'], maxLines: 1),
              trailing: const Icon(Icons.arrow_forward_ios, size: 14),
              onTap: () => Navigator.push(
                context, 
                MaterialPageRoute(builder: (context) => DetaySayfasi(veriler: item))
              ),
            ),
          ),
      ],
    );
  }
}

// --- QUIZ SAYFASI (STATEFUL WIDGET) ---
class QuizSayfasi extends StatefulWidget {
  const QuizSayfasi({super.key});

  @override
  State<QuizSayfasi> createState() => _QuizSayfasiState();
}

class _QuizSayfasiState extends State<QuizSayfasi> {
  int mevcutSoruIndex = 0;
  int puan = 0;

  void cevapla(int secilenIndex) {
    if (secilenIndex == quizSorulari[mevcutSoruIndex]['cevap']) {
      puan += 10;
    }

    setState(() {
      if (mevcutSoruIndex < quizSorulari.length - 1) {
        mevcutSoruIndex++;
      } else {
        _sonucGoster();
      }
    });
  }

  void _sonucGoster() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => AlertDialog(
        title: const Text("Tebrikler Mahmut!"),
        content: Text("Yarışmayı tamamladın.\nToplam Puanın: $puan"),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(ctx);
              Navigator.pop(context);
            },
            child: const Text("Ana Sayfaya Dön"),
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    var soru = quizSorulari[mevcutSoruIndex];
    return Scaffold(
      appBar: AppBar(title: const Text("SmartLife Bilgi Testi")),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            LinearProgressIndicator(value: (mevcutSoruIndex + 1) / quizSorulari.length),
            const SizedBox(height: 30),
            Text(soru['soru'], style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold), textAlign: TextAlign.center),
            const SizedBox(height: 30),
            ...List.generate(soru['secenekler'].length, (index) => 
              Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () => cevapla(index),
                    child: Text(soru['secenekler'][index]),
                  ),
                ),
              )
            ),
          ],
        ),
      ),
    );
  }
}

class DetaySayfasi extends StatelessWidget {
  final Map<String, dynamic> veriler;
  const DetaySayfasi({super.key, required this.veriler});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(veriler['id'])),
      body: Padding(
        padding: const EdgeInsets.all(25.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(child: Icon(veriler['ikon'], size: 100, color: Colors.teal)),
            const SizedBox(height: 30),
            Text(veriler['baslik'], style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
            const Divider(color: Colors.teal, height: 40),
            Text(veriler['detay'], style: const TextStyle(fontSize: 16, height: 1.6)),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => Navigator.pop(context),
                style: ElevatedButton.styleFrom(backgroundColor: Colors.teal, foregroundColor: Colors.white),
                child: const Text("Geri Dön"),
              ),
            )
          ],
        ),
      ),
    );
  }
}