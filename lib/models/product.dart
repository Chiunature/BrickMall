class Product {
  // 商品 ID
  final String id;

  // 商品名称
  final String name;

  // 商品价格，单位：分
  final int priceInCents;

  // 构造函数：创建商品时必须提供这些数据
  const Product({
    required this.id,
    required this.name,
    required this.priceInCents,
  });
}
