import 'package:flutter/material.dart';
import 'summary_screen.dart';

class CurrencyInputScreen extends StatefulWidget {
  const CurrencyInputScreen({super.key});

  @override
  State<CurrencyInputScreen> createState() => _CurrencyInputScreenState();
}

class _CurrencyInputScreenState extends State<CurrencyInputScreen> {
  final TextEditingController usdController = TextEditingController();
  final TextEditingController cadController = TextEditingController();

  static const double exchangeRate = 1.35; // 1 USD = 1.35 CAD

  bool _isUpdating = false;
  String errorMessage = '';

  @override
  void initState() {
    super.initState();

    usdController.addListener(_onUsdChanged);
    cadController.addListener(_onCadChanged);
  }

  void _onUsdChanged() {
    if (_isUpdating) return;

    final text = usdController.text.trim();

    if (text.isEmpty) {
      _isUpdating = true;
      cadController.clear();
      _isUpdating = false;

      setState(() {
        errorMessage = '';
      });
      return;
    }

    final value = double.tryParse(text);

    if (value == null) {
      setState(() {
        errorMessage = 'Please enter a valid numeric USD value.';
      });
      return;
    }

    final cadValue = value * exchangeRate;

    _isUpdating = true;
    cadController.text = cadValue.toStringAsFixed(2);
    _isUpdating = false;

    setState(() {
      errorMessage = '';
    });
  }

  void _onCadChanged() {
    if (_isUpdating) return;

    final text = cadController.text.trim();

    if (text.isEmpty) {
      _isUpdating = true;
      usdController.clear();
      _isUpdating = false;

      setState(() {
        errorMessage = '';
      });
      return;
    }

    final value = double.tryParse(text);

    if (value == null) {
      setState(() {
        errorMessage = 'Please enter a valid numeric CAD value.';
      });
      return;
    }

    final usdValue = value / exchangeRate;

    _isUpdating = true;
    usdController.text = usdValue.toStringAsFixed(2);
    _isUpdating = false;

    setState(() {
      errorMessage = '';
    });
  }

  void _goToSummary() {
    final usdText = usdController.text.trim();
    final cadText = cadController.text.trim();

    if (usdText.isEmpty && cadText.isEmpty) {
      setState(() {
        errorMessage = 'Please enter a value in USD or CAD before continuing.';
      });
      return;
    }

    final usdValue = double.tryParse(usdText);
    final cadValue = double.tryParse(cadText);

    if ((usdText.isNotEmpty && usdValue == null) ||
        (cadText.isNotEmpty && cadValue == null)) {
      setState(() {
        errorMessage = 'Only numeric values are allowed.';
      });
      return;
    }

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => SummaryScreen(
          usdAmount: usdValue ?? 0.0,
          cadAmount: cadValue ?? 0.0,
          exchangeRate: exchangeRate,
        ),
      ),
    );
  }

  @override
  void dispose() {
    usdController.dispose();
    cadController.dispose();
    super.dispose();
  }

  Widget _buildTextField({
    required String label,
    required TextEditingController controller,
    required String hint,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: const TextInputType.numberWithOptions(decimal: true),
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Currency Converter'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const SizedBox(height: 20),

            _buildTextField(
              label: 'USD',
              controller: usdController,
              hint: 'Enter amount in USD',
            ),

            const SizedBox(height: 20),

            _buildTextField(
              label: 'CAD',
              controller: cadController,
              hint: 'Enter amount in CAD',
            ),

            const SizedBox(height: 20),

            if (errorMessage.isNotEmpty)
              Text(
                errorMessage,
                style: const TextStyle(
                  color: Colors.red,
                  fontSize: 14,
                ),
              ),

            const SizedBox(height: 30),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _goToSummary,
                child: const Text('Go to Summary'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
