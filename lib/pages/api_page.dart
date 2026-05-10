import 'package:flutter/material.dart';

class ApiPage extends StatelessWidget {

  final String nama;
  final String email;

  const ApiPage({
    super.key,
    required this.nama,
    required this.email,
  });

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: Text("Data API"),
      ),

      body: Padding(
        padding: EdgeInsets.all(20),

        child: Card(
          elevation: 5,

          child: Padding(
            padding: EdgeInsets.all(20),

            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [

                Text(
                  "Data Dari Form",
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                SizedBox(height: 25),

                Row(
                  children: [

                    Text(
                      "Nama : ",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    Text(nama),
                  ],
                ),

                SizedBox(height: 15),

                Row(
                  children: [

                    Text(
                      "Email : ",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    Text(email),
                  ],
                ),

                SizedBox(height: 30),

                ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },

                  child: Text("Kembali"),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}