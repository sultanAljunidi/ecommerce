part of '../home_view.dart';

class _HomeDrawerWidget extends StatelessWidget {
  // ignore: unused_element
  const _HomeDrawerWidget();

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Drawer(
        backgroundColor: Colors.white,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(height: 20),
            CircleAvatar(
              radius: 50,
              backgroundColor: Colors.blueAccent,
              child: Center(
                child: Text((UserDataService.username ?? '')[0].toUpperCase(),
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                    )),
              ),
            ),
            //down  CircleAvatar
            Text(
              UserDataService.username ?? '',
              style: TextStyle(
                color: Colors.black,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 20),
            ListTile(
              onTap: () {
                Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (_) => BlocProvider.value(
                              value: context.read<CartIconBuilderCubit>(),
                              child: FavoritesView(),
                            )));
              },
              title: Text(
                'Favorites',
                style: TextStyle(
                    color: Colors.black,
                    fontSize: 16,
                    fontWeight: FontWeight.bold),
              ),
              trailing: Icon(
                Icons.favorite,
                color: Colors.red,
              ),
            ),
            //Settings
            ListTile(
              title: Text(
                'Settings',
                style: TextStyle(
                    color: Colors.black,
                    fontSize: 16,
                    fontWeight: FontWeight.bold),
              ),
              trailing: Icon(
                Icons.settings,
                color: Colors.black,
              ),
              onTap: () {
                Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const SettingsView(),
                    ));
              },
            ),
            Spacer(),
            ListTile(
              title: Text(
                'Logout',
                style: TextStyle(
                    color: Colors.red,
                    fontSize: 16,
                    fontWeight: FontWeight.w400),
              ),
              trailing: Icon(
                Icons.exit_to_app_sharp,
                color: Colors.red,
              ),
              onTap: () async {
                UserDataService.dispose();
                await LocalStorageService.instance.removeAll();
                if (context.mounted) {
                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(builder: (context) => const LoginView()),
                    (route) => true,
                  );
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}
