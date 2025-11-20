import 'package:flutter/material.dart';
import '../models/product.dart';
import '../widgets/product_card.dart';
import 'product_detail_screen.dart';

class ProductListScreen extends StatelessWidget {
  final String category;

  const ProductListScreen({super.key, required this.category});

  final List<Product> products = const [
    Product(
      name: "Hoodie Streetwear X-Series 2024",
      price: "Rp199.000",
      category: "Fashion",
      imageUrl:
          "https://img.lazcdn.com/g/p/da2a533d7b8bf08ae934914bcbe11311.jpg_960x960q80.jpg_.webp",
      desc: "Hoodie fleece premium cutting oversize, cocok dipakai harian.",
    ),
    Product(
      name: "Sepatu Compass Velocity Black Original",
      price: "Rp479.000",
      category: "Fashion",
      imageUrl:
          "https://down-id.img.susercontent.com/file/id-11134207-7rbk5-m9fr1wwiw7ma6c.webp",
      desc:
          "Sneakers ringan dengan desain modern, cocok aktivitas outdoor dan kasual.",
    ),
    Product(
      name: "Classic Denim Jacket Retro Edition",
      price: "Rp349.000",
      category: "Fashion",
      imageUrl:
          "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQpXKjmo43pouvK2bb58uztqh-IRyVZa4KCWIoEXMJvMs5zZrGY2jiW15d54RkpGOq_FC4&usqp=CAU",
      desc:
          "Jaket denim timeless dengan stitching premium dan washable fabric.",
    ),
    Product(
      name: "Urban Tactical Cargo Pants S2",
      price: "Rp669.000",
      category: "Fashion",
      imageUrl:
          "https://sc04.alicdn.com/kf/H5075447938ab48889910549459de2bfeY.jpg",
      desc:
          "Men's Urban Tactical Pants mendukungmu secara total dalam setiap misi harian.",
    ),

    // ELEKTRONIK
    Product(
      name: "Xiaomi Watch S1 Active",
      price: "Rp899.000",
      category: "Elektronik",
      imageUrl:
          "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSFvUZMMuam2JG3Rqk0eTYBQ6e3RemeafWrpA&s",
      desc: "Layar AMOLED, GPS, tracking olahraga, baterai tahan 9 hari.",
    ),
    Product(
      name: "Earbuds NovaSound ANC X",
      price: "Rp599.000",
      category: "Elektronik",
      imageUrl:
          "https://www.boat-lifestyle.com/cdn/shop/files/ACCGNFV3VGRBUHTQ_0_288x.jpg?v=1727670252",
      desc: "Teknologi ANC + mode gaming latency rendah.",
    ),
    Product(
      name: "Powerbank RapidCharge Slim 20k QC4",
      price: "Rp249.000",
      category: "Elektronik",
      imageUrl:
          "https://m.media-amazon.com/images/I/61PJHYsjcKL._AC_UF1000,1000_QL80_.jpg",
      desc: "20.000mAh, Fast Charging, desain tipis premium.",
    ),

    // GAMING GEAR
    Product(
      name: "Mechanical Keyboard Phantom RGB MK71",
      price: "Rp699.000",
      category: "Gaming Gear",
      imageUrl:
          "https://static.wixstatic.com/media/8517ed_21a2a50f08b9426f9a8c8196ad31a2f8~mv2.png/v1/fill/w_354,h_193,al_c,q_85,usm_0.66_1.00_0.01,enc_avif,quality_auto/Phantom104_02-%201.png",
      desc: "Switch tactile, RGB, keycap PBT premium.",
    ),
    Product(
      name: "ICARUS V2 Mini Ultralight",
      price: "Rp579.000",
      category: "Gaming Gear",
      imageUrl:
          "https://images.tokopedia.net/img/cache/700/VqbcmM/2024/11/18/c152d1e8-241d-4b33-9df7-6859461dd988.jpg",
      desc: "Berat 62g, sensor 16K DPI, kabel paracord.",
    ),
    Product(
      name: "Headset Gaming Nirkabel Cloud",
      price: "Rp429.000",
      category: "Gaming Gear",
      imageUrl:
          "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTNfCfB0AJxNPX6a9SC9LyUQkeaPVWHZcEcVA&s",
      desc: "7.1 surround dan noise cancelling microphone.",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final filtered = products.where((p) => p.category == category).toList();

    return Scaffold(
      appBar: AppBar(title: Text(category)),
      body: GridView.builder(
        padding: const EdgeInsets.all(15),
        itemCount: filtered.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 15,
          crossAxisSpacing: 15,
          childAspectRatio: 2 / 3,
        ),
        itemBuilder: (context, index) {
          return ProductCard(
            product: filtered[index],
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => ProductDetailScreen(product: filtered[index]),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
