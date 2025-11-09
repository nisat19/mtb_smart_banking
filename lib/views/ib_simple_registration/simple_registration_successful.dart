import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';

class SimpleRegistrationSuccessfulPage extends ConsumerStatefulWidget {
  const SimpleRegistrationSuccessfulPage({super.key});

  @override
  ConsumerState<SimpleRegistrationSuccessfulPage> createState() =>
      _SimpleRegistrationSuccessfulPageState();
}

class _SimpleRegistrationSuccessfulPageState
    extends ConsumerState<SimpleRegistrationSuccessfulPage> {
  // State variables
  //bool isReadOnlyMode = true;

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness:
            Theme.of(context).extension<CustomThemes>()?.themeMode ??
                Brightness.light,
        statusBarBrightness:
            Theme.of(context).extension<CustomThemes>()?.themeMode ??
                Brightness.light,
      ),
      child: Scaffold(
        backgroundColor:
            Theme.of(context).extension<CustomThemes>()?.backgroundColor ??
                Colors.white,
        body: Column(
          children: [
            extendedAppbar(context, 'Registration Status', true),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    const SizedBox(height: 20),
                    Icon(
                      Icons.check_circle,
                      color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.primaryAltarColor ??
                                    Theme.of(context).colorScheme.primary,
                      size: 80,
                    ),
                    const SizedBox(height: 20),
                    Text(
                      'Your registration is successful',
                      style: textBody.copyWith(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 20),
                    Text(
                      'Currently, your Internet Banking account is in read-only mode.\n\nTo enable transaction mode, use Card PIN for verification. You can also enable transaction mode by calling Contact Center at 16219.',
                      style: textBody.copyWith(
                        fontSize: 16,
                        color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ??
                                    Theme.of(context).colorScheme.primary,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 20),
                    // ElevatedButton(
                    //   onPressed: () {
                    //     setState(() {
                    //       // Toggle the read-only mode state
                    //       isReadOnlyMode = !isReadOnlyMode;
                    //     });
                    //   },
                    //   child: Text(isReadOnlyMode
                    //       ? 'Enable Transaction Mode'
                    //       : 'Switch to Read-Only Mode'),
                    // ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
