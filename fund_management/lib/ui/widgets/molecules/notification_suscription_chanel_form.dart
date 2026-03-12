import 'package:flutter/material.dart';
import 'package:fund_management/data/utils/validator.dart';
import 'package:fund_management/ui/ions/app_colors.dart';
import 'package:fund_management/ui/ions/typos.dart';
import 'package:fund_management/ui/widgets/atoms/filled_button.dart';
import 'package:fund_management/ui/widgets/atoms/spacing.dart';
import 'package:fund_management/ui/widgets/atoms/text.dart';

class NotificationSuscriptionChanelForm extends StatefulWidget {
  const NotificationSuscriptionChanelForm({super.key});

  @override
  State<NotificationSuscriptionChanelForm> createState() =>
      _NotificationSuscriptionChanelFormState();
}

class _NotificationSuscriptionChanelFormState
    extends State<NotificationSuscriptionChanelForm> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Center(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16),
          child: ConstrainedBox(
            constraints: BoxConstraints(maxWidth: 400),
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    CText.dark(
                      'Subscribe to Fund',
                      style: TypoHeading.h2,
                      textAlign: TextAlign.center,
                    ),
                    Spacing.spacingV12,
                    CText.dark(
                      'Please, type your phone number or email for send you notifications about this fund',
                      style: TypoBody.body1,
                      textAlign: TextAlign.center,
                    ),
                    Spacing.spacingV12,
                    TextFormField(
                      validator: Validator.validateEmailOrPhone,
                      controller: _controller,
                      decoration: InputDecoration(
                        labelText: 'Notification Channel',
                      ),
                    ),
                    Spacing.spacingV12,
                    Row(
                      children: [
                        Expanded(
                          child: CFilledButton(
                            backgroundColor: AppColors.primary,
                            surfaceColor: AppColors.cardBackground,
                            onPressed: () {
                              final validate = _formKey.currentState
                                  ?.validate();
                              if (validate ?? false) {
                                Navigator.of(context).pop(_controller.text);
                              }
                            },
                            text: 'Confirm',
                          ),
                        ),
                        Spacing.spacingH12,
                        Expanded(
                          child: CFilledButton(
                            backgroundColor: AppColors.cardBackground,
                            surfaceColor: AppColors.primary,
                            onPressed: () => Navigator.of(context).pop(),
                            text: 'Cancel',
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
