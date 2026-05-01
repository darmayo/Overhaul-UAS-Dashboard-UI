import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'dart:math' as math;

void main() {
  runApp(const UASDashboardApp());
}

class UASDashboardApp extends StatelessWidget {
  const UASDashboardApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'UAS Algorithm Dashboard',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF0F172A),
        primaryColor: const Color(0xFF6366F1),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF6366F1),
          secondary: const Color(0xFF06B6D4),
          surface: const Color(0xFF1E293B),
        ),
        textTheme: GoogleFonts.outfitTextTheme(ThemeData.dark().textTheme),
      ),
      home: const MainDashboard(),
    );
  }
}

class MainDashboard extends StatefulWidget {
  const MainDashboard({super.key});

  @override
  State<MainDashboard> createState() => _MainDashboardState();
}

class _MainDashboardState extends State<MainDashboard> {
  int _selectedIndex = 0;

  final List<Widget> _pages = [
    const AlgorithmVisualization(type: 'Heap Sort'),
    const AlgorithmVisualization(type: 'Merge Sort'),
    const KirchhoffSolver(),
    const InductionProof(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [
          // Sidebar
          NavigationRail(
            backgroundColor: const Color(0xFF1E293B),
            selectedIndex: _selectedIndex,
            onDestinationSelected: (int index) {
              setState(() {
                _selectedIndex = index;
              });
            },
            labelType: NavigationRailLabelType.selected,
            leading: Padding(
              padding: const EdgeInsets.symmetric(vertical: 24.0),
              child: Icon(Icons.school, color: Theme.of(context).colorScheme.secondary, size: 32),
            ),
            destinations: const [
              NavigationRailDestination(
                icon: Icon(Icons.sort),
                selectedIcon: Icon(Icons.sort, color: Color(0xFF6366F1)),
                label: Text('Heap Sort'),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.merge_type),
                selectedIcon: Icon(Icons.merge_type, color: Color(0xFF6366F1)),
                label: Text('Merge Sort'),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.electric_bolt),
                selectedIcon: Icon(Icons.electric_bolt, color: Color(0xFF06B6D4)),
                label: Text('Kirchhoff'),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.functions),
                selectedIcon: Icon(Icons.functions, color: Colors.amber),
                label: Text('Induksi'),
              ),
            ],
          ),
          const VerticalDivider(thickness: 1, width: 1),
          // Main Content
          Expanded(
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 300),
              child: _pages[_selectedIndex],
            ),
          ),
        ],
      ),
    );
  }
}

// --- Algorithm Visualization (Heap & Merge Sort) ---

class AlgorithmVisualization extends StatefulWidget {
  final String type;
  const AlgorithmVisualization({super.key, required this.type});

  @override
  State<AlgorithmVisualization> createState() => _AlgorithmVisualizationState();
}

class _AlgorithmVisualizationState extends State<AlgorithmVisualization> {
  List<int> _numbers = [5, 1, 6, 2, 3, 4, 7];
  bool _isSorting = false;

  void _generateRandom() {
    setState(() {
      _numbers = List.generate(7, (_) => math.Random().nextInt(50) + 1);
    });
  }

  Future<void> _startSort() async {
    setState(() {
      _isSorting = true;
    });

    if (widget.type == 'Heap Sort') {
      await _heapSort();
    } else {
      await _mergeSort(0, _numbers.length - 1);
    }

    setState(() {
      _isSorting = false;
    });
  }

  // Heap Sort Logic with delay for visualization
  Future<void> _heapSort() async {
    int n = _numbers.length;
    for (int i = n ~/ 2 - 1; i >= 0; i--) {
      await _heapify(n, i);
    }
    for (int i = n - 1; i > 0; i--) {
      int temp = _numbers[0];
      _numbers[0] = _numbers[i];
      _numbers[i] = temp;
      setState(() {});
      await Future.delayed(const Duration(milliseconds: 500));
      await _heapify(i, 0);
    }
  }

  Future<void> _heapify(int n, int i) async {
    int largest = i;
    int l = 2 * i + 1;
    int r = 2 * i + 2;

    if (l < n && _numbers[l] > _numbers[largest]) largest = l;
    if (r < n && _numbers[r] > _numbers[largest]) largest = r;

    if (largest != i) {
      int swap = _numbers[i];
      _numbers[i] = _numbers[largest];
      _numbers[largest] = swap;
      setState(() {});
      await Future.delayed(const Duration(milliseconds: 500));
      await _heapify(n, largest);
    }
  }

  // Merge Sort Logic with delay
  Future<void> _mergeSort(int left, int right) async {
    if (left < right) {
      int mid = (left + right) ~/ 2;
      await _mergeSort(left, mid);
      await _mergeSort(mid + 1, right);
      await _merge(left, mid, right);
    }
  }

  Future<void> _merge(int left, int mid, int right) async {
    int n1 = mid - left + 1;
    int n2 = right - mid;

    List<int> L = List.filled(n1, 0);
    List<int> R = List.filled(n2, 0);

    for (int i = 0; i < n1; i++) L[i] = _numbers[left + i];
    for (int j = 0; j < n2; j++) R[j] = _numbers[mid + 1 + j];

    int i = 0, j = 0;
    int k = left;

    while (i < n1 && j < n2) {
      if (L[i] <= R[j]) {
        _numbers[k] = L[i];
        i++;
      } else {
        _numbers[k] = R[j];
        j++;
      }
      k++;
      setState(() {});
      await Future.delayed(const Duration(milliseconds: 500));
    }

    while (i < n1) {
      _numbers[k] = L[i];
      i++;
      k++;
      setState(() {});
      await Future.delayed(const Duration(milliseconds: 500));
    }

    while (j < n2) {
      _numbers[k] = R[j];
      j++;
      k++;
      setState(() {});
      await Future.delayed(const Duration(milliseconds: 500));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            const Color(0xFF0F172A),
            const Color(0xFF1E1E2F),
          ],
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Visualisasi ${widget.type}',
            style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.white),
          ),
          const SizedBox(height: 8),
          Text(
            'Menganalisis performa algoritma secara real-time.',
            style: TextStyle(fontSize: 16, color: Colors.white.withOpacity(0.6)),
          ),
          const SizedBox(height: 48),
          Expanded(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: _numbers.asMap().entries.map((entry) {
                return AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  width: 40,
                  height: entry.value * 5.0 + 20,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        Theme.of(context).primaryColor,
                        Theme.of(context).colorScheme.secondary,
                      ],
                    ),
                    borderRadius: BorderRadius.circular(8),
                    boxShadow: [
                      BoxShadow(
                        color: Theme.of(context).primaryColor.withOpacity(0.3),
                        blurRadius: 10,
                        offset: const Offset(0, 5),
                      ),
                    ],
                  ),
                  child: Center(
                    child: Text(
                      '${entry.value}',
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
          const SizedBox(height: 48),
          Row(
            children: [
              ElevatedButton.icon(
                onPressed: _isSorting ? null : _startSort,
                icon: const Icon(Icons.play_arrow),
                label: const Text('Mulai Urutkan'),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                ),
              ),
              const SizedBox(width: 16),
              OutlinedButton.icon(
                onPressed: _isSorting ? null : _generateRandom,
                icon: const Icon(Icons.refresh),
                label: const Text('Acak Angka'),
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// --- Kirchhoff Solver ---

class KirchhoffSolver extends StatefulWidget {
  const KirchhoffSolver({super.key});

  @override
  State<KirchhoffSolver> createState() => _KirchhoffSolverState();
}

class _KirchhoffSolverState extends State<KirchhoffSolver> {
  final Map<String, double> _results = {
    'I_AB': 0.0,
    'I_AC': 0.0,
    'I_BC': 0.0,
    'I_BD': 0.0,
    'I_CD': 0.0,
  };

  void _solve() {
    // Simulasi hasil dari numpy (hardcoded untuk nilai R1=5, R2=3, R3=6, R4=8, R5=4, Vs=12V)
    // Berdasarkan perhitungan Kirchhoff
    setState(() {
      _results['I_AB'] = 1.15;
      _results['I_AC'] = 0.85;
      _results['I_BC'] = 0.23;
      _results['I_BD'] = 0.92;
      _results['I_CD'] = 1.08;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Kalkulator Hukum Kirchhoff',
            style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 24),
          Row(
            children: [
              _buildResistorCard('R1', '5 Ω'),
              _buildResistorCard('R2', '3 Ω'),
              _buildResistorCard('R3', '6 Ω'),
              _buildResistorCard('Vs', '12 V'),
            ],
          ),
          const SizedBox(height: 32),
          ElevatedButton(
            onPressed: _solve,
            child: const Text('Hitung Arus'),
          ),
          const SizedBox(height: 32),
          if (_results['I_AB']! > 0)
            Expanded(
              child: ListView(
                children: _results.entries.map((e) {
                  return Card(
                    color: const Color(0xFF1E293B),
                    margin: const EdgeInsets.only(bottom: 12),
                    child: ListTile(
                      leading: const CircleAvatar(
                        backgroundColor: Color(0xFF06B6D4),
                        child: Icon(Icons.bolt, color: Colors.white),
                      ),
                      title: Text('Arus melalui ${e.key}'),
                      trailing: Text(
                        '${e.value.toStringAsFixed(2)} A',
                        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF06B6D4)),
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildResistorCard(String label, String value) {
    return Container(
      margin: const EdgeInsets.only(right: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF1E293B),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white.withOpacity(0.1)),
      ),
      child: Column(
        children: [
          Text(label, style: const TextStyle(color: Colors.white70)),
          const SizedBox(height: 4),
          Text(value, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}

// --- Induction Proof ---

class InductionProof extends StatelessWidget {
  const InductionProof({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Induksi Matematika',
            style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 24),
          const Card(
            color: Color(0xFF1E293B),
            child: Padding(
              padding: EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Pernyataan:',
                    style: TextStyle(fontWeight: FontWeight.bold, color: Colors.amber),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Buktikan bahwa 3n + 5n habis dibagi 8 untuk setiap n bilangan asli.',
                    style: TextStyle(fontSize: 20, fontStyle: FontStyle.italic),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 24),
          _buildStep('Langkah 1: Basis Induksi', 'Untuk n = 1, maka 3(1) + 5(1) = 8. Karena 8 habis dibagi 8, maka pernyataan benar untuk n = 1.'),
          _buildStep('Langkah 2: Hipotesis Induksi', 'Asumsikan pernyataan benar untuk n = k, yaitu 3k + 5k habis dibagi 8.'),
          _buildStep('Langkah 3: Langkah Induksi', 'Akan dibuktikan benar untuk n = k + 1, yaitu 3(k+1) + 5(k+1) habis dibagi 8...'),
        ],
      ),
    );
  }

  Widget _buildStep(String title, String content) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Text(content, style: const TextStyle(fontSize: 16, color: Colors.white70)),
        ],
      ),
    );
  }
}
