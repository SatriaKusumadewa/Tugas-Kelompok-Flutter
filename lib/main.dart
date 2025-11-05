import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Aplikasi Kegiatan Mahasiswa',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
        fontFamily: 'Poppins',
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> daftarUKM = [
      {
        "nama": "UKM Ikatan Mahasiswa Muhammadiyah (IMM)",
        "deskripsi": "IMM adalah organisasi mahasiswa Islam yang berfokus pada pengembangan diri secara spiritual, intelektual, dan sosial",
        "gambar": "https://cdn-icons-png.flaticon.com/512/707/707682.png",
        "warna": "0xFFD50000"
      },
      {
        "nama": "UKM Tapak Suci",
        "deskripsi": "Tapak Suci adalah perguruan silat yang besar, terkenal dengan gerakan bela dirinya yang efektif, dan mengutamakan pembentukan karakter anggota yang berbudi pekerti luhur di atas ilmu bela diri.",
        "gambar": "https://cdn-icons-png.flaticon.com/512/2907/2907250.png",
        "warna": "0xFFB71C1C"
      },
      {
        "nama": "UKM Hizbul Wathan (HW)",
        "deskripsi": "Hizbul Wathan (HW) adalah organisasi kepanduan (kepramukaan) yang merupakan bagian dari Persyarikatan Muhammadiyah. Nama Hizbul Wathan sendiri berasal dari bahasa Arab yang berarti Partai Tanah Air.",
        "gambar": "https://cdn-icons-png.flaticon.com/512/2102/2102847.png",
        "warna": "0xFF1B5E20"
      },
      {
        "nama": "UKM Jiu-Jitsu",
        "deskripsi": "Jiu-Jitsu adalah seni bela diri cerdas yang mengajarkan bagaimana mengalahkan lawan yang lebih besar dengan teknik dan leverage yang tepat.",
        "gambar": "https://cdn-icons-png.flaticon.com/512/2907/2907250.png",
        "warna": "0xFF212121"
      },
      {
        "nama": "UKM Musik",
        "deskripsi": "Tempat bagi mahasiswa yang ingin menyalurkan bakat dan minat dalam bermusik. Kegiatan meliputi latihan band, konser kampus, dan lomba akustik.",
        "gambar": "https://cdn-icons-png.flaticon.com/512/2907/2907250.png",
        "warna": "0xFFFF9800"
      },
      {
        "nama": "UKM Kewirausahaan",
        "deskripsi": "UKM ini berfokus pada pengembangan jiwa entrepreneur mahasiswa dengan pelatihan bisnis dan bazar kampus.",
        "gambar": "https://cdn-icons-png.flaticon.com/512/3135/3135715.png",
        "warna": "0xFF9C27B0"
      },
      {
        "nama": "UKM Fotografi",
        "deskripsi": "Mewadahi mahasiswa yang tertarik di dunia fotografi dan videografi. Kegiatan rutin berupa hunting foto, editing, dan pameran karya.",
        "gambar": "https://cdn-icons-png.flaticon.com/512/2921/2921823.png",
        "warna": "0xFF2196F3"
      },
      {
        "nama": "UKM Teater",
        "deskripsi": "Menampung mahasiswa yang tertarik di bidang seni peran dan panggung. Kegiatan rutin seperti latihan teater, drama, dan pentas tahunan.",
        "gambar": "https://cdn-icons-png.flaticon.com/512/3176/3176297.png",
        "warna": "0xFFF44336"
      },
      {
        "nama": "UKM Pecinta Alam",
        "deskripsi": "UKM ini untuk mahasiswa yang suka petualangan dan alam bebas, seperti mendaki, penanaman pohon, serta pelatihan survival.",
        "gambar": "https://cdn-icons-png.flaticon.com/512/616/616408.png",
        "warna": "0xFF795548"
      },
      {
        "nama": "UKM Basket",
        "deskripsi": "UKM Basket menjadi wadah mahasiswa yang ingin menyalurkan hobi olahraga basket. Rutin latihan dan mengikuti kompetisi antar kampus.",
        "gambar": "https://cdn-icons-png.flaticon.com/512/2102/2102847.png",
        "warna": "0xFFE91E63"
      },
      {
        "nama": "UKM Bahasa Inggris",
        "deskripsi": "Meningkatkan kemampuan berbahasa Inggris mahasiswa melalui kegiatan debat, English club, dan public speaking.",
        "gambar": "https://cdn-icons-png.flaticon.com/512/1024/1024641.png",
        "warna": "0xFF00BCD4"
      },
      {
        "nama": "UKM Sosial & Kemanusiaan",
        "deskripsi": "Berfokus pada kegiatan sosial seperti bakti masyarakat, donasi, dan kegiatan kemanusiaan di sekitar kampus.",
        "gambar": "https://cdn-icons-png.flaticon.com/512/942/942748.png",
        "warna": "0xFFFFC107"
      },
    ];

    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: const Text(
          'Kegiatan Mahasiswa',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 24,
            color: Colors.white,
          ),
        ),
        backgroundColor: Colors.blueAccent,
        centerTitle: true,
        elevation: 0,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            bottom: Radius.circular(20),
          ),
        ),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Unit Kegiatan Mahasiswa',
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.grey[600],
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 5),
                const Text(
                  'Temukan UKM yang Sesuai dengan Minatmu!',
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: daftarUKM.length,
              itemBuilder: (context, index) {
                final ukm = daftarUKM[index];
                final color = Color(int.parse(ukm["warna"]!));
                
                return Container(
                  margin: const EdgeInsets.only(bottom: 16),
                  child: Card(
                    elevation: 4,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: InkWell(
                      borderRadius: BorderRadius.circular(16),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => DetailScreen(ukm: ukm),
                          ),
                        );
                      },
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Row(
                          children: [
                            Container(
                              width: 60,
                              height: 60,
                              decoration: BoxDecoration(
                                color: color.withOpacity(0.1),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Center(
                                child: Image.network(
                                  ukm["gambar"]!,
                                  width: 32,
                                  height: 32,
                                  color: color,
                                ),
                              ),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    ukm["nama"]!,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 16,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    ukm["deskripsi"]!,
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: Colors.grey[600],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Icon(
                              Icons.arrow_forward_ios,
                              color: color,
                              size: 16,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class DetailScreen extends StatelessWidget {
  final Map<String, String> ukm;

  const DetailScreen({super.key, required this.ukm});

  @override
  Widget build(BuildContext context) {
    final color = Color(int.parse(ukm["warna"]!));
    
    return Scaffold(
      backgroundColor: Colors.white,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 250,
            floating: false,
            pinned: true,
            backgroundColor: color,
            flexibleSpace: FlexibleSpaceBar(
              title: Text(
                ukm["nama"]!,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              ),
              background: Container(
                color: color,
                child: Center(
                  child: Container(
                    width: 120,
                    height: 120,
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(24),
                    ),
                    child: Center(
                      child: Image.network(
                        ukm["gambar"]!,
                        width: 64,
                        height: 64,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: color.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: color.withOpacity(0.3)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Icon(Icons.info_outline, color: color, size: 20),
                            const SizedBox(width: 8),
                            Text(
                              'Tentang UKM',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: color,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Text(
                          ukm["deskripsi"]!,
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey[700],
                            height: 1.5,
                          ),
                          textAlign: TextAlign.justify,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.grey[50],
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.event_available, color: color, size: 24),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Kegiatan Rutin',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: color,
                                ),
                              ),
                              Text(
                                'Setiap minggu dengan jadwal fleksibel',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Colors.grey[600],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.grey[50],
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.people, color: color, size: 24),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Anggota Aktif',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: color,
                                ),
                              ),
                              Text(
                                '50+ mahasiswa dari berbagai jurusan',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Colors.grey[600],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 10,
              offset: const Offset(0, -2),
            ),
          ],
        ),
        child: SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      FormPendaftaran(namaUKM: ukm["nama"]!, color: color),
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: color,
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              elevation: 2,
            ),
            child: const Text(
              'Daftar Sekarang',
              style: TextStyle(
                fontSize: 18,
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class FormPendaftaran extends StatefulWidget {
  final String namaUKM;
  final Color color;

  const FormPendaftaran({super.key, required this.namaUKM, required this.color});

  @override
  State<FormPendaftaran> createState() => _FormPendaftaranState();
}

class _FormPendaftaranState extends State<FormPendaftaran> {
  final _formKey = GlobalKey<FormState>();
  final _namaController = TextEditingController();
  final _nimController = TextEditingController();
  final _jurusanController = TextEditingController();
  final _emailController = TextEditingController();
  final _noHpController = TextEditingController();

  String? _selectedSemester;

  @override
  void dispose() {
    _namaController.dispose();
    _nimController.dispose();
    _jurusanController.dispose();
    _emailController.dispose();
    _noHpController.dispose();
    super.dispose();
  }

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          backgroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          title: Icon(
            Icons.check_circle,
            color: widget.color,
            size: 64,
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Pendaftaran Berhasil!',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: widget.color,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              Text(
                'Terima kasih ${_namaController.text} telah mendaftar di ${widget.namaUKM}. Tim kami akan menghubungi Anda melalui email atau WhatsApp.',
                style: const TextStyle(
                  fontSize: 14,
                  color: Colors.grey,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.popUntil(context, (route) => route.isFirst);
              },
              style: TextButton.styleFrom(
                foregroundColor: widget.color,
              ),
              child: const Text('Kembali ke Beranda'),
            ),
          ],
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: Text(
          'Form Pendaftaran',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: widget.color,
        elevation: 0,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            bottom: Radius.circular(20),
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header Info
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: widget.color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: widget.color.withOpacity(0.3)),
                ),
                child: Column(
                  children: [
                    Icon(
                      Icons.groups,
                      color: widget.color,
                      size: 32,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      widget.namaUKM,
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: widget.color,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Isi form berikut untuk bergabung dengan UKM kami',
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey[600],
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // Form Fields
              _buildFormField(
                controller: _namaController,
                label: 'Nama Lengkap',
                icon: Icons.person,
                validator: (value) => value!.isEmpty ? 'Nama tidak boleh kosong' : null,
              ),
              const SizedBox(height: 16),

              _buildFormField(
                controller: _nimController,
                label: 'NIM',
                icon: Icons.badge,
                keyboardType: TextInputType.number,
                validator: (value) => value!.isEmpty ? 'NIM tidak boleh kosong' : null,
              ),
              const SizedBox(height: 16),

              _buildFormField(
                controller: _jurusanController,
                label: 'Jurusan',
                icon: Icons.school,
                validator: (value) => value!.isEmpty ? 'Jurusan tidak boleh kosong' : null,
              ),
              const SizedBox(height: 16),

              _buildFormField(
                controller: _emailController,
                label: 'Email',
                icon: Icons.email,
                keyboardType: TextInputType.emailAddress,
                validator: (value) => value!.isEmpty ? 'Email tidak boleh kosong' : null,
              ),
              const SizedBox(height: 16),

              _buildFormField(
                controller: _noHpController,
                label: 'No. WhatsApp',
                icon: Icons.phone,
                keyboardType: TextInputType.phone,
                validator: (value) => value!.isEmpty ? 'No. WhatsApp tidak boleh kosong' : null,
              ),
              const SizedBox(height: 16),

              // Semester Dropdown
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: DropdownButtonFormField<String>(
                    value: _selectedSemester,
                    decoration: InputDecoration(
                      labelText: 'Semester',
                      border: InputBorder.none,
                      icon: Icon(Icons.library_books, color: widget.color),
                    ),
                    items: ['1', '2', '3', '4', '5', '6', '7', '8']
                        .map((semester) => DropdownMenuItem(
                              value: semester,
                              child: Text('Semester $semester'),
                            ))
                        .toList(),
                    onChanged: (value) {
                      setState(() {
                        _selectedSemester = value;
                      });
                    },
                    validator: (value) => value == null ? 'Pilih semester' : null,
                  ),
                ),
              ),
              const SizedBox(height: 32),

              // Submit Button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _submitForm,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: widget.color,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    elevation: 2,
                  ),
                  child: const Text(
                    'Kirim Pendaftaran',
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFormField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    required String? Function(String?) validator,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: TextFormField(
        controller: controller,
        keyboardType: keyboardType,
        decoration: InputDecoration(
          labelText: label,
          border: InputBorder.none,
          contentPadding: const EdgeInsets.all(16),
          prefixIcon: Icon(icon, color: widget.color),
          floatingLabelBehavior: FloatingLabelBehavior.auto,
        ),
        validator: validator,
      ),
    );
  }
}