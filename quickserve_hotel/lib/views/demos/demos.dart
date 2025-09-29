import 'package:flutter/material.dart';

void _noop() {}

// 1. Row with three Text widgets equally spaced
class Demo1RowEqualSpacing extends StatelessWidget {
  const Demo1RowEqualSpacing({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Demo 1: Row Equal Spacing')),
      body: Center(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: const [
            Text('One'),
            Text('Two'),
            Text('Three'),
          ],
        ),
      ),
    );
  }
}

// 2. Column with two centered buttons
class Demo2CenteredButtons extends StatelessWidget {
  const Demo2CenteredButtons({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Demo 2: Centered Buttons')),
      body: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            ElevatedButton(onPressed: _noop, child: Text('Accept')),
            SizedBox(height: 16),
            OutlinedButton(onPressed: _noop, child: Text('Decline')),
          ],
        ),
      ),
    );
  }
}

// 3. Container with padding, margin and background
class Demo3ContainerStyling extends StatelessWidget {
  const Demo3ContainerStyling({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Demo 3: Container Styling')),
      body: Center(
        child: Container(
          margin: const EdgeInsets.all(24),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.teal.shade50,
            borderRadius: BorderRadius.circular(12),
          ),
          child: const Text('Styled Container with padding and margin'),
        ),
      ),
    );
  }
}

// 4. Profile card with Row (avatar + name) and Column (details)
class Demo4ProfileCard extends StatelessWidget {
  const Demo4ProfileCard({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Demo 4: Profile Card')),
      body: Center(
        child: Card(
          margin: const EdgeInsets.all(16),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: const [
                    CircleAvatar(radius: 28, child: Icon(Icons.person)),
                    SizedBox(width: 12),
                    Text('Alex Johnson', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  ],
                ),
                const SizedBox(height: 12),
                const Text('Email: alex@example.com'),
                const Text('Room: 407'),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// 5. Responsive two containers using Expanded in a Row
class Demo5ExpandedRow extends StatelessWidget {
  const Demo5ExpandedRow({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Demo 5: Expanded Row')),
      body: Row(
        children: [
          Expanded(
            child: Container(height: 120, color: Colors.teal.shade200),
          ),
          Expanded(
            child: Container(height: 120, color: Colors.teal.shade400),
          ),
        ],
      ),
    );
  }
}

// 6. Navigation bar using Row with evenly spaced icons
class Demo6NavBarRow extends StatelessWidget {
  const Demo6NavBarRow({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Demo 6: Row Nav Bar')),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 24),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: const [
              Icon(Icons.home),
              Icon(Icons.search),
              Icon(Icons.favorite_border),
              Icon(Icons.person_outline),
            ],
          ),
        ),
      ),
      body: const Center(child: Text('Content Area')),
    );
  }
}

// 7. Stack with background image and floating button overlay
class Demo7StackBackground extends StatelessWidget {
  const Demo7StackBackground({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Demo 7: Stack Background')),
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.network(
              'https://picsum.photos/800/1600',
              fit: BoxFit.cover,
            ),
          ),
          Positioned(
            right: 16,
            bottom: 16,
            child: FloatingActionButton(
              onPressed: () {},
              child: const Icon(Icons.add),
            ),
          ),
        ],
      ),
    );
  }
}

// 8. Flexible inside a Column to resize widgets on orientation changes
class Demo8FlexibleColumn extends StatelessWidget {
  const Demo8FlexibleColumn({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Demo 8: Flexible Column')),
      body: Column(
        children: [
          Flexible(
            flex: 1,
            child: Container(color: Colors.teal.shade100),
          ),
          Flexible(
            flex: 2,
            child: Container(color: Colors.teal.shade300),
          ),
          Flexible(
            flex: 1,
            child: Container(color: Colors.teal.shade500),
          ),
        ],
      ),
    );
  }
}

// 9. Chat bubble UI using Container with padding, margin, rounded borders
class Demo9ChatBubble extends StatelessWidget {
  const Demo9ChatBubble({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Demo 9: Chat Bubble')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Align(
            alignment: Alignment.centerLeft,
            child: Container(
              margin: const EdgeInsets.symmetric(vertical: 6),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.grey.shade200,
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Text('Hello! How can I help you today?'),
            ),
          ),
          Align(
            alignment: Alignment.centerRight,
            child: Container(
              margin: const EdgeInsets.symmetric(vertical: 6),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.teal.shade400,
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Text('I would like to order room service', style: TextStyle(color: Colors.white)),
            ),
          ),
        ],
      ),
    );
  }
}

// 10. Grid-like layout using Rows and Columns without GridView
class Demo10GridLike extends StatelessWidget {
  const Demo10GridLike({super.key});
  Widget _cell(String text, Color color) {
    return Expanded(
      child: Container(
        height: 80,
        margin: const EdgeInsets.all(6),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Center(child: Text(text, style: const TextStyle(color: Colors.white))),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Demo 10: Grid-like')),
      body: Column(
        children: [
          Row(children: [
            _cell('A', Colors.teal.shade300),
            _cell('B', Colors.teal.shade400),
          ]),
          Row(children: [
            _cell('C', Colors.teal.shade500),
            _cell('D', Colors.teal.shade600),
          ]),
        ],
      ),
    );
  }
}


