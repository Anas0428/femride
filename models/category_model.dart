class CategoryModel {
  String? title;
  String? image;

  CategoryModel(
    {
     this.image,
   required this.title,
    }
  );
}

List<CategoryModel> categories =[
  CategoryModel(
    title: 'Grocerry',
    image: 'assets/c_images/grocery.png'
  ),
  CategoryModel(
    title: 'Electronics',
    image: 'assets/c_images/electronics.png'
  ),
  CategoryModel(
    title: 'Cosmatics',
    image: 'assets/c_images/cosmetics.png'
  ),
  CategoryModel(
    title: 'Pharmacy',
    image: 'assets/c_images/pharmacy.png'
  ),
  CategoryModel(
    title: 'Garments',
    image: 'assets/c_images/garments.png'
  ),
   CategoryModel(
    title: 'Food Court',
    image: 'assets/c_images/foodcourt.png'
  ),

];
