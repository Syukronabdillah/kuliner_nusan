class CategoryData {
  final String bannerImage;
  final List<Map<String, String>> foods;

  CategoryData({required this.bannerImage, required this.foods});
}

CategoryData getCategory(String category) {
  switch (category) {
    case "meatFoods":
      return CategoryData(
        bannerImage: "assets/images/bennerdaging.png",
        foods: [
          {
            'image': 'assets/images/bakso.png',
            'title': 'Bakso',
            'description':
            'Bakso adalah salah satu hidangan populer di Indonesia, berupa bola daging yang terbuat dari campuran daging giling halus dan tepung tapioka. Nama bakso sendiri berasal dari kata Hokkien yang berarti daging, dan sering disajikan dalam mangkuk berisi kuah kaldu sapi yang gurih. Hidangan ini biasanya dilengkapi dengan mi, bihun, tahu, serta taburan bawang goreng dan seledri.',
            'youtubeUrl':
            'https://www.youtube.com/watch?v=gqcRtvIFArA&pp=ygUJTWVudSBiYXNv'
          },
          {
            'image': 'assets/images/rendang.png',
            'title': 'Rendang',
            'description':
            'Rendang adalah hidangan khas Indonesia dari Minangkabau, Sumatera Barat, yang terkenal di seluruh dunia. Dibuat dari potongan daging sapi yang dimasak perlahan dalam santan kental dan bumbu rempah kaya rasa seperti cabai, bawang, jahe, lengkuas, dan serai.',
            'youtubeUrl':
            'https://www.youtube.com/watch?v=fEpt5JX7nQc&pp=ygULTWVudSBEYWdpbmc%3D'
          },
          {
            'image': 'assets/images/sate.png',
            'title': 'Sate Ayam',
            'description':
            'Sate ayam adalah hidangan favorit di Indonesia, terbuat dari potongan daging ayam yang ditusuk pada bambu, lalu dibakar. Cita rasa khas berasal dari bumbu marinasi dan saus kacang.',
            'youtubeUrl':
            'https://www.youtube.com/watch?v=e5-WcIiO_rQ&t=348s&pp=ygUJTWVudSBzYXRl'
          },
        ],
      );

    case "fishFoods":
      return CategoryData(
        bannerImage: "assets/images/bennerikan.png",
        foods: [
          {
            'image': 'assets/images/pempek.png',
            'title': 'Pempek',
            'description':
            'Pempek ikan adalah hidangan khas Palembang, terbuat dari adonan ikan giling dan tepung sagu. Disajikan dengan kuah cuko yang pedas, manis, dan asam.',
            'youtubeUrl':
            'https://www.youtube.com/watch?v=jpBITfn4ce0&pp=ygULTWVudSBQZW1wZWs%3D'
          },
          {
            'image': 'assets/images/otak_otak.png',
            'title': 'Otak-otak Bakar',
            'description':
            'Otak-otak bakar adalah adonan ikan giling berbumbu, dicampur santan, dibungkus daun pisang, lalu dibakar. Rasanya gurih dengan aroma khas daun pisang.',
            'youtubeUrl':
            'https://www.youtube.com/watch?v=dxjYvC9c_CQ&pp=ygUOTWVudSBPdGFrIG90YWs%3D'
          },
          {
            'image': 'assets/images/ikan_bakar.png',
            'title': 'Ikan Bakar',
            'description':
            'Ikan bakar adalah ikan segar dibumbui lalu dipanggang di atas bara api. Biasanya dilengkapi sambal pedas, irisan tomat, dan nasi hangat.',
            'youtubeUrl':
            'https://www.youtube.com/watch?v=XcZStghIf50&pp=ygUPbWVudSBJa2FuIEJha2Fy'
          },
        ],
      );

    case "veggieFoods":
      return CategoryData(
        bannerImage: "assets/images/bennersayur.png",
        foods: [
          {
            'image': 'assets/images/urap.png',
            'title': 'Urap Sayur',
            'description':
            'Urap sayur adalah hidangan tradisional terdiri dari sayuran rebus yang dicampur parutan kelapa berbumbu. Rasanya gurih, pedas, dan segar.',
            'youtubeUrl':
            'https://www.youtube.com/watch?v=hM6yzDgmCvU&pp=ygUJTWVudSBVcmFw'
          },
          {
            'image': 'assets/images/pecel.png',
            'title': 'Pecel',
            'description':
            'Pecel adalah sayuran rebus dengan saus kacang pedas. Populer di Jawa, sering disantap dengan rempeyek atau tempe goreng.',
            'youtubeUrl':
            'https://www.youtube.com/watch?v=2i6x-WmIY8M&pp=ygUKTWVudSBQZWNlbA%3D%3D'
          },
          {
            'image': 'assets/images/capcay.png',
            'title': 'Capcay Kuah',
            'description':
            'Capcay kuah adalah campuran aneka sayuran dimasak dengan kuah kaldu gurih. Ringan, segar, dan sehat.',
            'youtubeUrl':
            'https://www.youtube.com/watch?v=SIacYxCkh_k&pp=ygUQbWVudSBjYXBjYXkga3VhaA%3D%3D'
          },
        ],
      );

    default:
      return CategoryData(bannerImage: "", foods: []);
  }
}
