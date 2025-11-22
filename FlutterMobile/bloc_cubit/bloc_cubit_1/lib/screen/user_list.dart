// import 'package:flutter/material.dart';
// import '../cubit/users/user_cubit.dart';
// import '../cubit/users/user_state.dart';
// import '../model/usersModel.dart';

// class UserList extends StatefulWidget {
//   @override
//   _UserListState createState() => _UserListState();
// }

// class _UserListState extends State<UserList> {
//   late UserCubit _userCubit;

//   @override
//   void initState() {
//     super.initState();
//     _userCubit = UserCubit();
//     _userCubit.fetchUsers();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text('User List')),
//       body: StreamBuilder(
//         stream: _userCubit.stream,
//         builder: (context, snapshot) {
//           if (snapshot.hasData) {
//             switch (snapshot.data) {
//               case UserInitial():
//                 return Center(child: CircularProgressIndicator());
//               case UserLoading():
//                 return Center(child: CircularProgressIndicator());
//               case UserLoaded():
//                 var users = (snapshot.data as UserLoaded).users;
//                 return ListView.builder(
//                   itemCount: users.length,
//                   itemBuilder: (context, index) => ListTile(
//                     leading: CircleAvatar(child: Text('${users[index].id}')),
//                     title: Text(users[index].name),
//                   ),
//                 );
//               case UserError error:
//                 var errorMessage = (snapshot.data as UserError).error;
//                 return Center(child: Text(errorMessage));
//             }
//           }
//           return Center(child: CircularProgressIndicator());
//         },
//       ),
//     );
//   }

//   @override
//   void dispose() {
//     _userCubit.close();
//     super.dispose();
//   }
// }
