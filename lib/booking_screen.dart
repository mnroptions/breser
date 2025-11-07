
import 'package:flutter/material.dart';
import 'availability_service.dart';
class BookingScreen extends StatefulWidget {
  @override
  _BookingScreenState createState() => _BookingScreenState();
}

class _BookingScreenState extends State<BookingScreen> {
  final _formKey = GlobalKey<FormState>();
  final _availabilityService = AvailabilityService();
  String? _name;
  String? _email;
  DateTime? _checkInDate;
  DateTime? _checkOutDate;
  String? _roomType;
  int? _numberOfGuests;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Book a Room'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: <Widget>[
              TextFormField(
                decoration: InputDecoration(labelText: 'Name'),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter your name';
                  }
                  return null;
                },
                onSaved: (value) {
                  _name = value;
                },
              ),
              TextFormField(
                decoration: InputDecoration(labelText: 'Email'),
                validator: (value) {
                  if (value == null || value.isEmpty || !value.contains('@')) {
                    return 'Please enter a valid email';
                  }
                  return null;
                },
                onSaved: (value) {
                  _email = value;
                },
              ),
              SizedBox(height: 20),
              Text('Check-in Date: ${_checkInDate != null ? _checkInDate!.toLocal() : 'Not set'}'),
              ElevatedButton(
                child: Text('Select Check-in Date'),
                onPressed: () async {
                  final pickedDate = await showDatePicker(
                    context: context,
                    initialDate: DateTime.now(),
                    firstDate: DateTime.now(),
                    lastDate: DateTime(2101),
                  );
                  if (pickedDate != null && pickedDate != _checkInDate) {
                    setState(() {
                      _checkInDate = pickedDate;
                    });
                  }
                },
              ),
              SizedBox(height: 20),
              Text('Check-out Date: ${_checkOutDate != null ? _checkOutDate!.toLocal() : 'Not set'}'),
              ElevatedButton(
                child: Text('Select Check-out Date'),
                onPressed: () async {
                  final pickedDate = await showDatePicker(
                    context: context,
                    initialDate: _checkInDate ?? DateTime.now(),
                    firstDate: _checkInDate ?? DateTime.now(),
                    lastDate: DateTime(2101),
                  );
                  if (pickedDate != null && pickedDate != _checkOutDate) {
                    setState(() {
                      _checkOutDate = pickedDate;
                    });
                  }
                },
              ),
              DropdownButtonFormField<String>(
                value: _roomType,
                decoration: InputDecoration(labelText: 'Room Type'),
                items: ['Single', 'Double', 'Suite'].map((String value) {
                  return DropdownMenuItem<String>(
                    value: value,
                    child: Text(value),
                  );
                }).toList(),
                onChanged: (newValue) {
                  setState(() {
                    _roomType = newValue;
                  });
                },
                validator: (value) => value == null ? 'Please select a room type' : null,
              ),
              TextFormField(
                decoration: InputDecoration(labelText: 'Number of Guests'),
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value == null || value.isEmpty || int.tryParse(value) == null || int.parse(value) <= 0) {
                    return 'Please enter a valid number of guests';
                  }
                  return null;
                },
                onSaved: (value) {
                  _numberOfGuests = int.parse(value!);
                },
              ),
              SizedBox(height: 20),
              ElevatedButton(
                child: Text('Book Now'),
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    _formKey.currentState!.save();
                    if (_roomType != null &&
                        _checkInDate != null &&
                        _checkOutDate != null &&
                        _numberOfGuests != null) {
                      final isAvailable = _availabilityService.isRoomAvailable(
                        _roomType!,
                        _checkInDate!,
                        _checkOutDate!,
                        _numberOfGuests!,
                      );
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(isAvailable ? 'Booking successful!' : 'Room not available for the selected dates.'),
                        ),
                      );
                    }
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
