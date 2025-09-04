part of '../cart_view.dart';

class _CounterWidget extends StatefulWidget {
  const _CounterWidget({required this.index});
  final int index;

  @override
  State<_CounterWidget> createState() => _CounterWidgetState();
}

class _CounterWidgetState extends State<_CounterWidget> {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CartCubit, CartStates>(
      buildWhen: (_, current) {
        return current is CartUpdateCountStates;
      },
      builder: (context, state) {
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              SizedBox(height: 35),
              Row(
                children: [
                  InkWell(
                    radius: 50,
                    onTap: () {
                      context.read<CartCubit>().addCount(widget.index);
                    },
                    child: Icon(
                      Icons.add,
                      size: 30,
                    ),
                  ),
                  Text(
                    context
                        .read<CartCubit>()
                        .products[widget.index]
                        .count
                        .toString(),
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                  ),
                  SizedBox(width: 6),
                  InkWell(
                    radius: 50,
                    onTap: () {
                      context.read<CartCubit>().removeCount(widget.index);
                    },
                    child: Icon(
                      Icons.remove,
                      size: 30,
                    ),
                  ),
                ],
              ),
              const Spacer(),
              IconButton(
                icon: Icon(
                  Icons.delete_outline,
                  color: Colors.red,
                ),
                onPressed: () {
                  final productId =
                      context.read<CartCubit>().products[widget.index].id;
                  context.read<CartCubit>().removeProduct(productId, context);
                },
              ),
              SizedBox(height: 6),
            ],
          ),
        );
      },
    );
  }
}
