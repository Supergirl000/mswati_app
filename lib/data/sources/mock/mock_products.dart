import '../../models/product_model.dart';

const mockProducts = <ProductModel>[
  ProductModel(
    id: 'p1',
    name: 'Casque Bluetooth',
    price: 25000,
    categoryId: 'cat_elec',
    vendor: 'Boutique Ndayizeye',
    stock: 12,
    description: 'Casque audio sans fil, bonne autonomie, idéal pour appels et musique.',
  ),
  ProductModel(
    id: 'p2',
    name: 'Chaussures Sport',
    price: 40000,
    categoryId: 'cat_fashion',
    vendor: 'Kigobe Fashion',
    stock: 7,
    description: 'Chaussures confortables pour marche et sport, style moderne.',
  ),
  ProductModel(
    id: 'p3',
    name: 'Riz 5kg',
    price: 18000,
    categoryId: 'cat_food',
    vendor: 'Marché Central',
    stock: 30,
    description: 'Riz de qualité, sac de 5kg, parfait pour la maison.',
  ),
];
