class ProductModel{
   late String userImage;
 late String name;
 late String address;
 ProductModel({required this.userImage,required this.name,required this.address});
}

List<ProductModel> listProduct=[
  ProductModel(userImage: 'https://www.svgrepo.com/show/382106/male-avatar-boy-face-man-user-9.svg',name: 'Kaish Ansari', address: 'Patna'),
  ProductModel(userImage: 'https://www.shareicon.net/data/512x512/2016/05/24/770117_people_512x512.png',name: 'Md Jahir',  address: 'Amnour'),
  ProductModel(userImage: 'https://images.icon-icons.com/2643/PNG/512/man_boy_people_avatar_user_person_black_skin_tone_icon_159355.png',name: 'Anjan kumar', address: 'Katsa'),
  ProductModel(userImage: 'https://png.pngtree.com/png-clipart/20190921/original/pngtree-user-avatar-boy-png-image_4693645.jpg',name: 'Akhil kumar', address: 'Amnour'),
  ProductModel(userImage: 'https://png.pngtree.com/png-clipart/20220720/original/pngtree-handsome-boy-for-profile-picture-png-image_8390953.png',name: 'Sonu kumar', address: 'Lachhi'),
  ProductModel(userImage: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQrIvUkVC9fd0Mttu141agWw-ATpNjowmsBpw&s',name: 'Rishu kumar', address: 'Sonho'),
  ProductModel(userImage: 'https://i.pinimg.com/originals/ef/1d/47/ef1d47827fb97db69ceb03e36f697f98.jpg',name: 'Suraj kumar', address: 'Lachhi'),
  ProductModel(userImage: 'https://m.media-amazon.com/images/I/81r6N3qhFIL._AC_UF1000,1000_QL80_.jpg',name: 'Kundan kumar', address: 'Lachhi'),
];