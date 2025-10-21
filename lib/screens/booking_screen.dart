import 'package:flutter/material.dart';
import 'package:flutter_app/models/camping_type.dart';
import 'package:flutter_app/providers/campsite_provider.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

class BookingScreen extends StatefulWidget {
  final String campingTypeId;

  const BookingScreen({super.key, required this.campingTypeId});

  @override
  State<BookingScreen> createState() => _BookingScreenState();
}

class _BookingScreenState extends State<BookingScreen> {
  DateTime? _selectedDate;
  int _numberOfPeople = 1;

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate ?? DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2101),
    );
    if (picked != null && picked != _selectedDate) {
      setState(() {
        _selectedDate = picked;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final campsite =
        Provider.of<CampsiteProvider>(context, listen: false).findById(widget.campingTypeId);

    if (campsite == null) {
      return Scaffold(
        appBar: AppBar(),
        body: const Center(child: Text('Campsite not found!')),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Book Your Stay'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSectionTitle(context, 'Campsite'),
            const SizedBox(height: 8),
            Text(campsite.name, style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 24),
            _buildSectionTitle(context, 'Select Date'),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: Text(
                    _selectedDate == null
                        ? 'No date chosen!'
                        : DateFormat.yMMMd().format(_selectedDate!),
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.calendar_today),
                  onPressed: () => _selectDate(context),
                ),
              ],
            ),
            const SizedBox(height: 24),
            _buildSectionTitle(context, 'Number of People'),
            const SizedBox(height: 8),
            Row(
              children: [
                IconButton(
                  icon: const Icon(Icons.remove),
                  onPressed: () {
                    if (_numberOfPeople > 1) {
                      setState(() {
                        _numberOfPeople--;
                      });
                    }
                  },
                ),
                Text('$_numberOfPeople', style: Theme.of(context).textTheme.titleLarge),
                IconButton(
                  icon: const Icon(Icons.add),
                  onPressed: () {
                    setState(() {
                      _numberOfPeople++;
                    });
                  },
                ),
              ],
            ),
            const SizedBox(height: 32),
            const Divider(),
            const SizedBox(height: 16),
            _buildBookingSummary(context, campsite),
          ],
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            padding: const EdgeInsets.symmetric(vertical: 16),
            textStyle: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          onPressed: (_selectedDate == null)
              ? null // Disable button if date is not selected
              : () {
                  // TODO: Proceed to payment
                },
          child: const Text('Proceed to Payment'),
        ),
      ),
    );
  }

  Widget _buildSectionTitle(BuildContext context, String title) {
    return Text(
      title,
      style: Theme.of(context).textTheme.titleMedium?.copyWith(color: Colors.grey[600]),
    );
  }

  Widget _buildBookingSummary(BuildContext context, CampingType campsite) {
    final currencyFormat = NumberFormat.currency(locale: 'ko_KR', symbol: '₩');
    final totalPrice = campsite.price * _numberOfPeople;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Summary', style: Theme.of(context).textTheme.headlineSmall),
        const SizedBox(height: 16),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text('Price per night:'),
            Text(currencyFormat.format(campsite.price)),
          ],
        ),
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text('Guests:'),
            Text('$_numberOfPeople'),
          ],
        ),
        const SizedBox(height: 8),
        const Divider(),
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('Total Price:', style: Theme.of(context).textTheme.titleLarge),
            Text(
              currencyFormat.format(totalPrice),
              style: Theme.of(context).textTheme.titleLarge?.copyWith(color: Theme.of(context).primaryColor),
            ),
          ],
        ),
      ],
    );
  }
}
