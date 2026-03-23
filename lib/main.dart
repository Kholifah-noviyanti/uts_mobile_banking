import 'package:flutter/material.dart';

void main(){
  runApp(const MyBcaApp());
}

class MyBcaApp extends StatelessWidget{
  const MyBcaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false, home: Scaffold(
        appBar: AppBar(title: const Text("myBCA Clone UTS-NOVIYANTI")),
        body:const Center(child: Text("Ini Punya Novi")),
      ),

    );
  }
}
class HomeScreen extends StatelessWidget{
  const HomeScreen({super.key});

  //warna-warna utama khas myBCA
  final Color bcaBlue =const Color(0xFF0060AF);
  final Color bcaAccent =const Color(0xFFF8F1FF);//Biru muda untuk seksi

  @override
  Widget build(BuildContext){
    return Scaffold(
      //---APPBAR BIRU(Top Bar)---
      appBar:AppBar(
        backgroundColor:bcaBlue,
        elevation: 0,
        centerTitle: false,
        title: const Text(
          "myBCA",
          style:TextStyle(
            color:Colors.white,
            fontSize: 22,
            fontWeight: FontWeight.bold,
            fontStyle: FontStyle.italic,

          ),
        ),
        actions: [
          IconButton(
            onPressed: (){},
            icon: const Icons(Icons.settings_outlined,color:Colors.white),

          ),
          IconButton(
            onPressed: (){},
            icon: const Icon(Icons.logout,color:Colors.white),
          ),
        ],
      ),
      body:SingleChildScrollView(
        //Menambahkan scroll agar tidak tertutup jika layar kecil
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            //---HEADER BIRU & SALUAN NAMA---
            Container(
              width: double.infinity,
              color:bcaBlue,
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
              child: const Text(
                "HALLO,SITI KHOLIFAH N"//Pastikan namanya sesuai
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),
            ),
            //---3. KARTU INFORMASI SALDO(CARD)--
            //Materi pertemuan 3:Container, Row, Column, Decoration
            Container(
              margin: const EdgeInsets.all(16),
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(15),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 10,
                    offset: const Offset(0, 5),
                    ),
                  ],
                 ),
                 child: Column(
                  children: [
                    Row(
                      children: [
                        Text(
                          "Rekening 901415380510",
                          style: TextStyle(color: Colors.cyan[800], fontSize: 13),
                          ),
                          const Icon(
                            Icons.keyboard_arrow_down,
                            size: 18,
                            color: Colors.cyan,
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "lDR",
                                style: TextStyle(fontSize: 12, color: Colors.grey),
                                ),
                                Text(
                                  "100.000.000", // contoh saldo
                                  style: TextStyle(fontSize: 24,
                                  fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                             ),
                             Icon(Icons.visibility_outlined,color: Colors.grey[400]),
                          ],
                         ),
                       ],
                     ),
                   ),
                   
                   // 4.SEKSI MENU UTAMA(GRID 1)
                   //Materi Pertemuan4: List & Grid(GridView)
                   Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: GridView.count(shrinkWrap: true,
                    physics: conts NeverScrollabeScrollPhysics(), //Mematikan scrol Grid agar Column utama yang scroll
                    crossAxisCount: 4,
                    mainAxisSpacing: 20,
                    children: [
                      _buildMenuIcon(Icons.swap_horiz,"Transfer", Colors.blue,),
                      _buildMenuIcon(Icons.account_balance,"Deposito", Colors.orange,),
                      _buildMenuIcon(Icons.trending_up,"Welma", Colors.teal,),
                      _buildMenuIcon(Icons.event_note,"Transaksi\nTerjadwal", Colors.purple,),
                      _buildMenuIcon(Icons.description,"e-Statment", Colors.lightBlue,),
                      _buildMenuIcon(Icons.credit_card,"Kredit", Colors.deepOrange,),
                      _buildMenuIcon(Icons.wallet,"Flazz", Colors.indigo),
                      _buildMenuIcon(Icons.more_horiz,"Lainnya", Colors.grey),                      
                    ],
                   ),
                  ),
                  const SizedBox(height: 20),
                  const Divider(thickness: 8, color: Color(0xFFEEEEEE)),

                  //---6. SEKSE TRANSAKSI FAVORIT---
                  _buildsectionTitle("TRANSAKSI FAVORIT"),
                  const SizedBox(
                    height: 100,
                ),//Memberi spasi dibawah agar tidak tertutup Navbar
             ],
           ),
         ),
         
         //---7. BOTTOM NAVIGATION BAR(Navigasi Bawah)
  }
}


  


  
