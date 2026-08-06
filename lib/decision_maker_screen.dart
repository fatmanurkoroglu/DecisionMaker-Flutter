import 'package:flutter/material.dart';

class DecisionMakerScreen extends StatefulWidget {
  const DecisionMakerScreen({super.key});

  @override
  State<DecisionMakerScreen> createState() => _DecisionMakerScreenState();
}

class _DecisionMakerScreenState extends State<DecisionMakerScreen> {
  final List<String> options = ['Sinema', 'Valorant', 'Gitar'];

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(32),
              decoration: BoxDecoration(), //!
              child: Column(
                children: [
                  Text(
                    'DECISION',
                    style: TextStyle(fontSize: 32, color: Colors.black),
                  ),
                  SizedBox(height: 16),
                  ElevatedButton(onPressed: () {}, child: Text('Choose')),
                ],
              ),
            ),
            SizedBox(height: 32),
            Container(
              decoration: BoxDecoration(), //!
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(
                    child: TextField(
                      maxLength: 25,
                      decoration: InputDecoration(hintText: 'Add an option'),
                    ),
                  ),
                  SizedBox(width: 4),
                  IconButton(
                    onPressed: () {},
                    icon: Icon(
                      Icons.add_circle_sharp,
                      size: 48,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
            //TODO: Bir sonraki session'da bura için card ögeleri yap, listeye göre onları oluştur. Daha sonra ise textfiesd'dan aldıımız bilgiler ile bu listeye eleman ekleyceiz
            Expanded(
              child: ListView.builder(
                itemBuilder: (ctx, index) {
                  return;
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
