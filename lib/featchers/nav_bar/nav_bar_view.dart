import 'package:ecommerce/core/widgets/icon_fovarite/view/favorite_icon_view.dart';
import 'package:ecommerce/core/widgets/icon_fovarite/view_model/cubit.dart';
import 'package:ecommerce/core/widgets/cart_icon_builder/view/cart_icon_builder.dart';
import 'package:ecommerce/core/widgets/cart_icon_builder/view_model/cart_icon_builder_cubit.dart';
import 'package:ecommerce/featchers/Home/view/home_view.dart';
import 'package:ecommerce/featchers/cart/view/cart_view.dart';
import 'package:ecommerce/featchers/favorites/view/favorites_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class NavBarView extends StatefulWidget {
  const NavBarView({super.key});

  @override
  State<NavBarView> createState() => _NavBarViewState();
}

class _NavBarViewState extends State<NavBarView> {
  int _currentIndex = 0;

  final List<Widget> _pages = const [
    HomeView(),
    FavoritesView(),
    CartView(),
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final isDark = theme.brightness == Brightness.dark;

    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => CartIconBuilderCubit()..getCount()),
        BlocProvider(
            create: (context) => FavoriteIconBuilderCubit()..getCount()),
      ],
      child: Scaffold(
        extendBody: true,
        body: IndexedStack(index: _currentIndex, children: _pages),
        bottomNavigationBar: Padding(
          padding:
              const EdgeInsetsDirectional.only(start: 24, end: 24, bottom: 20),
          child: Material(
            elevation: 12,
            borderRadius: BorderRadius.circular(32),
            color: colorScheme.surface,
            shadowColor:
                isDark ? Colors.black.withValues(alpha: 0.6) : Colors.grey,
            child: Container(
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(32), color: Colors.white),
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                // if you want to remove / add more Screen change bottom nav bar
                children: List.generate(3, (index) {
                  final isSelected = index == _currentIndex;
                  Widget iconData = [
                    Icon(Icons.home_rounded),
                    GestureDetector(
                        onTap: () {
                          _currentIndex = index;
                          setState(() {});

                          // Navigator.push(
                          //     context,
                          //     MaterialPageRoute(
                          //       builder: (_) => const FavoritesView(),
                          //     ));
                        },
                        child: FavoriteIconBuilder()),
                    CartIconBuilder(),
                  ][index];

                  return GestureDetector(
                    onTap: () => setState(() => _currentIndex = index),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 300),
                      curve: Curves.easeInOut,
                      padding: EdgeInsets.symmetric(
                        horizontal: isSelected ? 20 : 12,
                        vertical: isSelected ? 10 : 8,
                      ),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? Colors.blue.withValues(alpha: 0.1)
                            : Colors.transparent,
                        borderRadius: BorderRadius.circular(24),
                      ),
                      child: AnimatedScale(
                        scale: isSelected ? 1.25 : 1.0,
                        duration: const Duration(milliseconds: 300),
                        curve: Curves.easeInOut,
                        child: iconData,
                      ),
                    ),
                  );
                }),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
