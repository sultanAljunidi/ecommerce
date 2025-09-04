part of '../home_view.dart';

class _SearchTextFieldWidgit extends StatelessWidget {
  const _SearchTextFieldWidgit();

  @override
  Widget build(BuildContext context) {
    return CustomTextField(
      onChanged: (context.read<HomeCubit>().searchProductsByName),
      controller: context.read<HomeCubit>().searchController,
      focusColor: Colors.blue,
      label: 'Search',
      hintText: ' Search Products',
      prefixIcon: Icon(
        Icons.search,
        color: Colors.blue,
      ),
    );
  }
}
