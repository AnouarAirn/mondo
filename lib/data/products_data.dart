import '../models/product.dart';

/// Liste des produits en mémoire (sert de "base de données" locale).
const List<Product> products = [
  Product(
    id: 1,
    name: 'Canapé Indivi',
    price: 2989,
    category: 'Canapés',
    description:
        'Canapé 2,5 places aux lignes épurées, signé du designer danois '
        'Anders Nørgaard. Son revêtement texturé beige, ses accoudoirs '
        'fins et ses pieds noirs mats apportent une touche de simplicité '
        'scandinave à n\'importe quel salon.',
    images: [
      'assets/images/indivi_face.png',
      'assets/images/indivi_droite.png',
      'assets/images/indivi_dos.png',
      'assets/images/indivi_gauche.png',
    ],
    thumbnail: 'assets/images/indivi_miniature.png',
  ),
  Product(
    id: 2,
    name: 'Canapés Nuage',
    price: 899,
    category: 'Canapés',
    description: 'Canapé aux coussins côtelés, idéal pour se détendre.',
    images: ['assets/images/nuage.png'],
  ),
  Product(
    id: 3,
    name: 'Canapé Nawabari',
    price: 7539,
    category: 'Canapés',
    description: 'Canapé en cuir cognac au design affirmé.',
    images: ['assets/images/nawabari.png'],
  ),
  Product(
    id: 4,
    name: 'Canapé Milano',
    price: 8259,
    category: 'Canapés',
    description: 'Canapé gris à l\'assise généreuse.',
    images: ['assets/images/milano.png'],
  ),
  Product(
    id: 5,
    name: 'Fauteuil Nawabari',
    price: 2000,
    category: 'Fauteuils',
    description: 'Fauteuil aux courbes douces et aux pieds en bois.',
    images: ['assets/images/fauteuil_nawabari.png'],
  ),
];
