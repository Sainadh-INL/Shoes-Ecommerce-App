class CategoryModel{
  final String icon;
  final String name;

  CategoryModel({
    required this.name,
    required this.icon,
});
}

final List<CategoryModel> categories = [
  CategoryModel(name: 'Nike', icon:'assets/svg/nike_icon.svg'),
  CategoryModel(name: 'Puma', icon:'assets/svg/puma_icon.svg'),
  CategoryModel(name: 'Under aurmor', icon:'assets/svg/under_aurmor.svg'),
  CategoryModel(name: 'Adidas', icon:'assets/svg/adidas_icon.svg'),
  CategoryModel(name: 'Converse', icon:'assets/svg/converse_icon.svg'),
];