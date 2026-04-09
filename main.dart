import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

void main() {
  runApp(MyApp());
}

class Transaction {
  String name;
  String pan;
  double amount;
  double tds;
  double net;
  String date;

  Transaction(this.name, this.pan, this.amount)
      : tds = amount * 0.01,
        net = amount - (amount * 0.01),
        date = DateFormat('dd-MM-yyyy').format(DateTime.now());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Crypto TDS Ledger India',
      theme: ThemeData(primarySwatch: Colors.green),
      home: HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<Transaction> transactions = [];

  final name = TextEditingController();
  final pan = TextEditingController();
  final amount = TextEditingController();

  void addTransaction() {
    if (name.text.isEmpty || pan.text.isEmpty || amount.text.isEmpty) return;

    setState(() {
      transactions.add(Transaction(
        name.text,
        pan.text,
        double.parse(amount.text),
      ));
    });

    name.clear();
    pan.clear();
    amount.clear();
  }

  double totalTDS() {
    return transactions.fold(0, (sum, t) => sum + t.tds);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Crypto TDS Ledger India")),
      body: Padding(
        padding: EdgeInsets.all(10),
        child: Column(
          children: [
            TextField(controller: name, decoration: InputDecoration(labelText: "Customer Name")),
            TextField(controller: pan, decoration: InputDecoration(labelText: "PAN")),
            TextField(controller: amount, decoration: InputDecoration(labelText: "Amount"), keyboardType: TextInputType.number),

            SizedBox(height: 10),

            ElevatedButton(
              onPressed: addTransaction,
              child: Text("Add Transaction"),
            ),

            SizedBox(height: 10),

            Text("Total TDS: ₹${totalTDS().toStringAsFixed(2)}"),

            Expanded(
              child: ListView.builder(
                itemCount: transactions.length,
                itemBuilder: (context, index) {
                  var t = transactions[index];
                  return Card(
                    child: ListTile(
                      title: Text("${t.name} - ₹${t.amount}"),
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("PAN: ${t.pan}"),
                          Text("TDS: ₹${t.tds} | Net: ₹${t.net}"),
                          Text("Date: ${t.date}"),
                          Text(
                            "1% TDS deducted u/s 194S. Customer can claim this in ITR. "
                            "TDS will be deposited at month end.",
                            style: TextStyle(fontSize: 12),
                          ),
                        ],
                      ),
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