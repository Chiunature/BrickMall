import 'package:material_ui/material_ui.dart';

import '../models/product.dart';

class ProductDetailPage extends StatefulWidget {
  final Product product;

  const ProductDetailPage({super.key, required this.product});

  @override
  State<ProductDetailPage> createState() => _ProductDetailPageState();
}

class _ProductDetailPageState extends State<ProductDetailPage> {
  // 当前选择的购买数量
  int quantity = 1;

  @override
  Widget build(BuildContext context) {
    // 在 State 中通过 widget.product 获取传入的商品
    final product = widget.product;

    // 单价：分转元
    final price = (product.priceInCents / 100).toStringAsFixed(2);

    // 总价：单价（分）× 数量，再转换成元
    final totalPrice = (product.priceInCents * quantity / 100).toStringAsFixed(
      2,
    );

    return Scaffold(
      appBar: AppBar(title: const Text('商品详情')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Icon(Icons.toys, size: 100),
            const SizedBox(height: 20),

            Text(
              product.name,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),

            Text('商品编号：${product.id}'),
            const SizedBox(height: 10),

            Text(
              '单价：¥$price',
              style: const TextStyle(
                color: Colors.red,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 20),

            Row(
              children: [
                const Text('购买数量：'),

                IconButton(
                  onPressed: quantity > 1
                      ? () {
                          setState(() {
                            quantity--;
                          });
                        }
                      : null,
                  icon: const Icon(Icons.remove),
                ),

                Text('$quantity'),

                IconButton(
                  onPressed: () {
                    setState(() {
                      quantity++;
                    });
                  },
                  icon: const Icon(Icons.add),
                ),
              ],
            ),

            const SizedBox(height: 10),

            Text(
              '总价：¥$totalPrice',
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {
                // pop:关闭当前页面，返回上一页，quantity：返回时带个上一页的数据
                Navigator.pop(context, quantity);
              },
              child: const Text('确认选择'),
            ),
          ],
        ),
      ),
    );
  }
}
