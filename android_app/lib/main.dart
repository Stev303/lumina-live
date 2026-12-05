import 'package:flutter/material.dart';

void main() {
  runApp(const LuminaLiveApp());
}

enum UserRoleMode { user, host }

class LuminaLiveApp extends StatelessWidget {
  const LuminaLiveApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Lumina Live',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark(useMaterial3: true).copyWith(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF7C3AED),
          brightness: Brightness.dark,
        ),
        scaffoldBackgroundColor: const Color(0xFF0B0D14),
      ),
      home: const LuminaHomeShell(),
    );
  }
}

class LuminaHomeShell extends StatefulWidget {
  const LuminaHomeShell({super.key});

  @override
  State<LuminaHomeShell> createState() => _LuminaHomeShellState();
}

class _LuminaHomeShellState extends State<LuminaHomeShell> {
  UserRoleMode _currentMode = UserRoleMode.user;
  int _navIndex = 0;
  bool _isLiveActive = false;
  String _streamTitle = 'Santai Malam Bareng Lumina';
  final TextEditingController _titleController =
      TextEditingController(text: 'Santai Malam Bareng Lumina');
  final TextEditingController _commentController = TextEditingController();
  final List<String> _comments = [
    'Sistem: Selamat datang di ruang siaran Lumina Live.',
    'Rina_K: Halo host, suara dan gambar jelas!',
  ];

  @override
  void dispose() {
    _titleController.dispose();
    _commentController.dispose();
    super.dispose();
  }

  void _switchMode(UserRoleMode mode) {
    setState(() {
      _currentMode = mode;
      _navIndex = 0;
      if (mode == UserRoleMode.user) {
        _isLiveActive = false;
      }
    });
  }

  void _sendComment() {
    final text = _commentController.text.trim();
    if (text.isEmpty) return;
    final prefix = _currentMode == UserRoleMode.host ? '[HOST]' : '[USER]';
    setState(() {
      _comments.add('$prefix $text');
      _commentController.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    final isHost = _currentMode == UserRoleMode.host;
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            const Icon(Icons.sensors, color: Color(0xFFA855F7)),
            const SizedBox(width: 8),
            const Text('LUMINA LIVE'),
            const SizedBox(width: 10),
            Chip(
              label: Text(isHost ? 'HOST MODE' : 'USER MODE'),
              visualDensity: VisualDensity.compact,
            ),
          ],
        ),
        actions: [
          PopupMenuButton<UserRoleMode>(
            icon: const Icon(Icons.swap_horiz),
            tooltip: 'Ganti Mode (USER / HOST)',
            onSelected: _switchMode,
            itemBuilder: (context) => const [
              PopupMenuItem(
                value: UserRoleMode.user,
                child: Text('Mode USER (Penonton)'),
              ),
              PopupMenuItem(
                value: UserRoleMode.host,
                child: Text('Mode HOST (Broadcaster)'),
              ),
            ],
          ),
        ],
      ),
      body: isHost ? _buildHostBody() : _buildUserBody(),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _navIndex,
        onDestinationSelected: (idx) => setState(() => _navIndex = idx),
        destinations: isHost
            ? const [
                NavigationDestination(
                  icon: Icon(Icons.videocam_outlined),
                  selectedIcon: Icon(Icons.videocam),
                  label: 'Go Live',
                ),
                NavigationDestination(
                  icon: Icon(Icons.analytics_outlined),
                  selectedIcon: Icon(Icons.analytics),
                  label: 'Creator',
                ),
                NavigationDestination(
                  icon: Icon(Icons.account_balance_wallet_outlined),
                  selectedIcon: Icon(Icons.account_balance_wallet),
                  label: 'Beans',
                ),
              ]
            : const [
                NavigationDestination(
                  icon: Icon(Icons.live_tv_outlined),
                  selectedIcon: Icon(Icons.live_tv),
                  label: 'Live Feed',
                ),
                NavigationDestination(
                  icon: Icon(Icons.chat_bubble_outline),
                  selectedIcon: Icon(Icons.chat_bubble),
                  label: 'Chat Room',
                ),
                NavigationDestination(
                  icon: Icon(Icons.person_outline),
                  selectedIcon: Icon(Icons.person),
                  label: 'Profil',
                ),
              ],
      ),
    );
  }

  Widget _buildUserBody() {
    if (_navIndex == 0) {
      return ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'Siaran Aktif',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          Card(
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: _isLiveActive
                    ? Colors.redAccent
                    : Colors.grey.shade800,
                child: const Icon(Icons.live_tv, color: Colors.white),
              ),
              title: Text(_streamTitle),
              subtitle: Text(
                _isLiveActive
                    ? 'Status: LIVE (Host sedang mengudara)'
                    : 'Status: Menunggu Host memulai siaran',
              ),
              trailing: ElevatedButton(
                onPressed: () => setState(() => _navIndex = 1),
                child: const Text('Masuk'),
              ),
            ),
          ),
        ],
      );
    }
    if (_navIndex == 1) {
      return _buildChatAndStreamView(canControlBroadcast: false);
    }
    return const Center(
      child: Padding(
        padding: EdgeInsets.all(24),
        child: Text(
          'Profil USER  Gunakan menu ikon ganti mode di pojok kanan atas untuk berpindah ke HOST MODE.',
          textAlign: TextAlign.center,
        ),
      ),
    );
  }

  Widget _buildHostBody() {
    if (_navIndex == 0) {
      return Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(
              controller: _titleController,
              decoration: const InputDecoration(
                labelText: 'Judul Siaran LIVE',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            ElevatedButton.icon(
              onPressed: () {
                setState(() {
                  _streamTitle = _titleController.text.trim().isEmpty
                      ? 'Siaran Langsung Lumina'
                      : _titleController.text.trim();
                  _isLiveActive = !_isLiveActive;
                  _comments.add(
                    _isLiveActive
                        ? 'Sistem: Host memulai siaran "$_streamTitle".'
                        : 'Sistem: Host mengakhiri siaran.',
                  );
                });
              },
              icon: Icon(_isLiveActive ? Icons.stop : Icons.play_arrow),
              label: Text(_isLiveActive ? 'Akhiri LIVE' : 'Mulai LIVE'),
            ),
            const SizedBox(height: 16),
            Expanded(child: _buildChatAndStreamView(canControlBroadcast: true)),
          ],
        ),
      );
    }
    if (_navIndex == 1) {
      return const Center(
        child: Text('Creator Center  Statistik Siaran & Performa Host'),
      );
    }
    return const Center(
      child: Text('Dompet Host  Saldo Beans & Riwayat Pendapatan'),
    );
  }

  Widget _buildChatAndStreamView({required bool canControlBroadcast}) {
    return Column(
      children: [
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          decoration: BoxDecoration(
            color: Colors.black38,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.white12),
          ),
          child: Column(
            children: [
              Icon(
                _isLiveActive ? Icons.videocam : Icons.videocam_off,
                size: 40,
                color: _isLiveActive ? Colors.greenAccent : Colors.white54,
              ),
              const SizedBox(height: 8),
              Text(
                _isLiveActive
                    ? 'LIVE STREAM AKTIF: $_streamTitle'
                    : 'SIARAN BELUM AKTIF',
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              if (canControlBroadcast)
                const Padding(
                  padding: EdgeInsets.only(top: 6),
                  child: Text(
                    'Kontrol Kamera & Mikrofon siap dihubungkan ke LiveKit WebRTC.',
                    style: TextStyle(fontSize: 12, color: Colors.white70),
                  ),
                ),
            ],
          ),
        ),
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: _comments.length,
            itemBuilder: (context, index) => Padding(
              padding: const EdgeInsets.symmetric(vertical: 4),
              child: Text(_comments[index]),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _commentController,
                  decoration: const InputDecoration(
                    hintText: 'Tulis komentar...',
                    border: OutlineInputBorder(),
                    isDense: true,
                  ),
                  onSubmitted: (_) => _sendComment(),
                ),
              ),
              const SizedBox(width: 8),
              IconButton.filled(
                onPressed: _sendComment,
                icon: const Icon(Icons.send),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
