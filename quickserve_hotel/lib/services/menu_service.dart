import 'package:quickserve_hotel/models/menu_item.dart';

class MenuService {
  static Future<List<MenuItemModel>> fetchMenuItems() async {
    await Future<void>.delayed(const Duration(milliseconds: 200));
    // Sample Filipino dishes with open-license-like placeholder images.
    // Note: In production, host your own assets or bundle local images.
    const items = [
      (
        'adobo',
        'Chicken/Pork Adobo',
        'Soy, vinegar, garlic braise with peppercorns and bay leaf.',
        199.00,
        'https://media.istockphoto.com/id/2224397960/photo/savory-chicken-pork-adobo-simmering-in-a-pan-with-rich-sauce-and-spices-chicken-and-pork.jpg?s=2048x2048&w=is&k=20&c=kG0gN7SZO2EZdEA9IU4JOmbZMMFbfkySi5Rn1cUI4CY='
      ),
      (
        'sinigang',
        'Sinigang',
        'Tamarind sour soup with vegetables and your choice of protein.',
        220.00,
        'https://media.istockphoto.com/id/2197228204/photo/pork-sinigang-topped-with-chopped-water-spinach-and-eggplant.jpg?s=1024x1024&w=is&k=20&c=1WlWNQUIz3GdJleKtpXdxWhkGyo3TMqKUDtmYWRT6W4='
      ),
      (
        'tinola',
        'Tinola',
        'Ginger chicken soup with papaya and chili leaves.',
        185.00,
        'https://images.unsplash.com/photo-1730112696140-19e61bb43d36?q=80&w=2076&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D'
      ),
      (
        'lechon_kawali',
        'Lechon Kawali',
        'Crispy pan-fried pork belly with dipping sauce.',
        260.00,
        'https://images.unsplash.com/photo-1625477811233-044633d10dd1?q=80&w=687&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D'
      ),
      (
        'pancit_bihon',
        'Pancit Bihon',
        'Stir-fried rice noodles with vegetables and meat.',
        170.00,
        'https://media.istockphoto.com/id/1204001650/photo/serving-filipino-rice-noodle-bihon-with-vegetables-and-meat-close-up-in-a-plate-horizontal.jpg?s=2048x2048&w=is&k=20&c=_FSwRQX2v6oqGORRjY5B_s6qvKmSLNj5mOTvg6aPP68='
      ),
      (
        'halo_halo',
        'Halo-Halo',
        'Shaved ice dessert with sweetened beans, jellies, leche flan.',
        150.00,
        'https://media.istockphoto.com/id/680387208/photo/popular-filipino-dessert-halo-halo.jpg?s=2048x2048&w=is&k=20&c=4T3xmn2Mlvzhw1JU9Kx6iHWwtM1XZk9UT5e1_S1caFU='
      ),
    ];

    return items
        .map((t) => MenuItemModel(
              id: t.$1,
              name: t.$2,
              description: t.$3,
              price: t.$4,
              imageUrl: t.$5,
            ))
        .toList();
  }
}


