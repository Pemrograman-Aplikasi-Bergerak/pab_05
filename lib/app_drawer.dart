import 'package:material_ui/material_ui.dart';

class AppDrawer extends StatelessWidget {
  final int selectedIndex;

  const AppDrawer({super.key, required this.selectedIndex});

  static const List<String> _routes = ['/', '/profil_example', '/profil_edit'];

  void _onItemClicked(BuildContext context, int index) {
    // Close the drawer
    Navigator.pop(context);

    if (selectedIndex == index) return;

    Navigator.pushReplacementNamed(context, _routes[index]);
  }

  @override
  Widget build(BuildContext context) {
    return NavigationDrawer(
      selectedIndex: selectedIndex,
      onDestinationSelected: (int index) => _onItemClicked(context, index),
      children: [
        const Padding(
          padding: EdgeInsets.fromLTRB(28, 16, 16, 10),
          child: Text(
            'Navigation',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
        ),
        const NavigationDrawerDestination(
          icon: Icon(Icons.home_outlined),
          selectedIcon: Icon(Icons.home),
          label: Text('Home'),
        ),
        const NavigationDrawerDestination(
          icon: Icon(Icons.star),
          label: Text('Profil Example'),
        ),
        const NavigationDrawerDestination(
          icon: Icon(Icons.star),
          label: Text('Edit Profil'),
        ),
        // const NavigationDrawerDestination(
        //   icon: Icon(Icons.star),
        //   label: Text('Example 03'),
        // ),
        // const NavigationDrawerDestination(
        //   icon: Icon(Icons.star),
        //   label: Text('Example 04'),
        // ),
        // const NavigationDrawerDestination(
        //   icon: Icon(Icons.star),
        //   label: Text('Example 05'),
        // ),
        // const NavigationDrawerDestination(
        //   icon: Icon(Icons.star),
        //   label: Text('Example 06'),
        // ),
        // const NavigationDrawerDestination(
        //   icon: Icon(Icons.star),
        //   label: Text('Example 07'),
        // ),
        // const NavigationDrawerDestination(
        //   icon: Icon(Icons.star),
        //   label: Text('Example 08'),
        // ),
        // const NavigationDrawerDestination(
        //   icon: Icon(Icons.star),
        //   label: Text('Example 09'),
        // ),
        // const NavigationDrawerDestination(
        //   icon: Icon(Icons.star),
        //   label: Text('Example 10'),
        // ),
        // const NavigationDrawerDestination(
        //   icon: Icon(Icons.star),
        //   label: Text('Example Salam'),
        // ),
      ],
    );
  }
}
