import 'package:flutter/material.dart';

class Details extends StatefulWidget {
  final String title;
  final String subtitle;
  final String image;
  final String calories;

  Details({
    Key? key,
    required this.title,
    required this.subtitle,
    required this.image,
    required this.calories,
  }) : super(key: key);

  @override
  State<Details> createState() => _DetailsState();
}

class _DetailsState extends State<Details> {
  String? _selectedOption;

  double get finalPrice {
    double basePrice = double.parse(widget.subtitle);
    if (_selectedOption == 'Rice') {
      return basePrice + 5;
    } else if (_selectedOption == 'Vegetables') {
      return basePrice + 10;
    } else if (_selectedOption == 'Sauce') {
      return basePrice + 3;
    } else if (_selectedOption == 'None') {
      return basePrice += 0;
    }

    return basePrice;
  }

  int get finalCalories {
    int baseCalories = int.parse(widget.calories);

    if (_selectedOption == 'Rice') {
      return baseCalories + 50;
    } else if (_selectedOption == 'Vegetables') {
      return baseCalories + 30;
    } else if (_selectedOption == 'Sauce') {
      return baseCalories + 20;
    }

    return baseCalories;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.title,
          style: TextStyle(
            fontStyle: FontStyle.italic,
            fontSize: 30,
            color: Colors.white,
          ),
        ),
        backgroundColor: Color.fromARGB(255, 212, 9, 9),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Center(
          child: Column(
            children: [
              SizedBox(height: 20),
              Image.asset(widget.image, width: 450, height: 350),
              SizedBox(height: 20),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Price: ',
                    style: TextStyle(fontSize: 24, fontStyle: FontStyle.italic),
                  ),
                  Text(
                    '\$${finalPrice.toStringAsFixed(2)}',
                    style: TextStyle(fontSize: 24, fontStyle: FontStyle.italic),
                  ),
                ],
              ),

              SizedBox(height: 20),

              Text(
                'Calories: ${finalCalories}',
                style: TextStyle(fontSize: 20),
              ),

              SizedBox(height: 20),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Choose Your Extra Topping:',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    ListTile(
                      title: Text('Rice'),
                      leading: Radio<String>(
                        value: 'Rice',
                        groupValue: _selectedOption,
                        onChanged: (value) {
                          setState(() {
                            _selectedOption = value;
                          });
                        },
                      ),
                    ),
                    ListTile(
                      title: Text('Vegetables'),
                      leading: Radio<String>(
                        value: 'Vegetables',
                        groupValue: _selectedOption,
                        onChanged: (value) {
                          setState(() {
                            _selectedOption = value;
                          });
                        },
                      ),
                    ),
                    ListTile(
                      title: Text('Sauce'),
                      leading: Radio<String>(
                        value: 'Sauce',
                        groupValue: _selectedOption,
                        onChanged: (value) {
                          setState(() {
                            _selectedOption = value;
                          });
                        },
                      ),
                    ),
                    ListTile(
                      title: Text('None'),
                      leading: Radio<String>(
                        value: 'None',
                        groupValue: _selectedOption,
                        onChanged: (value) {
                          setState(() {
                            _selectedOption = value;
                          });
                        },
                      ),
                    ),

                    SizedBox(height: 10),
                    Text(
                      'Selected Toppings: ${_selectedOption ?? "None"}',
                      style: TextStyle(
                        fontSize: 16,
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                    Text(
                      '(You Will Be Charged some dollars On The Upgrade Of The Toppings)',
                    ),
                  ],
                ),
              ),

              SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
