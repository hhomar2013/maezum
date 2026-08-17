// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:maezum/models/UserModel.dart';
// import 'package:maezum/modules/bloc/customer_cubit.dart';
// import 'package:maezum/shared/components/constant.dart';
// import 'package:maezum/shared/util/size_config.dart';
// import 'package:toastification/toastification.dart';
//
// class CustomerProfileScreen extends StatelessWidget {
//   const CustomerProfileScreen({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     CustomerCubit.get(context).getCustomerData();
//
//     return Scaffold(
//       appBar: AppBar(
//         title: Text("الملف الشخصي"),
//         centerTitle: true,
//         actions: [
//           IconButton(
//             icon: Icon(Icons.logout, color: Colors.red),
//             onPressed: () async {
//               await CustomerCubit.get(context).logout(context);
//             },
//           ),
//         ],
//       ),
//       body: BlocBuilder<CustomerCubit, CustomerState>(
//         builder: (context, state) {
//           if (state is CustomerLoading) {
//             return Center(child: CircularProgressIndicator());
//           } else if (state is CustomerLoaded) {
//             final CustomerModel customer = state.customer;
//
//             return Padding(
//               padding: const EdgeInsets.all(16.0),
//               child: Column(
//                 children: [
//                   // CircleAvatar(
//                   //   radius: 40,
//                   //   child: Icon(Icons.person, size: 40),
//                   // ),
//                   // SizedBox(height: 16),
//                   // ProfileField(label: "الاسم", value: customer.name),
//                   // ProfileField(label: "البريد", value: customer.email),
//                   // ProfileField(label: "الهاتف", value: customer.phone ?? "غير متوفر"),
//                   // ProfileField(label: "العنوان", value: customer.location ?? "غير متوفر"),
//                   // SizedBox(height: 20),
//                   // ElevatedButton(
//                   //   onPressed: () {
//                   //     Navigator.pushNamed(context, '/edit-profile');
//                   //   },
//                   //   child: Text("تعديل البيانات"),
//                   // )
//                   Container(
//                     height: SizeConfig.defaultSize! * 2.2,
//                     decoration: BoxDecoration(
//                       borderRadius: BorderRadius.circular(25),
//                       color: Colors.black38,
//                     ),
//                     child: Stack(
//                       children: [
//                         Padding(
//                           padding: const EdgeInsets.symmetric(
//                             horizontal: 20,
//                             vertical: 30,
//                           ),
//                           child: Column(
//                             children: [
//                               ProfileField(
//                                 label: "الاسم",
//                                 value: customer.name,
//                               ),
//                               ProfileField(
//                                 label: "البريد",
//                                 value: customer.email,
//                               ),
//                               ProfileField(
//                                 label: "الهاتف",
//                                 value: customer.phone ?? "غير متوفر",
//                               ),
//                               ProfileField(
//                                 label: "العنوان",
//                                 value: customer.location ?? "غير متوفر",
//                               ),
//                             ],
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                 ],
//               ),
//             );
//           } else if (state is CustomerError) {
//             return Center(child: Text(state.message));
//           } else {
//             return Container();
//           }
//         },
//       ),
//     );
//   }
// }
//
// class ProfileField extends StatelessWidget {
//   final String label;
//   final String value;
//
//   const ProfileField({required this.label, required this.value});
//
//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       children: [
//         Row(
//           children: [
//             Text("$label: ", style: TextStyle(fontWeight: FontWeight.bold)),
//             Expanded(child: Text(value)),
//           ],
//         ),
//         Divider(),
//       ],
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:maezum/models/UserModel.dart';
import 'package:maezum/modules/bloc/customer_cubit.dart';
import 'package:maezum/shared/components/constant.dart';
import 'package:maezum/shared/util/size_config.dart';

class CustomerProfileScreen extends StatelessWidget {
  const CustomerProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    CustomerCubit.get(context).getCustomerData();

    return Scaffold(
      appBar: AppBar(
        title: const Text("الملف الشخصي"),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout, color: Colors.orange),
            onPressed: () async {
              await CustomerCubit.get(context).logout(context);
            },
          ),
        ],
      ),
      body: BlocBuilder<CustomerCubit, CustomerState>(
        builder: (context, state) {
          if (state is CustomerLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is CustomerLoaded) {
            final CustomerModel customer = state.customer;

            return SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  /// ================= Avatar + Name =================
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(vertical: 24),
                    decoration: BoxDecoration(
                      color: primaryColor,
                      borderRadius: BorderRadius.circular(25),
                    ),
                    child: Column(
                      children: [
                        const CircleAvatar(
                          radius: 45,
                          backgroundColor: Colors.white,
                          child: Icon(
                            Icons.person,
                            size: 45,
                            color: Colors.black,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          customer.name,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          customer.email,
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey.shade300,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 20),

                  /// ================= Info Card =================
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        ProfileItem(
                          icon: Icons.phone,
                          label: "رقم الهاتف",
                          value: customer.phone ?? "غير متوفر",
                        ),
                        const Divider(),
                        ProfileItem(
                          icon: Icons.location_on,
                          label: "العنوان",
                          value: customer.location ?? "غير متوفر",
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          }

          if (state is CustomerError) {
            return Center(child: Text(state.message));
          }

          return const SizedBox();
        },
      ),
    );
  }
}

/// ================= Profile Item Widget =================
class ProfileItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const ProfileItem({
    super.key,
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CircleAvatar(
          radius: 18,
          backgroundColor: primaryColor,
          child: Icon(icon, size: 18, color: Colors.white),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: const TextStyle(fontSize: 13, color: Colors.grey),
              ),
              const SizedBox(height: 4),
              Text(
                value,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
