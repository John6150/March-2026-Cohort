import 'package:first_project/main.dart';
import 'package:flutter/material.dart';

class DetailsPage extends StatefulWidget {
  const DetailsPage({super.key});

  @override
  State<DetailsPage> createState() => _DetailsPageState();
}

class _DetailsPageState extends State<DetailsPage> {
  @override
  Widget build(BuildContext context) {
    final data = ModalRoute.of(context)?.settings.arguments as Product;

    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Details Page'),
          leading: InkWell(
            onTap: () => Navigator.pop(context),
            // onTap: () => Navigator.of(context).pop(),
            child: Icon(Icons.car_crash),
          ),
        ),
        body: Center(
          child: PageView(
            // controller: ,
            children: [
              Container(
                color: Colors.red,
                child: Center(
                  child: Text(
                    'This is the details page for ${data.name} with a price of \$${data.price}',
                    style: TextStyle(fontSize: 20, color: Colors.white),
                  ),
                ),
              ),
              Container(
                color: Colors.green,
                child: Center(
                  child: Text(
                    'This is the details page for ${data.name} with a price of \$${data.price}',
                    style: TextStyle(fontSize: 20, color: Colors.white),
                  ),
                ),
              ),
              Container(
                color: Colors.blue,
                child: Center(
                  child: Text(
                    'This is the details page for ${data.name} with a price of \$${data.price}',
                    style: TextStyle(fontSize: 20, color: Colors.white),
                  ),
                ),
              ),
            ],
          ),
          // Text(
          //   'This is the details page for ${data.name} with a price of \$${data.price}',
          // ),
        ),
      ),
    );
  }
}
