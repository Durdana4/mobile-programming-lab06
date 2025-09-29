import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => CounterModel()),
        ChangeNotifierProvider(create: (_) => UserModel()),
        ChangeNotifierProvider(create: (_) => ThemeModel()),
        ChangeNotifierProvider(create: (_) => TodoListModel()),
        ChangeNotifierProvider(create: (_) => CartModel()),
        ChangeNotifierProvider(create: (_) => SettingsModel()),
        ChangeNotifierProvider(create: (_) => FavoriteModel()),
        ChangeNotifierProvider(create: (_) => AsyncDataModel()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeModel>(
      builder: (context, theme, child) {
        return MaterialApp(
          title: 'Flutter State Management Lab',
          theme: theme.isDarkMode ? ThemeData.dark() : ThemeData.light(),
          home: const HomeScreen(),
        );
      },
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('State Management Lab'),
        actions: [
          IconButton(
            icon: const Icon(Icons.shopping_cart),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const CartScreen()),
              );
            },
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          ListTile(
            title: const Text('Section 1: Stateless vs Stateful'),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const Section1Screen()),
              );
            },
          ),
          ListTile(
            title: const Text('Section 2: setState Examples'),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const Section2Screen()),
              );
            },
          ),
          ListTile(
            title: const Text('Section 3: Lifting State Up'),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const Section3Screen()),
              );
            },
          ),
          ListTile(
            title: const Text('Section 4: Provider Examples'),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const Section4Screen()),
              );
            },
          ),
          ListTile(
            title: const Text('Section 5: Practical Scenarios & Refactoring'),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const Section5Screen()),
              );
            },
          ),
        ],
      ),
    );
  }
}

// =============================================================================
// SECTION 1: Understanding the Concept of State in Flutter
// =============================================================================

class Section1Screen extends StatelessWidget {
  const Section1Screen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Section 1: Stateless vs Stateful')),
      body: const SingleChildScrollView(
        padding: EdgeInsets.all(16.0),
        child: Column(
          children: [
            // =============================================================
            // TASK 1 SOLUTION: StatelessWidget vs StatefulWidget
            // =============================================================
            Text(
              'Task 1 Solution: StatelessWidget vs StatefulWidget',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            StateProfileCard(),
            SizedBox(height: 16),
            InteractiveProfileCard(),
            SizedBox(height: 20),
            
            // =============================================================
            // TASK 2: ProductCard StatelessWidget
            // =============================================================
            Text(
              'Task 2: ProductCard StatelessWidget',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            ProductCard(productName: 'Flutter Mug', price: 19.99),
            SizedBox(height: 20),
            
            // =============================================================
            // TASK 3 & 4: LikeButton StatefulWidget
            // =============================================================
            Text(
              'Task 3 & 4: LikeButton StatefulWidget',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            LikeButton(),
            SizedBox(height: 20),
            
            // =============================================================
            // TASK 5: UserName Input with StatefulWidget
            // =============================================================
            Text(
              'Task 5: UserName Input',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            UserNameInput(),
          ],
        ),
      ),
    );
  }
}

// =============================================================
// TASK 1 SOLUTION: StatelessWidget
// =============================================================
class StateProfileCard extends StatelessWidget {
  const StateProfileCard({super.key});

  @override
  Widget build(BuildContext context) {
    return const Card(
      child: ListTile(
        leading: Icon(Icons.person),
        title: Text('John Doe'),
        subtitle: Text('john.doe@email.com'),
      ),
    );
  }
}

// =============================================================
// TASK 1 SOLUTION: StatefulWidget
// =============================================================
class InteractiveProfileCard extends StatefulWidget {
  const InteractiveProfileCard({super.key});

  @override
  State<InteractiveProfileCard> createState() => _InteractiveProfileCardState();
}

class _InteractiveProfileCardState extends State<InteractiveProfileCard> {
  @override
  Widget build(BuildContext context) {
    return const Card(
      child: ListTile(
        leading: Icon(Icons.person),
        title: Text('Jane Smith'),
        subtitle: Text('jane.smith@email.com'),
      ),
    );
  }
}

// =============================================================
// TASK 2: ProductCard StatelessWidget
// =============================================================
class ProductCard extends StatelessWidget {
  final String productName;
  final double price;

  const ProductCard({
    super.key,
    required this.productName,
    required this.price,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              productName,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              '\$${price.toStringAsFixed(2)}',
              style: const TextStyle(
                fontSize: 16,
                color: Colors.green,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// =============================================================
// TASK 3 & 4: LikeButton StatefulWidget
// =============================================================
class LikeButton extends StatefulWidget {
  const LikeButton({super.key});

  @override
  State<LikeButton> createState() => _LikeButtonState();
}

class _LikeButtonState extends State<LikeButton> {
  bool _isLiked = false;

  void _toggleLike() {
    setState(() {
      _isLiked = !_isLiked;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: IconButton(
          icon: Icon(
            _isLiked ? Icons.favorite : Icons.favorite_border,
            color: _isLiked ? Colors.red : null,
          ),
          onPressed: _toggleLike,
        ),
        title: Text(_isLiked ? 'Liked' : 'Not Liked'),
      ),
    );
  }
}

// =============================================================
// TASK 5: UserName Input with StatefulWidget
// =============================================================
class UserNameInput extends StatefulWidget {
  const UserNameInput({super.key});

  @override
  State<UserNameInput> createState() => _UserNameInputState();
}

class _UserNameInputState extends State<UserNameInput> {
  String _userName = '';

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextFormField(
              decoration: const InputDecoration(
                labelText: 'Enter your name',
                border: OutlineInputBorder(),
              ),
              onChanged: (value) {
                setState(() {
                  _userName = value;
                });
              },
            ),
            const SizedBox(height: 16),
            Text(
              _userName.isEmpty ? 'No name entered' : 'Hello, $_userName!',
              style: const TextStyle(fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }
}

// =============================================================================
// SECTION 2: Utilizing setState for Simple State Management
// =============================================================================

class Section2Screen extends StatelessWidget {
  const Section2Screen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Section 2: setState Examples')),
      body: const SingleChildScrollView(
        padding: EdgeInsets.all(16.0),
        child: Column(
          children: [
            // =============================================================
            // TASK 1 SOLUTION: Counter with setState
            // =============================================================
            Text(
              'Task 1 Solution: Counter with setState',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            CounterPage(),
            SizedBox(height: 20),
            
            // =============================================================
            // TASK 3: Visibility Toggle
            // =============================================================
            Text(
              'Task 3: Visibility Toggle',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            VisibilityToggle(),
            SizedBox(height: 20),
            
            // =============================================================
            // TASK 4: Item List Manager
            // =============================================================
            Text(
              'Task 4: Item List Manager',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            ItemListManager(),
            SizedBox(height: 20),
            
            // =============================================================
            // TASK 5: Color Box
            // =============================================================
            Text(
              'Task 5: Color Box',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            ColorBox(),
          ],
        ),
      ),
    );
  }
}

// =============================================================
// TASK 1 SOLUTION: Counter with setState
// =============================================================
class CounterPage extends StatefulWidget {
  const CounterPage({super.key});

  @override
  State<CounterPage> createState() => _CounterPageState();
}

class _CounterPageState extends State<CounterPage> {
  int _counter = 0;

  void _incrementCounter() {
    setState(() {
      _counter++;
    });
  }

  void _decrementCounter() {
    setState(() {
      _counter--;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Text(
              'Count: $_counter',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                FloatingActionButton(
                  onPressed: _decrementCounter,
                  mini: true,
                  child: const Icon(Icons.remove),
                ),
                FloatingActionButton(
                  onPressed: _incrementCounter,
                  mini: true,
                  child: const Icon(Icons.add),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// =============================================================
// TASK 3: Visibility Toggle
// =============================================================
class VisibilityToggle extends StatefulWidget {
  const VisibilityToggle({super.key});

  @override
  State<VisibilityToggle> createState() => _VisibilityToggleState();
}

class _VisibilityToggleState extends State<VisibilityToggle> {
  bool _isVisible = true;

  void _toggleVisibility() {
    setState(() {
      _isVisible = !_isVisible;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            ElevatedButton(
              onPressed: _toggleVisibility,
              child: Text(_isVisible ? 'Hide Text' : 'Show Text'),
            ),
            const SizedBox(height: 16),
            if (_isVisible)
              const Text(
                'This text is visible!',
                style: TextStyle(fontSize: 16),
              ),
          ],
        ),
      ),
    );
  }
}

// =============================================================
// TASK 4: Item List Manager
// =============================================================
class ItemListManager extends StatefulWidget {
  const ItemListManager({super.key});

  @override
  State<ItemListManager> createState() => _ItemListManagerState();
}

class _ItemListManagerState extends State<ItemListManager> {
  final List<String> _items = [];
  final TextEditingController _textController = TextEditingController();

  void _addItem() {
    final text = _textController.text.trim();
    if (text.isNotEmpty) {
      setState(() {
        _items.add(text);
        _textController.clear();
      });
    }
  }

  void _removeItem(int index) {
    setState(() {
      _items.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _textController,
                    decoration: const InputDecoration(
                      labelText: 'Enter item',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                ElevatedButton(
                  onPressed: _addItem,
                  child: const Text('Add'),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Container(
              height: 200,
              child: ListView.builder(
                itemCount: _items.length,
                itemBuilder: (context, index) {
                  return ListTile(
                    title: Text(_items[index]),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete, color: Colors.red),
                      onPressed: () => _removeItem(index),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// =============================================================
// TASK 5: Color Box
// =============================================================
class ColorBox extends StatefulWidget {
  const ColorBox({super.key});

  @override
  State<ColorBox> createState() => _ColorBoxState();
}

class _ColorBoxState extends State<ColorBox> {
  Color _boxColor = Colors.grey;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Container(
              width: 200,
              height: 200,
              color: _boxColor,
              child: const Center(
                child: Text(
                  'Color Box',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(
                  onPressed: () {
                    setState(() {
                      _boxColor = Colors.red;
                    });
                  },
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                  child: const Text('Red'),
                ),
                ElevatedButton(
                  onPressed: () {
                    setState(() {
                      _boxColor = Colors.green;
                    });
                  },
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
                  child: const Text('Green'),
                ),
                ElevatedButton(
                  onPressed: () {
                    setState(() {
                      _boxColor = Colors.blue;
                    });
                  },
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
                  child: const Text('Blue'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// =============================================================================
// SECTION 3: Lifting State Up
// =============================================================================

class Section3Screen extends StatelessWidget {
  const Section3Screen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Section 3: Lifting State Up')),
      body: const SingleChildScrollView(
        padding: EdgeInsets.all(16.0),
        child: Column(
          children: [
            // =============================================================
            // TASK 1 SOLUTION: Switch Manager (State Lifting)
            // =============================================================
            Text(
              'Task 1 Solution: Switch Manager',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            SwitchManager(),
            SizedBox(height: 20),
            
            // =============================================================
            // TASK 2: Greeting with State Lifting
            // =============================================================
            Text(
              'Task 2: Greeting with State Lifting',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            GreetingParent(),
            SizedBox(height: 20),
            
            // =============================================================
            // TASK 3: Temperature Converter (Optional)
            // =============================================================
            Text(
              'Task 3: Temperature Converter',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            TemperatureConverter(),
          ],
        ),
      ),
    );
  }
}

// =============================================================
// TASK 1 SOLUTION: Switch Manager (State Lifting)
// =============================================================
class SwitchManager extends StatefulWidget {
  const SwitchManager({super.key});

  @override
  State<SwitchManager> createState() => _SwitchManagerState();
}

class _SwitchManagerState extends State<SwitchManager> {
  bool _isActive = false;

  void _handleSwitchChanged(bool newValue) {
    setState(() {
      _isActive = newValue;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Text(
              'The Switch is: ${_isActive ? "ON" : "OFF"}',
              style: const TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 16),
            InteractiveSwitch(
              isActive: _isActive,
              onChanged: _handleSwitchChanged,
            ),
          ],
        ),
      ),
    );
  }
}

class InteractiveSwitch extends StatelessWidget {
  final bool isActive;
  final ValueChanged<bool> onChanged;

  const InteractiveSwitch({
    super.key,
    required this.isActive,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Switch(
      value: isActive,
      onChanged: onChanged,
    );
  }
}

// =============================================================
// TASK 2: Greeting with State Lifting
// =============================================================
class GreetingParent extends StatefulWidget {
  const GreetingParent({super.key});

  @override
  State<GreetingParent> createState() => _GreetingParentState();
}

class _GreetingParentState extends State<GreetingParent> {
  String _name = "Guest";

  void _updateName(String newName) {
    setState(() {
      _name = newName;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Greeting(name: _name),
            const SizedBox(height: 16),
            TextField(
              decoration: const InputDecoration(
                labelText: 'Enter name',
                border: OutlineInputBorder(),
              ),
              onChanged: _updateName,
            ),
          ],
        ),
      ),
    );
  }
}

class Greeting extends StatelessWidget {
  final String name;

  const Greeting({super.key, required this.name});

  @override
  Widget build(BuildContext context) {
    return Text(
      'Hello, $name!',
      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
    );
  }
}

// =============================================================
// TASK 3: Temperature Converter (Optional)
// =============================================================
class TemperatureConverter extends StatefulWidget {
  const TemperatureConverter({super.key});

  @override
  State<TemperatureConverter> createState() => _TemperatureConverterState();
}

class _TemperatureConverterState extends State<TemperatureConverter> {
  double _celsius = 0.0;

  void _updateCelsius(String value) {
    setState(() {
      _celsius = double.tryParse(value) ?? 0.0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            CelsiusInput(onChanged: _updateCelsius),
            const SizedBox(height: 16),
            FahrenheitDisplay(celsius: _celsius),
          ],
        ),
      ),
    );
  }
}

class CelsiusInput extends StatelessWidget {
  final ValueChanged<String> onChanged;

  const CelsiusInput({super.key, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return TextField(
      decoration: const InputDecoration(
        labelText: 'Celsius',
        border: OutlineInputBorder(),
      ),
      keyboardType: TextInputType.number,
      onChanged: onChanged,
    );
  }
}

class FahrenheitDisplay extends StatelessWidget {
  final double celsius;

  const FahrenheitDisplay({super.key, required this.celsius});

  @override
  Widget build(BuildContext context) {
    final fahrenheit = (celsius * 9 / 5) + 32;
    return Text(
      '${celsius.toStringAsFixed(1)}°C = ${fahrenheit.toStringAsFixed(1)}°F',
      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
    );
  }
}

// =============================================================================
// SECTION 4: Advanced State Management with Provider
// =============================================================================

class Section4Screen extends StatelessWidget {
  const Section4Screen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Section 4: Provider Examples')),
      body: const SingleChildScrollView(
        padding: EdgeInsets.all(16.0),
        child: Column(
          children: [
            // =============================================================
            // TASK 1 SOLUTION: Counter with Provider
            // =============================================================
            Text(
              'Task 1 Solution: Counter with Provider',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            CounterScreen(),
            SizedBox(height: 20),
            
            // =============================================================
            // TASK 2: User Model with Provider
            // =============================================================
            Text(
              'Task 2: User Model with Provider',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            UserProfile(),
            SizedBox(height: 20),
            
            // =============================================================
            // TASK 3: Enhanced Counter with decrement and reset
            // =============================================================
            Text(
              'Task 3: Enhanced Counter',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            EnhancedCounterScreen(),
            SizedBox(height: 20),
            
            // =============================================================
            // TASK 4: Theme Switcher
            // =============================================================
            Text(
              'Task 4: Theme Switcher',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            ThemeSwitcher(),
            SizedBox(height: 20),
            
            // =============================================================
            // TASK 5: Todo List with Provider
            // =============================================================
            Text(
              'Task 5: Todo List with Provider',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            TodoListScreen(),
            SizedBox(height: 20),
            
            // =============================================================
            // TASK 5: Settings Screen
            // =============================================================
            Text(
              'Task 5: Settings Screen',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            SettingsScreen(),
          ],
        ),
      ),
    );
  }
}

// =============================================================
// TASK 1 SOLUTION: Counter Model with Provider
// =============================================================
class CounterModel extends ChangeNotifier {
  int _count = 0;
  int get count => _count;

  void increment() {
    _count++;
    notifyListeners();
  }
}

// =============================================================
// TASK 1 SOLUTION: Counter Screen with Provider
// =============================================================
class CounterScreen extends StatelessWidget {
  const CounterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Consumer<CounterModel>(
              builder: (context, counter, child) => Text(
                'Count: ${counter.count}',
                style: Theme.of(context).textTheme.headlineMedium,
              ),
            ),
            const SizedBox(height: 16),
            FloatingActionButton(
              onPressed: () {
                Provider.of<CounterModel>(context, listen: false).increment();
              },
              child: const Icon(Icons.add),
            ),
          ],
        ),
      ),
    );
  }
}

// =============================================================
// TASK 2: User Model with Provider
// =============================================================
class UserModel extends ChangeNotifier {
  String _username = "Guest";

  String get username => _username;

  void changeUsername(String newName) {
    _username = newName;
    notifyListeners();
  }
}

class UserProfile extends StatelessWidget {
  const UserProfile({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Consumer<UserModel>(
              builder: (context, user, child) => Text(
                'Username: ${user.username}',
                style: const TextStyle(fontSize: 18),
              ),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                Provider.of<UserModel>(context, listen: false)
                    .changeUsername('Admin');
              },
              child: const Text('Change to Admin'),
            ),
          ],
        ),
      ),
    );
  }
}

// =============================================================
// TASK 3: Enhanced Counter with decrement and reset
// =============================================================
class EnhancedCounterScreen extends StatelessWidget {
  const EnhancedCounterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Consumer<CounterModel>(
              builder: (context, counter, child) => Text(
                'Count: ${counter.count}',
                style: Theme.of(context).textTheme.headlineMedium,
              ),
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                FloatingActionButton(
                  onPressed: () {
                    Provider.of<CounterModel>(context, listen: false).decrement();
                  },
                  mini: true,
                  child: const Icon(Icons.remove),
                ),
                FloatingActionButton(
                  onPressed: () {
                    Provider.of<CounterModel>(context, listen: false).reset();
                  },
                  mini: true,
                  child: const Icon(Icons.refresh),
                ),
                FloatingActionButton(
                  onPressed: () {
                    Provider.of<CounterModel>(context, listen: false).increment();
                  },
                  mini: true,
                  child: const Icon(Icons.add),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// Add decrement and reset methods to CounterModel
extension CounterModelExtension on CounterModel {
  void decrement() {
    _count--;
    notifyListeners();
  }

  void reset() {
    _count = 0;
    notifyListeners();
  }
}

// =============================================================
// TASK 4: Theme Model with Provider
// =============================================================
class ThemeModel extends ChangeNotifier {
  bool _isDarkMode = false;

  bool get isDarkMode => _isDarkMode;

  void toggleTheme() {
    _isDarkMode = !_isDarkMode;
    notifyListeners();
  }
}

class ThemeSwitcher extends StatelessWidget {
  const ThemeSwitcher({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeModel>(
      builder: (context, theme, child) => Card(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Dark Mode',
                    style: TextStyle(fontSize: 16),
                  ),
                  Switch(
                    value: theme.isDarkMode,
                    onChanged: (_) => theme.toggleTheme(),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                color: theme.isDarkMode ? Colors.grey[800] : Colors.grey[200],
                child: Text(
                  theme.isDarkMode ? 'Dark Theme' : 'Light Theme',
                  style: TextStyle(
                    color: theme.isDarkMode ? Colors.white : Colors.black,
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// =============================================================
// TASK 5: Todo List Model with Provider
// =============================================================
class TodoListModel extends ChangeNotifier {
  final List<String> _tasks = [];

  List<String> get tasks => _tasks;

  void addTask(String task) {
    _tasks.add(task);
    notifyListeners();
  }

  void removeTask(int index) {
    _tasks.removeAt(index);
    notifyListeners();
  }
}

class TodoListScreen extends StatelessWidget {
  const TodoListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const Text(
              'Todo List',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            _TodoInput(),
            const SizedBox(height: 16),
            _TodoList(),
          ],
        ),
      ),
    );
  }
}

class _TodoInput extends StatefulWidget {
  @override
  State<_TodoInput> createState() => _TodoInputState();
}

class _TodoInputState extends State<_TodoInput> {
  final TextEditingController _controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: TextField(
            controller: _controller,
            decoration: const InputDecoration(
              labelText: 'Enter task',
              border: OutlineInputBorder(),
            ),
          ),
        ),
        const SizedBox(width: 8),
        ElevatedButton(
          onPressed: () {
            final task = _controller.text.trim();
            if (task.isNotEmpty) {
              Provider.of<TodoListModel>(context, listen: false).addTask(task);
              _controller.clear();
            }
          },
          child: const Text('Add'),
        ),
      ],
    );
  }
}

class _TodoList extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Consumer<TodoListModel>(
      builder: (context, todoList, child) {
        return Container(
          height: 200,
          child: ListView.builder(
            itemCount: todoList.tasks.length,
            itemBuilder: (context, index) {
              return ListTile(
                title: Text(todoList.tasks[index]),
                trailing: IconButton(
                  icon: const Icon(Icons.delete, color: Colors.red),
                  onPressed: () => todoList.removeTask(index),
                ),
              );
            },
          ),
        );
      },
    );
  }
}

// =============================================================
// TASK 5: Settings Model with Provider
// =============================================================
class SettingsModel extends ChangeNotifier {
  bool _notificationsEnabled = true;
  double _volumeLevel = 0.7;

  bool get notificationsEnabled => _notificationsEnabled;
  double get volumeLevel => _volumeLevel;

  void setNotificationsEnabled(bool value) {
    _notificationsEnabled = value;
    notifyListeners();
  }

  void setVolumeLevel(double value) {
    _volumeLevel = value;
    notifyListeners();
  }
}

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Consumer<SettingsModel>(
          builder: (context, settings, child) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Settings',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Notifications'),
                    Switch(
                      value: settings.notificationsEnabled,
                      onChanged: settings.setNotificationsEnabled,
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                const Text('Volume Level'),
                Slider(
                  value: settings.volumeLevel,
                  onChanged: settings.setVolumeLevel,
                  min: 0,
                  max: 1,
                  divisions: 10,
                  label: '${(settings.volumeLevel * 100).round()}%',
                ),
                Text('Volume: ${(settings.volumeLevel * 100).round()}%'),
              ],
            );
          },
        ),
      ),
    );
  }
}

// =============================================================================
// SECTION 5: Practical Scenarios & Refactoring
// =============================================================================

class Section5Screen extends StatelessWidget {
  const Section5Screen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Section 5: Practical Scenarios')),
      body: const SingleChildScrollView(
        padding: EdgeInsets.all(16.0),
        child: Column(
          children: [
            // =============================================================
            // TASK 1 SOLUTION: Profile Screen Refactored with Provider
            // =============================================================
            Text(
              'Task 1: Profile Refactored with Provider',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            ProfileScreenRefactored(),
            SizedBox(height: 20),
            
            // =============================================================
            // TASK 2: Favorite Button with Provider
            // =============================================================
            Text(
              'Task 2: Favorite Button with Provider',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            FavoriteButtonWithProvider(),
            SizedBox(height: 20),
            
            // =============================================================
            // TASK 3: Shopping Cart
            // =============================================================
            Text(
              'Task 3: Shopping Cart',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            ProductScreen(),
            SizedBox(height: 20),
            
            // =============================================================
            // TASK 4: Async Data with Provider
            // =============================================================
            Text(
              'Task 4: Async Data with Provider',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            AsyncDataWidget(),
            SizedBox(height: 20),
            
            // =============================================================
            // TASK 5: Settings Screen (Already implemented in Section 4)
            // =============================================================
            Text(
              'Task 5: Settings Screen (See Section 4)',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
          ],
        ),
      ),
    );
  }
}

// =============================================================
// TASK 1: Profile Screen Refactored with Provider
// =============================================================
class ProfileScreenRefactored extends StatelessWidget {
  const ProfileScreenRefactored({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const ProfileHeader(),
            const SizedBox(height: 16),
            const EditButton(),
          ],
        ),
      ),
    );
  }
}

class ProfileHeader extends StatelessWidget {
  const ProfileHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final user = context.watch<UserModel>();
    return Text(
      'User: ${user.username}',
      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
    );
  }
}

class EditButton extends StatelessWidget {
  const EditButton({super.key});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: () {
        context.read<UserModel>().changeName('Bob');
      },
      child: const Text('Change Name to Bob'),
    );
  }
}

// Add changeName method to UserModel
extension UserModelExtension on UserModel {
  void changeName(String newName) {
    _username = newName;
    notifyListeners();
  }
}

// =============================================================
// TASK 2: Favorite Model with Provider
// =============================================================
class FavoriteModel extends ChangeNotifier {
  bool _isFavorited = false;

  bool get isFavorited => _isFavorited;

  void toggleFavorite() {
    _isFavorited = !_isFavorited;
    notifyListeners();
  }
}

class FavoriteButtonWithProvider extends StatelessWidget {
  const FavoriteButtonWithProvider({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Consumer<FavoriteModel>(
          builder: (context, favorite, child) {
            return ListTile(
              leading: IconButton(
                icon: Icon(
                  favorite.isFavorited ? Icons.favorite : Icons.favorite_border,
                  color: favorite.isFavorited ? Colors.red : null,
                ),
                onPressed: favorite.toggleFavorite,
              ),
              title: Text(favorite.isFavorited ? 'Favorited' : 'Not Favorited'),
            );
          },
        ),
      ),
    );
  }
}

// =============================================================
// TASK 3: Shopping Cart Model
// =============================================================
class CartModel extends ChangeNotifier {
  final List<String> _items = [];

  List<String> get items => _items;

  void addItem(String item) {
    _items.add(item);
    notifyListeners();
  }

  void removeItem(int index) {
    _items.removeAt(index);
    notifyListeners();
  }

  void clearCart() {
    _items.clear();
    notifyListeners();
  }
}

class ProductScreen extends StatelessWidget {
  const ProductScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final products = ['Flutter Book', 'Dart Mug', 'Widget T-shirt', 'Provider Cap'];

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const Text(
              'Products',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            ...products.map((product) => ListTile(
                  title: Text(product),
                  trailing: IconButton(
                    icon: const Icon(Icons.add_shopping_cart),
                    onPressed: () {
                      Provider.of<CartModel>(context, listen: false).addItem(product);
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('$product added to cart')),
                      );
                    },
                  ),
                )),
          ],
        ),
      ),
    );
  }
}

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Shopping Cart')),
      body: Consumer<CartModel>(
        builder: (context, cart, child) {
          return Column(
            children: [
              Expanded(
                child: ListView.builder(
                  itemCount: cart.items.length,
                  itemBuilder: (context, index) {
                    return ListTile(
                      title: Text(cart.items[index]),
                      trailing: IconButton(
                        icon: const Icon(Icons.remove_circle, color: Colors.red),
                        onPressed: () => cart.removeItem(index),
                      ),
                    );
                  },
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Total items: ${cart.items.length}',
                      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    ElevatedButton(
                      onPressed: cart.items.isEmpty ? null : cart.clearCart,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red,
                      ),
                      child: const Text('Clear Cart'),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

// =============================================================
// TASK 4: Async Data Model with Provider
// =============================================================
class AsyncDataModel extends ChangeNotifier {
  bool _isLoading = false;
  String _data = '';

  bool get isLoading => _isLoading;
  String get data => _data;

  Future<void> fetchData() async {
    _isLoading = true;
    notifyListeners();

    // Simulate network call
    await Future.delayed(const Duration(seconds: 2));

    _data = 'Fetched user data: John Doe (ID: ${DateTime.now().millisecondsSinceEpoch})';
    _isLoading = false;
    notifyListeners();
  }
}

class AsyncDataWidget extends StatelessWidget {
  const AsyncDataWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Consumer<AsyncDataModel>(
          builder: (context, asyncData, child) {
            return Column(
              children: [
                ElevatedButton(
                  onPressed: asyncData.isLoading ? null : () => asyncData.fetchData(),
                  child: const Text('Fetch Data'),
                ),
                const SizedBox(height: 16),
                if (asyncData.isLoading)
                  const CircularProgressIndicator()
                else if (asyncData.data.isNotEmpty)
                  Text(asyncData.data),
              ],
            );
          },
        ),
      ),
    );
  }
}