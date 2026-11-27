import 'package:material_ui/material_ui.dart';

import '../models/product.dart';
import 'product_detail_page.dart';

class ProductListPage extends StatefulWidget {
  const ProductListPage({super.key});
  @override
  State<ProductListPage> createState() => _ProductListPageState();
}

class _ProductListPageState extends State<ProductListPage> {
  static const List<Product> products = [
    Product(id: '1', name: '城市街景积木', priceInCents: 199965),
    Product(id: '1', name: '海边灯塔积木', priceInCents: 153115),
    Product(id: '1', name: '太空探索积木', priceInCents: 586225),
    Product(id: '1', name: '特斯拉积木', priceInCents: 99999995),
  ];
  final Map<String, int> cart = {};
  @override
  Widget build(BuildContext context) {
 // 把购物车里每件商品的数量加起来
    final cartCount = cart.values.fold<int>(
      0,
      (total, quantity) => total + quantity,
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text('商品列表'),
        actions: [
          Center(
            child: Padding(
              padding: const EdgeInsets.only(right: 16),
              child: Text('购物车：$cartCount 件'),
            ),
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: products.length,
        itemBuilder: (context, index) {
          // 获取当前列表项对应的商品
          final product = products[index];

          // 分转换为元，并保留两位小数
          final price =
              (product.priceInCents / 100).toStringAsFixed(2);

          return Card(
            margin: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 8,
            ),
            child: ListTile(
              onTap: () async {
                // 打开商品详情页，等待用户返回选择的数量
                final selectedQuantity = await Navigator.push<int>(
                  context,
                  MaterialPageRoute<int>(
                    builder: (context) => ProductDetailPage(
                      product: product,
                    ),
                  ),
                );

                // 如果当前列表项已经从界面移除，就不继续使用 context
                if (!context.mounted) return;

                // 用户直接返回时没有传数量
                if (selectedQuantity == null) return;

                setState(() {
                  // 没有这件商品时，原数量按 0 计算
                  final oldQuantity = cart[product.id] ?? 0;

                  // 累加本次选择的数量
                  cart[product.id] = oldQuantity + selectedQuantity;
                });

                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      '已选择 ${product.name}，数量：$selectedQuantity',
                    ),
                  ),
                );
              },
              leading: const Icon(
                Icons.toys,
                size: 36,
              ),
              title: Text(product.name),
              subtitle: Text('商品编号：${product.id}'),
              trailing: Text(
                '¥$price',
                style: const TextStyle(
                  color: Colors.red,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
