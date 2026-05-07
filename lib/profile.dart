class Recipe {
  String label;
  String imageUrl;

  Recipe(this.label, this.imageUrl);

  static List<Recipe> samples = [
    Recipe('Spaghetti and Meatballs', 'assets/spaghetti.jpg'),
    Recipe('Tomato Soup', 'assets/tomato_soup.jpg'),
    Recipe('Chocolate Chip Cookies', 'assets/chocolate.jpg'),
  ];
}