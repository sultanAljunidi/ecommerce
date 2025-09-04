part of '../home_view.dart';

class _HomeCategoriesWidgit extends StatelessWidget {
  const _HomeCategoriesWidgit({required this.categories});
  final List<CategoryModel> categories;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 100,
      child: ListView.builder(
          itemCount: categories.length,
          scrollDirection: Axis.horizontal,
          itemBuilder: (context, index) {
            return Padding(
              padding: const EdgeInsets.all(5.0),
              child: GestureDetector(
                onTap: () {
                  context.read<HomeCubit>().changeSelectedIndex(index);
                },
                child: Container(
                    width: 90,
                    // clipBehavior: Clip.hardEdge,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(50),
                      image: DecorationImage(
                        image: NetworkImage(categories[index].image),
                        fit: BoxFit.fill,
                      ),
                      border: _getBorder(
                          index, context.read<HomeCubit>().selectedIndex),
                    ),
                    child: Container(
                      decoration: BoxDecoration(
                          color: Colors.black.withValues(alpha: 0.4),
                          shape: BoxShape.circle),
                      child: Center(
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Text(
                            categories[index].name,
                            style: TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                                fontWeight: FontWeight.w800),
                            textAlign: TextAlign.center,
                          ),
                        ),
                      ),
                    )),
              ),
            );
          }),
    );
  }

  BoxBorder? _getBorder(int index, int selectedIndex) {
    if (index == selectedIndex) {
      return Border.all(
        color: Colors.black.withValues(alpha: 0.6),
        width: 3.0,
      );
    } else {
      return null;
    }
  }
}
