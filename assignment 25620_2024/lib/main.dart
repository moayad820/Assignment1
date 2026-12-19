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
      title: 'Flutter Layout Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      home: const LakeHomePage(),
    );
  }
}

class LakeHomePage extends StatelessWidget {
  const LakeHomePage({super.key});

  static const String description =
      'Lake Oeschinen lies at the foot of the Blüemlisalp in the Bernese Alps. '
      'Situated 1,578 meters above sea level, it is one of the larger Alpine '
      'lakes. A gondola ride from Kandersteg, followed by a walk through '
      'pastures and pine forest, leads to the lake. Activities include rowing '
      'and enjoying the summer toboggan run.';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Flutter Layout Demo'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: const [
            ImageSection(image: 'images/lake.jpg'),
            TitleSection(
              name: 'Oeschinen Lake Campground',
              location: 'Kandersteg, Switzerland',
            ),
            ButtonSection(),
            TextSection(description: description),
          ],
        ),
      ),
    );
  }
}

class ImageSection extends StatelessWidget {
  const ImageSection({super.key, required this.image});

  final String image;

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      image,
      width: double.infinity,
      height: 240,
      fit: BoxFit.cover,
    );
  }
}

class TitleSection extends StatefulWidget {
  const TitleSection({
    super.key,
    required this.name,
    required this.location,
  });

  final String name;
  final String location;

  @override
  State<TitleSection> createState() => _TitleSectionState();
}

class _TitleSectionState extends State<TitleSection> {
  bool isFavorite = false;
  int ratingCount = 41;

  void toggleFavorite() {
    setState(() {
      isFavorite = !isFavorite;
      ratingCount += isFavorite ? 1 : -1;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.name,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 17,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  widget.location,
                  style: TextStyle(color: Colors.grey.shade600),
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: toggleFavorite,
            tooltip: isFavorite ? 'Remove from favorites' : 'Add to favorites',
            icon: Icon(
              isFavorite ? Icons.star : Icons.star_border,
              color: isFavorite ? Colors.amber : Colors.red.shade500,
            ),
          ),
          const SizedBox(width: 2),
          Text('$ratingCount'),
        ],
      ),
    );
  }
}

class ButtonSection extends StatelessWidget {
  const ButtonSection({super.key});

  @override
  Widget build(BuildContext context) {
    final Color color = Theme.of(context).colorScheme.primary;
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        ButtonWithText(
          color: color,
          icon: Icons.call,
          label: 'CALL',
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const CallPage()),
          ),
        ),
        ButtonWithText(
          color: color,
          icon: Icons.near_me,
          label: 'ROUTE',
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const RoutePage()),
          ),
        ),
        ButtonWithText(
          color: color,
          icon: Icons.share,
          label: 'SHARE',
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const SharePage()),
          ),
        ),
      ],
    );
  }
}

class ButtonWithText extends StatelessWidget {
  const ButtonWithText({
    super.key,
    required this.color,
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final Color color;
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: color),
            const SizedBox(height: 7),
            Text(
              label,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class TextSection extends StatelessWidget {
  const TextSection({super.key, required this.description});

  final String description;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Text(
        description,
        softWrap: true,
        style: const TextStyle(fontSize: 15, height: 1.5),
      ),
    );
  }
}

class CallPage extends StatelessWidget {
  const CallPage({super.key});

  static const List<Map<String, String>> contacts = [
    {'name': 'Lake Information Desk', 'phone': '+41 33 675 10 10'},
    {'name': 'Kandersteg Tourist Office', 'phone': '+41 33 675 80 80'},
    {'name': 'Mountain Transport Service', 'phone': '+41 33 675 11 18'},
    {'name': 'Visitor Assistance', 'phone': '+41 33 675 12 20'},
    {'name': 'Campground Reception', 'phone': '+41 33 675 13 30'},
    {'name': 'Emergency Services', 'phone': '112'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Call Contacts')),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: contacts.length,
        itemBuilder: (context, index) {
          final contact = contacts[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              leading: const CircleAvatar(child: Icon(Icons.person)),
              title: Text(
                contact['name']!,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text(contact['phone']!),
              trailing: const Icon(Icons.phone, color: Colors.green),
            ),
          );
        },
      ),
    );
  }
}

class RoutePage extends StatelessWidget {
  const RoutePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Route to Oeschinen Lake')),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Image.asset('images/route.jpg', height: 260, fit: BoxFit.cover),
            const Padding(
              padding: EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'How to Get There',
                    style: TextStyle(fontSize: 21, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 10),
                  Text(
                    'Start from Kandersteg, Switzerland. Visitors can take the '
                    'gondola toward the Oeschinen area and continue on foot '
                    'along the marked walking paths. Check local transport '
                    'information and weather conditions before travelling.',
                    style: TextStyle(fontSize: 15, height: 1.5),
                  ),
                  SizedBox(height: 16),
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: Icon(Icons.location_on),
                    title: Text('Destination'),
                    subtitle: Text('Oeschinen Lake, Kandersteg, Switzerland'),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class SharePage extends StatelessWidget {
  const SharePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Share Oeschinen Lake')),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Image.asset('images/share.jpg', height: 260, fit: BoxFit.cover),
            const Padding(
              padding: EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'A Beautiful Place to Visit',
                    style: TextStyle(fontSize: 21, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 10),
                  Text(
                    'Discover the clear water and beautiful mountain scenery '
                    'of Oeschinen Lake in Switzerland. Save this destination '
                    'for your next trip!',
                    style: TextStyle(fontSize: 15, height: 1.5),
                  ),
                  SizedBox(height: 16),
                  Row(
                    children: [
                      Icon(Icons.share_outlined),
                      SizedBox(width: 10),
                      Text('Oeschinen Lake • Kandersteg, Switzerland'),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
