import 'package:bluetooth_projectt/app/ui/skaffold.dart';
import 'package:bluetooth_projectt/features/user_info/presentation/widget/user_info_form.dart';
import 'package:flutter/cupertino.dart';

class UserInfoScreen extends StatelessWidget {
  const UserInfoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Skaffold(
      title: "Enter Info",
      body: SingleChildScrollView(
        physics: AlwaysScrollableScrollPhysics(),
        child: UserInfoForm(),
      ),
    );
  }
}
