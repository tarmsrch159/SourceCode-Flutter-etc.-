// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';

// import '../cubit/theme/theme_cubit.dart';

// class SettingsPage extends StatelessWidget {
//   const SettingsPage({Key? key}) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Center(
//         child: FloatingActionButton(
//           onPressed: () {
//             context.read<ThemeCubit>().changeTheme(
//                   context.read<ThemeCubit>().state.type == LightTheme()
//                       ? DarkTheme()
//                       : LightTheme(),
//                 );
//           },
//           tooltip: 'Change theme',
//           child: Icon(
//             Icons.color_lens,
//             color: Color(0xFF2B435D),
//           ),
//         ),
//       ),
//     );
//   }
// }
