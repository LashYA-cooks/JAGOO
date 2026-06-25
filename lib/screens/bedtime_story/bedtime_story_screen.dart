import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class BedtimeStoryScreen extends StatefulWidget {
  const BedtimeStoryScreen({super.key});

  @override
  State<BedtimeStoryScreen> createState() => _BedtimeStoryScreenState();
}

class _BedtimeStoryScreenState extends State<BedtimeStoryScreen> {
  final FlutterTts _tts = FlutterTts();
  
  final List<Map<String, String>> _stories = [
    {
      'title': 'The Sleepy Little Star',
      'author': 'Jagoo Original',
      'duration': '5 min',
      'content': 'Once upon a time, there was a tiny star named Twinkle who couldn\'t stay awake during the night. While all the other stars were shining bright and clear, Twinkle would start to flicker and yawn. One night, the Moon noticed Twinkle nodding off and decided to tell him a secret about the magical dream dust that covers the world when the sun goes down.',
    },
    {
      'title': 'The Forest of Whispers',
      'author': 'Sarah Jenkins',
      'duration': '8 min',
      'content': 'Deep in the heart of the magical forest, the leaves whispered secrets of ancient dreams. The tall oak trees stood as guardians, their branches swaying gently in the cool night breeze. A small rabbit named Barnaby was looking for a cozy spot to rest his head after a long day of hopping through the meadow.',
    },
    {
      'title': 'Moonlight Adventure',
      'author': 'David Cooper',
      'duration': '10 min',
      'content': 'The moon was a bright silver coin in the sky as Oliver stepped out into the garden. Everything looked different in the moonlight. The flowers seemed to glow with a soft blue light, and the grass felt like velvet under his feet. He followed a trail of silver dust that led him to the old willow tree at the edge of the pond.',
    },
  ];

  String? _currentlyReading;

  @override
  void initState() {
    super.initState();
    _initTts();
  }

  void _initTts() async {
    await _tts.setLanguage("en-US");
    await _tts.setSpeechRate(0.4); // Slower for bedtime
    await _tts.setPitch(1.0);
    
    _tts.setCompletionHandler(() {
      setState(() => _currentlyReading = null);
    });
  }

  @override
  void dispose() {
    _tts.stop();
    super.dispose();
  }

  Future<void> _speak(String content, String title) async {
    if (_currentlyReading == title) {
      await _tts.stop();
      setState(() => _currentlyReading = null);
    } else {
      await _tts.stop();
      setState(() => _currentlyReading = title);
      await _tts.speak(content);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0D0D1A),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text('Bedtime Stories', 
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
      ),
      body: Column(
        children: [
          _buildFeaturedCard(),
          const Padding(
            padding: EdgeInsets.fromLTRB(24, 8, 24, 16),
            child: Row(
              children: [
                Text('Library',
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold)),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              itemCount: _stories.length,
              itemBuilder: (context, index) {
                final story = _stories[index];
                final isReading = _currentlyReading == story['title'];
                return _buildStoryTile(story, isReading);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFeaturedCard() {
    return Container(
      margin: const EdgeInsets.all(20),
      padding: const EdgeInsets.all(24),
      height: 200,
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28),
        image: const DecorationImage(
          image: NetworkImage('https://images.unsplash.com/photo-1505506005810-ac03d30aff50?q=80&w=1000&auto=format&fit=crop'),
          fit: BoxFit.cover,
          colorFilter: ColorFilter.mode(Colors.black45, BlendMode.darken),
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF6C63FF).withOpacity(0.3),
            blurRadius: 15,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.white24,
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Text('DAILY PICK',
                style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold)),
          ),
          const Spacer(),
          const Text('The Ocean\'s Lullaby',
              style: TextStyle(
                  color: Colors.white,
                  fontSize: 26,
                  fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          ElevatedButton.icon(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF6C63FF),
              foregroundColor: Colors.white,
              elevation: 0,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16)),
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            ),
            onPressed: () {},
            icon: const Icon(Icons.play_arrow_rounded, size: 28),
            label: const Text('LISTEN NOW', style: TextStyle(fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }

  Widget _buildStoryTile(Map<String, String> story, bool isReading) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: const Color(0xFF1A1A2E),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
            color: isReading ? const Color(0xFF6C63FF) : Colors.white.withOpacity(0.05)),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        leading: Container(
          width: 56,
          height: 56,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: isReading 
                ? [const Color(0xFF6C63FF), const Color(0xFF3B3B98)]
                : [Colors.white10, Colors.white10],
            ),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Icon(
            isReading ? Icons.pause_rounded : Icons.play_arrow_rounded,
            color: isReading ? Colors.white : const Color(0xFF6C63FF),
            size: 32,
          ),
        ),
        title: Text(story['title']!,
            style: const TextStyle(
                color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 4),
          child: Text('${story['author']} • ${story['duration']}',
              style: const TextStyle(color: Colors.white54, fontSize: 13)),
        ),
        trailing: isReading
            ? const SizedBox(
                width: 24,
                child: Center(
                  child: Icon(Icons.volume_up_rounded, color: Color(0xFF6C63FF), size: 20),
                ),
              )
            : const Icon(Icons.arrow_forward_ios_rounded, color: Colors.white24, size: 16),
        onTap: () => _speak(story['content']!, story['title']!),
      ),
    );
  }
}
