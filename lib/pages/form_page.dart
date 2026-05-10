import 'package:flutter/material.dart';
import 'api_page.dart';

class FormPage extends StatefulWidget {
  @override
  State<FormPage> createState() => _FormPageState();
}

class _FormPageState extends State<FormPage> {

  final _formKey = GlobalKey<FormState>();

  TextEditingController namaController =
      TextEditingController();

  TextEditingController emailController =
      TextEditingController();

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: Text("Form Input"),
      ),

      body: Padding(
        padding: EdgeInsets.all(20),

        child: Form(
          key: _formKey,

          child: Column(
            children: [

              TextFormField(
                controller: namaController,

                decoration: InputDecoration(
                  labelText: "Nama",
                  border: OutlineInputBorder(),
                ),

                validator: (value) {

                  if (value == null || value.isEmpty) {
                    return "Nama tidak boleh kosong";
                  }

                  return null;
                },
              ),

              SizedBox(height: 20),

              TextFormField(
                controller: emailController,

                decoration: InputDecoration(
                  labelText: "Email",
                  border: OutlineInputBorder(),
                ),

                validator: (value) {

                  if (value == null || value.isEmpty) {
                    return "Email tidak boleh kosong";
                  }

                  if (!value.contains("@")) {
                    return "Format email salah";
                  }

                  return null;
                },
              ),

              SizedBox(height: 25),

              ElevatedButton(
                onPressed: () {

                  if (_formKey.currentState!.validate()) {

                    Navigator.push(
                      context,

                      MaterialPageRoute(
                        builder: (_) => ApiPage(
                          nama: namaController.text,
                          email: emailController.text,
                        ),
                      ),
                    );
                  }
                },

                child: Text("Submit"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}