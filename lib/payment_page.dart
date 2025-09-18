import 'package:flutter/material.dart';
import 'receipt_page.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:flutter/services.dart';

class PaymentPage extends StatefulWidget {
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
  State<PaymentPage> createState() => _PaymentPageState();
}

class _PaymentPageState extends State<PaymentPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      appBar: AppBar(
        title: Text(
          "Pembayaran",
          style: GoogleFonts.poppins(
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: Container(
        width: MediaQuery.of(context).size.width,
        height: MediaQuery.of(context).size.height,
        color: Colors.grey[200],
        child: SingleChildScrollView(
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
                          child: Image.asset('assets/logos/Vector.png', fit: BoxFit.cover),
                        ),
                        SizedBox(width: 20,),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text("Total Tagihan", style: GoogleFonts.poppins(fontWeight: FontWeight.w400, fontSize: 12),),
                            SizedBox(height: 2,),
                            Text("Rp. ${widget.price}", style: GoogleFonts.poppins(fontWeight: FontWeight.w600, fontSize: 24),),
                          ],
                        ),
                      ],
                    ),
                    SizedBox(height: 10,),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text("Nama Pesanan", style: GoogleFonts.poppins(fontWeight: FontWeight.w400, fontSize: 12),),
                        Text("${widget.title} - ${widget.content}", style: GoogleFonts.poppins(fontWeight: FontWeight.w500, fontSize: 12),),
                      ],
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text("Tanggal", style: GoogleFonts.poppins(fontWeight: FontWeight.w400, fontSize: 12),),
                        Text(
                          DateFormat('dd MMMM yyyy').format(DateTime.now()),
                          style: GoogleFonts.poppins(
                            fontWeight: FontWeight.w500,
                            fontSize: 12,
                          ),
                        ),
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
                  child: Text("Pilih Metode Pembayaran", style: GoogleFonts.poppins(fontWeight: FontWeight.w600, fontSize: 14),),
                ),
              ),
              SizedBox(height: 5,),
              buildCard(icon: "Tunai", type: "Tunai (Cash)", bgColor: Colors.green, Dialog: () => _showCashPaymentDialog(context)),
              buildCard(icon: "KartuKredit", type: "Kartu Kredit", bgColor: Colors.purple, Dialog: () => _showCardPaymentDialog(context)),
              buildCard(icon: "Qris", type: "QRIS / QR Pay", bgColor: Colors.blue, Dialog: () => _showQrisPaymentDialog(context)),
              SizedBox(height: 20,),
              Align(
                alignment: Alignment.centerLeft,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20,),
                  child: Text("Punya Pertanyaan?", style: GoogleFonts.poppins(fontWeight: FontWeight.w600, fontSize: 12),),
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
                    Image.asset('assets/icons/QuestionMarkRounded.png', width: 24, height: 24, color: Colors.blue,),
                    SizedBox(width: 10,),
                    Flexible(
                      child: Text(
                        "Hubungi Admin untuk bantuan pembayaran",
                        style: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w400),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        )
      ),
    );
  }

  Widget buildCard({
    required String icon,
    required String type,
    required Color? bgColor,
    required Function() Dialog
  }) {
    return Builder(
      builder: (context) => GestureDetector(
        onTap: Dialog,
        child: Container(
          width: MediaQuery.of(context).size.width,
          margin: EdgeInsets.symmetric(horizontal: 20, vertical: 8),
          padding: EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(15.0),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.2),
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
                  Image.asset("assets/icons/${icon.toString().split('.').last}.png", width: 30, height: 30),
                  SizedBox(width: 10),
                  Text(type, style: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w500),),
                ],
              ),
              Icon(Icons.arrow_forward_ios, color: Colors.grey[400],),
            ],
          ),
        ),
      ),
    );
  }

  void _showCashPaymentDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => CostumDialog(
        contentDialog: "Jika pembayaran telah diterima, klik button konfirmasi pembayaran untuk menyelesaikan transaksi",
        titleDialog: "Pembayaran Tunai",
        type: "Pembayaran Tunai",
        image: "PembayaranTunai",
      ),
    );
  }

  void _showCardPaymentDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => CostumDialog(
        contentDialog: "Pastikan nominal dan tujuan pembayaran sudah benar sebelum melanjutkan.",
        titleDialog: "Transfer Pembayaran",
        type: "Pembayaran Kartu Kredit",
        image: "PembayaranKartuKredit",
        withNoCard: true,
      ),
    );
  }

  void _showQrisPaymentDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => CostumDialog(
        contentDialog: "Gunakan aplikasi e-wallet atau mobile banking untuk scan QR di atas dan selesaikan pembayaran",
        titleDialog: "Scan QR Untuk Pembayaran",
        type: "Pembayaran QRIS",
        image: "PembayaranQris",
      ),
    );
  }

  Widget CostumDialog({
    required String type,
    required String titleDialog,
    required String contentDialog,
    required String image,
    bool withNoCard = false,
  }) {
    return Builder(
      builder: (context) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15.0)),
        backgroundColor: Colors.white,
        child: Container(
          padding: EdgeInsets.all(15),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: <Widget>[
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(type, style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w600, color: Colors.blue),),
                  GestureDetector(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    child: Icon(Icons.close, color: Colors.grey[400],),
                  ),
                ],
              ),
              SizedBox(height: 7,),
              Container(
                padding: EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Image.asset("assets/images/${image.toString().split('.').last}.png", width: 100, height: 100),
                    SizedBox(height: 25,),
                    if (withNoCard) ...[
                      Container(
                        width: double.infinity,
                        padding: EdgeInsets.all(7),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(15.0),
                          border: Border.all(color: Colors.blue.shade400),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text("1234 5678 9012 3456", style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w400),),
                            GestureDetector(
                              onTap: () {
                                Clipboard.setData(ClipboardData(text: "1234 5678 9012 3456"));
                              },
                              child: Container(
                                padding: EdgeInsets.all(10),
                                decoration: BoxDecoration(
                                  color: Colors.blue.withOpacity(0.1),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Row(
                                  children: [
                                    Icon(Icons.copy, size: 16, color: Colors.blue,),
                                    SizedBox(width: 5,),
                                    Text("Salin", style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w500, color: Colors.blue),),
                                  ],
                                )
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 15,),
                    ],
                    Text(titleDialog, textAlign: TextAlign.center, style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w600),),
                    SizedBox(height: 5,),
                    Text(contentDialog, textAlign: TextAlign.center, style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.w400),),
                    SizedBox(height: 15,),
                    GestureDetector(
                      onTap: () {
                        Navigator.push(context, MaterialPageRoute(builder: (context) => ReceiptPage(
                          title: " ${widget.title}",
                          content: " ${widget.content}",
                          price: "Rp. ${widget.price}",
                        )));
                      },
                      child: Container(
                        width: double.infinity,
                        padding: EdgeInsets.all(15),
                        decoration: BoxDecoration(
                          color: Colors.blue,
                          borderRadius: BorderRadius.circular(15.0),
                        ),
                        child: Center(
                          child: Text("Konfirmasi Pembayaran", style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.w600, color: Colors.white),),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
