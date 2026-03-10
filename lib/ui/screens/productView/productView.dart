import 'package:flutter/material.dart';
import 'package:mvvm_sec/models/RespProduct.dart';
import 'package:mvvm_sec/ui/screens/productView/productViewModel.dart';
import 'package:mvvm_sec/ui/tools/model_future_builder.dart';
import 'package:mvvm_sec/ui/tools/screen_size.dart';
import 'package:shimmer_animation/shimmer_animation.dart';
import 'package:stacked/stacked.dart';

class ProductView extends StatelessWidget {
  final String name;
  const ProductView({super.key, required this.name});

  @override
  Widget build(BuildContext context) {
    return ViewModelBuilder<Productviewmodel>.reactive(
      onViewModelReady: (model) => model.init(),
      viewModelBuilder: () => Productviewmodel(name),
      builder: (context, viewModel, child) {
        return Scaffold(
          appBar: AppBar(
            title: Text(name),
            centerTitle: true,
          ),
          body: Column(
            children: [
              if (!viewModel.isOnline)
                Container(
                  width: double.infinity,
                  color: Colors.red,
                  padding: EdgeInsets.symmetric(vertical: ScreenSize.getheight(8)),
                  child: Center(
                    child: Text(
                      "No Internet Connection",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: ScreenSize.getWidth(14),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              Expanded(
                child: ModelFutureListBuilder<Products>(
                  empty: const Center(child: Text("No Data")),
                  busy: viewModel.isBusy,
                  data: viewModel.productlist ?? [],
                  onRefresh: viewModel.fetchProducts,
                  loading: _buildShimmerLoading(),
                  builder: (BuildContext context, List<Products> value, Widget? child) {
                    return ListView.separated(
                      padding: EdgeInsets.symmetric(horizontal: ScreenSize.getWidth(16)),
                      itemCount: value.length,
                      itemBuilder: (BuildContext context, int index) {
                        final product = value[index];
                        return ListTile(
                          contentPadding: EdgeInsets.symmetric(vertical: ScreenSize.getheight(8)),
                          leading: ClipRRect(
                            borderRadius: BorderRadius.circular(ScreenSize.getWidth(8)),
                            child: Image.network(
                              "${product.thumbnail}",
                              width: ScreenSize.getWidth(50),
                              height: ScreenSize.getWidth(50),
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) =>
                                  const Icon(Icons.image_not_supported),
                            ),
                          ),
                          title: Text(
                            "${product.title}",
                            style: TextStyle(
                              fontSize: ScreenSize.getWidth(16),
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          subtitle: Text(
                            "\$${product.price}",
                            style: TextStyle(
                              fontSize: ScreenSize.getWidth(14),
                              color: Colors.green,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        );
                      },
                      separatorBuilder: (BuildContext context, int index) {
                        return const Divider();
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildShimmerLoading() {
    return ListView.separated(
      padding: EdgeInsets.all(ScreenSize.getWidth(16)),
      itemCount: 6,
      separatorBuilder: (context, index) =>
          SizedBox(height: ScreenSize.getheight(16)),
      itemBuilder: (context, index) {
        return Shimmer(
          duration: const Duration(seconds: 2),
          interval: const Duration(milliseconds: 500),
          color: Colors.white,
          colorOpacity: 0.3,
          enabled: true,
          direction: const ShimmerDirection.fromLBRT(),
          child: Container(
            height: ScreenSize.getheight(80),
            decoration: BoxDecoration(
              color: Colors.grey[300],
              borderRadius: BorderRadius.circular(ScreenSize.getWidth(12)),
            ),
          ),
        );
      },
    );
  }
}
