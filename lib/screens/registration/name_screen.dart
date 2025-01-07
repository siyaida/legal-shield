import 'package:flutter/material.dart';
import 'package:legal_shield/network/my_fields.dart';
import 'package:legal_shield/utils/base_extensions.dart';
import 'package:legal_shield/utils/dimensions.dart';
import 'package:legal_shield/utils/providers_extension.dart';
import 'package:legal_shield/widgets/kaaba_scaffold.dart';
import 'package:legal_shield/widgets/stretch_button.dart';
import 'package:legal_shield/widgets/titled_textfield.dart';

import '../../models/user/user_model.dart';
import '../../network/api_service.dart';
import '../../widgets/base_editor.dart';

class NameScreen extends StatefulWidget {
  final UserModel user;
  final bool isLogin;
  final String? guestRoute;

  const NameScreen({
    super.key,
    required this.user,
    required this.isLogin,
    this.guestRoute,
  });

  @override
  State<NameScreen> createState() => _NameScreenState();
}

class _NameScreenState extends State<NameScreen> {
  String? _name;
  final _formKey = GlobalKey<FormState>();

  UserModel get user => widget.user;

  Future<void> _submit(BuildContext context) async {
    ApiService.fetch(
      context,
      callBack: () async {
        context.userProvider.userDocRef.update({
          MyFields.displayName: _name,
        });
        Navigator.pop(context);
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return KaabaScaffold(
      appBar: AppBar(),
      bottomNavigationBar: BottomAppBar(
        child: StretchedButton(
          child: Text(context.appLocalization.confirm),
          onPressed: () {
            if (_formKey.currentState!.validate()) {
              _submit(context);
            }
          },
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(kScreenMargin),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                context.appLocalization.congrats,
                style: const TextStyle(
                  fontWeight: FontWeight.w800,
                  fontSize: 18,
                ),
              ),
              Text(
                context.appLocalization.congratsText,
                style: const TextStyle(
                  fontWeight: FontWeight.w500,
                  fontSize: 16,
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 20),
                child: TitledTextField(
                  title: context.appLocalization.providerName,
                  child: BaseEditor(
                    textAlign: TextAlign.center,
                    hintText: "• • • • • •",
                    onChanged: (value) => _name = value,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
