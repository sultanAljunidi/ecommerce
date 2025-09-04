part of '../product_details_view.dart';

class _ProductsDetailsWidgets extends StatelessWidget {
  const _ProductsDetailsWidgets({required this.product});
  final ProductModel product;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Material(
          elevation: 20,
          child: CachedNetworkImage(
            imageUrl: product.image,
            width: double.infinity,
            height: 400,
            fit: BoxFit.fill,
          ),
        ),
        SizedBox(height: 20),
        RatingBarIndicator(
          rating: 3.5,
          itemBuilder: (context, index) => Icon(
            Icons.star,
            color: Colors.amber,
          ),
          itemCount: 5,
          itemSize: 25.0,
          direction: Axis.horizontal,
        ),
        SizedBox(
          height: 10,
        ),
        Row(
          children: [
            Text(
              maxLines: 1,
              product.name,
              style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  overflow: TextOverflow.ellipsis),
            ),
            Spacer(),
            Text(
              '\$${product.price}',
              style: TextStyle(
                color: Colors.blue,
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),
          ],
        ),
        Text(
          product.description,
          style: const TextStyle(fontSize: 12, color: Colors.grey),
        ),
        SizedBox(height: 20),
        Text(
          'Size: ${product.sizes}',
          style: TextStyle(
              color: Colors.black, fontSize: 20, fontWeight: FontWeight.bold),
        ),
      ],
    );
  }
}
