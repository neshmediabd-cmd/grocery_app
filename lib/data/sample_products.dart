import '../models/product.dart';

const List<String> categories = [
  'All',
  'Vegetables',
  'Fruits',
  'Dairy & Eggs',
  'Meat & Fish',
  'Staples',
  'Snacks',
];

// Sample data. Later this will come from your backend API.
const List<Product> sampleProducts = [
  Product(id: 'v1', name: 'Potato', unit: '1 kg', category: 'Vegetables', emoji: '🥔', price: 45),
  Product(id: 'v2', name: 'Tomato', unit: '500 g', category: 'Vegetables', emoji: '🍅', price: 40, oldPrice: 50),
  Product(id: 'v3', name: 'Onion', unit: '1 kg', category: 'Vegetables', emoji: '🧅', price: 70),
  Product(id: 'v4', name: 'Carrot', unit: '500 g', category: 'Vegetables', emoji: '🥕', price: 35),
  Product(id: 'f1', name: 'Banana', unit: '12 pcs', category: 'Fruits', emoji: '🍌', price: 80),
  Product(id: 'f2', name: 'Apple', unit: '1 kg', category: 'Fruits', emoji: '🍎', price: 260, oldPrice: 290),
  Product(id: 'f3', name: 'Mango', unit: '1 kg', category: 'Fruits', emoji: '🥭', price: 150),
  Product(id: 'd1', name: 'Milk', unit: '1 L', category: 'Dairy & Eggs', emoji: '🥛', price: 90),
  Product(id: 'd2', name: 'Eggs', unit: '12 pcs', category: 'Dairy & Eggs', emoji: '🥚', price: 150),
  Product(id: 'd3', name: 'Cheese', unit: '200 g', category: 'Dairy & Eggs', emoji: '🧀', price: 320),
  Product(id: 'm1', name: 'Chicken', unit: '1 kg', category: 'Meat & Fish', emoji: '🍗', price: 240),
  Product(id: 'm2', name: 'Rui Fish', unit: '1 kg', category: 'Meat & Fish', emoji: '🐟', price: 330),
  Product(id: 's1', name: 'Rice', unit: '5 kg', category: 'Staples', emoji: '🍚', price: 420),
  Product(id: 's2', name: 'Soybean Oil', unit: '2 L', category: 'Staples', emoji: '🫒', price: 370, oldPrice: 395),
  Product(id: 's3', name: 'Bread', unit: '1 pack', category: 'Staples', emoji: '🍞', price: 60),
  Product(id: 'n1', name: 'Chips', unit: '1 pack', category: 'Snacks', emoji: '🍟', price: 30),
  Product(id: 'n2', name: 'Biscuits', unit: '1 pack', category: 'Snacks', emoji: '🍪', price: 45),
];
