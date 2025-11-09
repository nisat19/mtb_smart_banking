import 'dart:async';
import 'dart:developer';
import 'dart:io';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:global_configuration/global_configuration.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/extentions/extentions.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/res/util/connection_status.dart';
import 'package:mtb_smart_banking/res/util/route_generator.dart';
import 'package:mtb_smart_banking/res/util/state_variable.dart';
import 'package:mtb_smart_banking/res/widget/button_primary.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/views/auth/view_model/auth_view_model.dart';
import 'package:mtb_smart_banking/views/miscellaneous/LanguageChangeProvider.dart';
import 'package:mtb_smart_banking/views/model/personal_info/personal_data.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_provider.dart';
import 'package:mtb_smart_banking/views/theme/style/theme_style.dart';
import 'package:shared_preferences/shared_preferences.dart';

//Firebase Messaging Initialization
late FirebaseMessaging messaging;

class NavigationService {
  static final GlobalKey<NavigatorState> navigatorKey =
      GlobalKey<NavigatorState>();
}

Future<void> main() async {
  try {
    WidgetsFlutterBinding.ensureInitialized();
    await GlobalConfiguration().loadFromAsset('configurations');
    ConnectionStatusSingleton connectionStatus =
        ConnectionStatusSingleton.getInstance();
    connectionStatus.initialize();

    HttpOverrides.global = MyHttpOverrides();
  } catch (_) {}

  //Firebase Initialization
  try {
    await Firebase.initializeApp();
    messaging = FirebaseMessaging.instance;
    FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);
    requestPermission();
    //getToken();
  } catch (e) {
    debugPrint("Firebase initialization failed: $e");
  }
  try {
    AppHelper.handleAndroid15UI();
  } catch (e) {}

  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]).then((_) {
    runApp(const ProviderScope(child: MyApp()));
  });
}

//Get Firebase Token
void getToken() async {
  String? token = await messaging.getToken();
  print("FCM Token: $token");
}

// Firebase Request Permission
void requestPermission() async {
  NotificationSettings settings = await messaging.requestPermission(
    alert: true,
    badge: true,
    sound: true,
  );

  // await Permission.camera.request();
  // await Permission.microphone.request();

  if (settings.authorizationStatus == AuthorizationStatus.authorized) {
    print('User granted permission');
  } else if (settings.authorizationStatus == AuthorizationStatus.provisional) {
    print('User granted provisional permission');
  } else {
    print('User declined or has not accepted permission');
  }
}

//Handle Firebase Message
void handleNotifications(BuildContext context) {
  FirebaseMessaging.onMessage.listen((RemoteMessage message) {
    if (message.data.isNotEmpty) {
      String? imageUrl = message.data['image'];
      String? title = message.data['title'];
      String? messageBody = message.data['message'];
      String? link = message.data['link'];

      if (title != null && messageBody != null) {
        // Show full-screen dialog with the message data
        showDialog(
          context: NavigationService.navigatorKey.currentContext!,
          builder: (context) => PushNotificationCard(
            image: imageUrl,
            title: title,
            message: messageBody,
            link: link,
          ),
        );
      }
    }
  });

  FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
    if (message.data.isNotEmpty) {
      String? imageUrl = message.data['image'];
      String? title = message.data['title'];
      String? messageBody = message.data['message'];
      String? link = message.data['link'];

      if (title != null && messageBody != null) {
        // Show full-screen dialog with the message data
        showDialog(
          context: NavigationService.navigatorKey.currentContext!,
          builder: (context) => PushNotificationCard(
            image: imageUrl,
            title: title,
            message: messageBody,
            link: link,
          ),
        );
      }
    }
  });

  FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);
}

Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp();
  if (message.data.isNotEmpty) {
    String? imageUrl = message.data['image'];
    String? title = message.data['title'];
    String? messageBody = message.data['message'];
    String? link = message.data['link'];

    if (title != null && messageBody != null) {
      // Show full-screen dialog with the message data
      showDialog(
        context: NavigationService.navigatorKey.currentContext!,
        builder: (context) => PushNotificationCard(
          image: imageUrl,
          title: title,
          message: messageBody,
          link: link,
        ),
      );
    }
  }
}

//Push Notification Full Screen Dialog
class PushNotificationCard extends StatelessWidget {
  final String? image;
  final String? title;
  final String? message;
  final String? link;

  const PushNotificationCard(
      {super.key, this.image, this.title, this.message, this.link});

  @override
  Widget build(BuildContext context) {
    const double eightDp = 8.0; // Equivalent to @dimen/eightDp
    const double radius = 10.0; // Card corner radius

    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(radius),
      ),
      color: Theme.of(context).extension<CustomThemes>()?.backgroundColor ??
          Colors.white,
      margin: const EdgeInsets.all(eightDp),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Image
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: double.infinity,
                    constraints: const BoxConstraints(minHeight: 300),
                    child: ClipRRect(
                      borderRadius: const BorderRadius.only(
                        topLeft:
                            Radius.circular(radius), // Adjust radius as needed
                        topRight: Radius.circular(radius),
                      ),
                      clipBehavior: Clip.antiAlias,
                      child: Image.network(
                        image ?? '', // Replace with your image asset
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  const SizedBox(height: eightDp * 3),

                  // Title Text
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: eightDp),
                    child: Text(
                      title ?? '', // Replace with dynamic title
                      style: textBodyBold.copyWith(
                          color: Theme.of(context)
                                  .extension<CustomThemes>()!
                                  .textPrimary ??
                              Theme.of(context).colorScheme.primary),
                    ),
                  ),
                  const SizedBox(height: eightDp * 2),

                  // Message Text
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: eightDp),
                    child: Text(
                      message ?? '',
                      style: textSmall.copyWith(
                          color: Theme.of(context)
                                  .extension<CustomThemes>()
                                  ?.textPrimary ??
                              Theme.of(context).colorScheme.primary),
                    ),
                  )
                ],
              ),
            ),
          ),

          // Close Button
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              MiniButton(
                isDefault: false,
                onPressed: () {
                  Navigator.of(context).pop();
                },
                text: 'Close',
              ),
              const SizedBox(width: eightDp),
              Visibility(
                visible: link != null && link!.isNotEmpty,
                child: MiniButton(
                    isDefault: true,
                    onPressed: () {
                      if (link != null && link!.isNotEmpty) {
                        AppHelper.launchURL(link!);
                      }
                    },
                    text: 'Read More'),
              )
            ],
          ),
        ],
      ),
    );
  }
}

final languageChangeProvider =
    StateProvider<LanguageChangeProvider>((ref) => LanguageChangeProvider());

class MyApp extends ConsumerStatefulWidget {
  // String locale;
  // int themePosition;
  const MyApp({super.key});

  @override
  ConsumerState<MyApp> createState() => _MyAppState();
}

class _MyAppState extends ConsumerState<MyApp> with WidgetsBindingObserver {
  late Timer _timer;
  //Firebase Analytics
  // final FirebaseAnalytics _analytics = FirebaseAnalytics.instance;
  // static FirebaseAnalyticsObserver observer =
  //     FirebaseAnalyticsObserver(analytics: _analytics);
  Styles styles = Styles();

  void startTimer() {
    const oneSec = Duration(seconds: 30);
    _timer = Timer.periodic(
      oneSec,
      (Timer timer) {
        _logOutUser();
      },
    );
  }

  Future<void> _logOutUser() async {
    if (checkCurrentRoute()) {
      return;
    }

    CommonGlobalResponse response = await ref.read(authSessionProvider.future);
    if (!response.globalResponse!.isValid! &&
        response.globalResponse!.statusCode != null) {
      final statusCode = await response.globalResponse!.statusCode!.decrypted();
      if (statusCode == "440") {
        _timer.cancel();
        AppHelper.of(NavigationService.navigatorKey.currentContext!)
            .sesstionExpired(ref);
      }
    }
  }

  Future<void> _handleUserInteraction() async {
    if (checkCurrentRoute()) {
      startTimer();
    }

    SharedPreferences.getInstance().then((prefs) {
      String value = prefs.get('lanValue') != null
          ? prefs.get('lanValue') as String
          : 'en';
      prefs.setString('lanValue', value);

      bool darkDefault = prefs.getBool("DARK_THEME_DEFAULT") ?? false;
      int themeIndex = !darkDefault ? 0 : prefs.getInt("THEME_INDEX") ?? 0;
      prefs.setBool("DARK_THEME_DEFAULT", true);
      ref.read(themeProvider.notifier).setTheme(getThemeType(themeIndex));
      ref.read(selectedThemeIndex.notifier).state = themeIndex;
    });
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);

    SchedulerBinding.instance.addPostFrameCallback((_) {
      _handleUserInteraction();
      handleNotifications(context);
    });
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    switch (state) {
      case AppLifecycleState.paused:
        break;
      case AppLifecycleState.resumed:
        _logOutUser().then((v) {
          startTimer();
        });
        break;
      case AppLifecycleState.inactive:
        break;
      case AppLifecycleState.detached:
        break;
      default:
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    final data = ref.watch(languageChangeProvider);
    final themeNotifer = ref.watch(themeProvider); //(widget.themePosition)
    return Builder(builder: (context) {
      SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle.light.copyWith(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness:
            Theme.of(context).extension<CustomThemes>()?.themeMode ??
                Brightness.light,
        statusBarBrightness:
            Theme.of(context).extension<CustomThemes>()?.themeMode ??
                Brightness.light,
      ));

      return MediaQuery(
        data: MediaQuery.of(context)
            .copyWith(textScaler: TextScaler.noScaling, boldText: false),
        child: MaterialApp(
          debugShowCheckedModeBanner: false,
          onGenerateTitle: (context) => S.of(context).title,
          onGenerateRoute: RouteGenerator.generateRoute,
          navigatorKey: NavigationService.navigatorKey,
          theme: styles.themeData(themeNotifer.themeTypeName, context),
          // locale: Provider.of<LanguageChangeProvider>(context, listen: true
          //     .currentLocale,
          locale: data.currentLocale ?? const Locale('en'),
          initialRoute: 'AppLogin',
          localizationsDelegates: const [
            S.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          supportedLocales: S.delegate.supportedLocales,
        ),
      );
    });
  }

  bool checkCurrentRoute() {
    return RouteGenerator.lastRoute.contains('AppLogin') ||
        RouteGenerator.lastRoute.contains('ForgetPassword') ||
        RouteGenerator.lastRoute.contains('ExploreGuestView') ||
        RouteGenerator.lastRoute.contains('MicrositeContent') ||
        RouteGenerator.lastRoute.contains('PriviledgeView') ||
        RouteGenerator.lastRoute.contains('AtmInfoView') ||
        RouteGenerator.lastRoute.contains('BranchInfoView') ||
        RouteGenerator.lastRoute.contains('SupportView') ||
        RouteGenerator.lastRoute.contains('ForgetUserIdVerifyScreen') ||
        RouteGenerator.lastRoute.contains('CommonSuccessFailedScreen') ||
        RouteGenerator.lastRoute.contains('ForgetPasswordValidationScreen') ||
        RouteGenerator.lastRoute
            .contains('ForgetPasswordVerifyMobileEmailScreen') ||
        RouteGenerator.lastRoute
            .contains('ForgetPasswordSetNewPasswordScreen') ||
        RouteGenerator.lastRoute
            .contains('RegistrationMobileVerificationStepOne') ||
        RouteGenerator.lastRoute.contains('RegistrationVerifyMobileOtp') ||
        RouteGenerator.lastRoute
            .contains('RegstrationMethodSelectionStepTwo') ||
        RouteGenerator.lastRoute
            .contains('RegistrationUserInfoInputStepThree') ||
        RouteGenerator.lastRoute.contains('AgentBankingView') ||
        RouteGenerator.lastRoute.contains('RegisterWithAcc') ||
        RouteGenerator.lastRoute.contains('RegisterWithCard') ||
        RouteGenerator.lastRoute.contains('PinLoginView');
  }
}

class MyHttpOverrides extends HttpOverrides {
  @override
  HttpClient createHttpClient(SecurityContext? context) {
    return super.createHttpClient(context)
      ..badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;
  }
}
