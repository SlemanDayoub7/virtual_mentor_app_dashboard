// import 'package:virtual_mentor_app_dashboard/core/enums/user_role_enum.dart';
// import 'package:virtual_mentor_app_dashboard/features/users/domain/entites/user_entity.dart';

// import '../models/user_model.dart';

// abstract class UsersLocalDataSource {
//   Future<List<UserModel>> getUsers();
//   Future<void> deleteUser(String id);
// }

// class UsersLocalDataSourceImpl implements UsersLocalDataSource {
//   final List<UserModel> _fakeUsers = [
//     const UserModel(
//       id: '1',
//       name: 'أحمد محمد',
//       email: 'ahmed@misaari.com',
//       role: UserRoleEnum.admin,
//       status: UserStatus.active,
//       avatarUrl: null,
//     ),
//     const UserModel(
//       id: '2',
//       name: 'سارة خالد',
//       email: 'sara.k@misaari.com',
//       role: UserRoleEnum.editor,
//       status: UserStatus.active,
//       avatarUrl: null,
//     ),
//     const UserModel(
//       id: '3',
//       name: 'ياسين علي',
//       email: 'yasine@misaari.com',
//       role: UserRoleEnum.student,
//       status: UserStatus.inactive,
//       avatarUrl: null,
//     ),
//     const UserModel(
//       id: '4',
//       name: 'منى حسن',
//       email: 'mona.h@misaari.com',
//       role: UserRoleEnum.editor,
//       status: UserStatus.active,
//       avatarUrl: null,
//     ),
//     const UserModel(
//       id: '5',
//       name: 'عمر الشريف',
//       email: 'omar.s@misaari.com',
//       role: UserRoleEnum.student,
//       status: UserStatus.active,
//       avatarUrl: null,
//     ),
//     const UserModel(
//       id: '6',
//       name: 'ليلى كريم',
//       email: 'layla.k@misaari.com',
//       role: UserRoleEnum.admin,
//       status: UserStatus.active,
//       avatarUrl: null,
//     ),
//     const UserModel(
//       id: '7',
//       name: 'فيصل الأحمد',
//       email: 'faisal.a@misaari.com',
//       role: UserRoleEnum.student,
//       status: UserStatus.inactive,
//       avatarUrl: null,
//     ),
//     const UserModel(
//       id: '8',
//       name: 'نورة سالم',
//       email: 'noura.s@misaari.com',
//       role: UserRoleEnum.editor,
//       status: UserStatus.active,
//       avatarUrl: null,
//     ),
//     const UserModel(
//       id: '9',
//       name: 'خالد البكر',
//       email: 'khaled.b@misaari.com',
//       role: UserRoleEnum.student,
//       status: UserStatus.active,
//       avatarUrl: null,
//     ),
//     const UserModel(
//       id: '10',
//       name: 'هند الزهراني',
//       email: 'hind.z@misaari.com',
//       role: UserRoleEnum.editor,
//       status: UserStatus.inactive,
//       avatarUrl: null,
//     ),
//   ];

//   @override
//   Future<List<UserModel>> getUsers() async {
//     await Future.delayed(const Duration(milliseconds: 600));
//     return List.from(_fakeUsers);
//   }

//   @override
//   Future<void> deleteUser(String id) async {
//     await Future.delayed(const Duration(milliseconds: 300));
//     _fakeUsers.removeWhere((u) => u.id == id);
//   }
// }
