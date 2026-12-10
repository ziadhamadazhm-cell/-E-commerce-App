
class ProdactModel {
  final String id;
  final String tittle;
  final double price;
  final String imgurl;
  final double? dicountValue;
  final String? category;
  final double? rate;
  final double? dicountPrice;

  ProdactModel({
    required this.id,
    required this.tittle,
    required this.price,
    required this.imgurl,
    this.dicountValue,
    this.category = 'Other',
    this.rate,
    this.dicountPrice,
  });
}

List<ProdactModel> dummyProdact = [
  // Sale Products
  ProdactModel(
    id: "1",
    tittle: "Dorothy Perkins",
    price: 800.0,
    imgurl: "assets/images/image.png",
    category: "T-Shirt",
    dicountValue: 20.0,
    rate: 4.5,
    dicountPrice: 100.0,
  ),

  ProdactModel(
    id: "2",
    tittle: "Nike",
    price: 252.0,
    imgurl: "assets/images/image.png",
    category: "Sport",
    rate: 4.0,
    dicountValue: 5.0,
    dicountPrice: 100
  ),

  ProdactModel(
    id: "3",
    tittle: "Adidas",
    price: 35.0,
    imgurl: "assets/images/image.png",
    category: "Shoes",
    rate: 4.2,
    dicountValue: 10.0,
    dicountPrice: 10
  ),

  ProdactModel(
    id: "4",
    tittle: "Puma",
    price: 50.0,
    imgurl: "assets/images/image.png",
    category: "Sport",
    rate: 4.5,
    dicountValue: 15.0,
    dicountPrice: 30
  ),

  // NEW Products
  ProdactModel(
    id: "5",
    tittle: "Zara",
    price: 100.0,
    imgurl: "assets/images/image.png",
    category: "Dress",
    rate: 4.5,
  ),

  ProdactModel(
    id: "6",
    tittle: "H&M",
    price: 75.0,
    imgurl: "assets/images/image.png",
    category: "T-Shirt",
    rate: 4.0,
  ),

  ProdactModel(
    id: "7",
    tittle: "Nike",
    price: 120.0,
    imgurl: "assets/images/image.png",
    category: "Shoes",
    rate: 4.8,
  ),

  ProdactModel(
    id: "8",
    tittle: "Adidas",
    price: 90.0,
    imgurl: "assets/images/image.png",
    category: "Sport",
    rate: 4.3,
  ),

  ProdactModel(
    id: "9",
    tittle: "Puma",
    price: 150.0,
    imgurl: "assets/images/image.png",
    category: "Shoes",
    rate: 4.6,
  ),

  ProdactModel(
    id: "10",
    tittle: "Zara",
    price: 200.0,
    imgurl: "assets/images/image.png",
    category: "Dress",
    rate: 4.7,
  ),
];
