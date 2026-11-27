import 'package:material_ui/material_ui.dart';

import 'theme/app_theme.dart';
import '../pages/product_list_page.dart';

class BrickMallApp extends StatelessWidget {
  const BrickMallApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'BrickMall 积木商城',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      home: const WelcomePage(),
    );
  }
}

class WelcomePage extends StatelessWidget {
  const WelcomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('欢迎使用 BrickMall 积木商城')),
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            // 这部分执行页面跳转，把新页面放到导航栈上。之后点击商品列表左上角的返回按钮，就会回到上一页。
            Navigator.push(
              context,
              //下面告诉要打开什么页面
              MaterialPageRoute<void>(
                builder: (context) => const ProductListPage(),
              ),
            );
          },
          child: const Text('开始购物'),
        ),
      ),
    );
  }
}
