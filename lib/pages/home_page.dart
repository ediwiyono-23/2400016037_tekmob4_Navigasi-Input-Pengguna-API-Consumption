import 'package:flutter/material.dart';
import 'form_page.dart';
import 'api_page.dart';

class HomePage extends StatelessWidget {

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: Text("Halaman Utama"),
      ),

      body: Padding(
        padding: EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment:
              CrossAxisAlignment.stretch,

          children: [

            // BUTTON KE FORM
            ElevatedButton(
              onPressed: () {

                Navigator.push(
                  context,

                  MaterialPageRoute(
                    builder: (_) => FormPage(),
                  ),
                );
              },

              child: Text(
                "Ke Halaman Form",
              ),
            ),

            SizedBox(height: 15),

            // BUTTON LIHAT HISTORY
            OutlinedButton(
              onPressed: () {

                Navigator.push(
                  context,

                  MaterialPageRoute(
                    builder: (_) => ApiPage(
                      nama: "History",
                      email: "Data API",
                    ),
                  ),
                );
              },

              child: Text(
                "Lihat History",
              ),
            ),

            SizedBox(height: 30),

            // JUDUL GESTURE
            Text(
              "Gesture Detector",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            SizedBox(height: 15),

            // GESTURE DETECTOR
            GestureDetector(

              onTap: () {

                ScaffoldMessenger.of(context)
                    .showSnackBar(

                  SnackBar(
                    content: Text(
                      "Container ditekan",
                    ),
                  ),
                );
              },

              onLongPress: () {

                ScaffoldMessenger.of(context)
                    .showSnackBar(

                  SnackBar(
                    content: Text(
                      "Tekan lama berhasil",
                    ),
                  ),
                );
              },

              child: Container(
                padding: EdgeInsets.all(30),

                decoration: BoxDecoration(
                  color: Colors.blue,
                  borderRadius:
                      BorderRadius.circular(15),
                ),

                child: Center(
                  child: Text(
                    "Klik Saya",

                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}