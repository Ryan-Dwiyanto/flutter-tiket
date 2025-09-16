import 'package:flutter/material.dart';
import 'receipt_page.dart';

class PaymentPage extends StatelessWidget {
  final String title;
  final String price;
  final String content;

  const PaymentPage({
    Key? key,
    required this.title,
    required this.price,
    required this.content,
  }) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      appBar: AppBar(
        title: Text(
          "Pembayaran",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            ),
        ),
        centerTitle: true,
      ),
      body: Container(
        width: MediaQuery.of(context).size.width,
        height: MediaQuery.of(context).size.height,
        color: Colors.grey[200],
        child: Column(
          children: [
            SizedBox(height: 20,),
            Container(
              width: MediaQuery.of(context).size.width,
              margin: EdgeInsets.symmetric(horizontal: 20, vertical: 8),
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(15.0),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 4,
                    offset: Offset(0, 2),
                  ),
                ],
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      CircleAvatar(
                        radius: 25,
                        backgroundColor: Colors.grey[200],
                        child: Icon(Icons.receipt_long),
                      ),
                      SizedBox(width: 20,),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("Total Tagihan", style: TextStyle(fontWeight: FontWeight.w400, fontSize: 12),),
                          SizedBox(height: 2,),
                          Text("Rp. $price", style: TextStyle(fontWeight: FontWeight.w600, fontSize: 24),),
                        ],
                      ),
                      
                    ],
                  ),
                  SizedBox(height: 10,),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("Nama Pesanan", style: TextStyle(fontWeight: FontWeight.w400, fontSize: 14),),
                      Text("$title - $content", style: TextStyle(fontWeight: FontWeight.w500, fontSize: 14),),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("Tanggal", style: TextStyle(fontWeight: FontWeight.w400, fontSize: 14),),
                      Text("25 Mei 2025", style: TextStyle(fontWeight: FontWeight.w500, fontSize: 14),),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(height: 10,),
            Align(
              alignment: Alignment.centerLeft,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20,),
                child: Text("Pilih Metode Pembayaran", style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14),),
              ),
            ),
            SizedBox(height: 5,),
            buildCard(icon: Icons.money, type: "Tunai", bgColor: Colors.green),
            buildCard(icon: Icons.credit_card, type: "Kartu Kredit", bgColor: Colors.purple),
            buildCard(icon: Icons.qr_code, type: "QRIS", bgColor: Colors.blue),
            SizedBox(height: 20,),
            Align(
              alignment: Alignment.centerLeft,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20,),
                child: Text("Punya Pertanyaan?", style: TextStyle(fontWeight: FontWeight.w600, fontSize: 12),),
              ),
            ),
            SizedBox(height: 5,),
            Container(
              width: MediaQuery.of(context).size.width,
              margin: EdgeInsets.symmetric(horizontal: 20, vertical: 8),
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(15.0),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 4,
                    offset: Offset(0, 2),
                  ),
                ],
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.question_mark_rounded,
                    color: Colors.blue,
                  ),
                  SizedBox(width: 10,),
                  Text("Hubungi Admin untuk bantuan\npembayaran", style: TextStyle(fontSize: 14)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
    Widget buildCard({
    required IconData icon,
    required String type,
    required Color? bgColor,
  }) {
    return Builder(
      builder: (context) => GestureDetector(
        onTap: () {
          Navigator.push(context, MaterialPageRoute(builder: (context) => ReceiptPage(
            type: type,
          )));
        },
        child: Container(
          width: MediaQuery.of(context).size.width,
          margin: EdgeInsets.symmetric(horizontal: 20, vertical: 8),
          padding: EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(15.0),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 4,
                offset: Offset(0, 2),
              ),
            ],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(
                    icon,
                    color: bgColor,
                  ),
                  SizedBox(width: 10),
                  Text(content, style: TextStyle(fontSize: 14)),
                ],
              ),
              Icon(Icons.arrow_forward_ios),
            ],
          ),
        ),
      ),
    );
  }
}
