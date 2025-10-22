import 'package:flutter/material.dart';
import 'quote.dart';

void main() => runApp(MaterialApp(
  home: QuoteList(),
));

class QuoteList extends StatefulWidget {
  const QuoteList({super.key});

  @override
  State<QuoteList> createState() => _QuoteListState();
}

class _QuoteListState extends State<QuoteList> {

  List<Quote> quotes = [
     Quote("Let's play a game of 'Go Fuck Yourself'. You go first.", "Mike Banning")
    ,Quote("This is Service. We're all that's left.", "Mike Banning")
    ,Quote("I'm the one guy you don't want to fuck with.", "Mike Banning")
  ];

  Widget quoteTemplate(Quote q){
    return Card(
      margin: EdgeInsets.fromLTRB(16.0, 16.0, 16.0, 0.0),
      child: Padding(
        padding: const EdgeInsets.all(18.0),
        child: Column(
          children: [
            Text(
              q.text,
              style: TextStyle(fontSize: 20, color: Colors.grey[600], fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10,),
            Text(
              "- ${q.author}",
              style: TextStyle(fontSize: 12, color: Colors.grey[850]),
            )
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      appBar: AppBar(
        title: Text('Amazing Quotes',style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        backgroundColor: Colors.redAccent,
        centerTitle: true,
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: quotes.map((q) => quoteTemplate(q)).toList(),
      ),
    );
  }
}
