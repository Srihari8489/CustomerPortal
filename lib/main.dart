import 'package:customerportal/app/app_entry.dart';
import 'package:customerportal/app/app_navigator.dart';
import 'package:customerportal/views/asset_entry/controller/asset_entry_provider.dart';
import 'package:customerportal/views/asset_profile/controller/asset_profile_provider.dart';
import 'package:customerportal/views/auth/controller/signup_provider.dart';
import 'package:customerportal/views/brand/provider/brand_provider.dart';
import 'package:customerportal/views/enquiry/model/enquiry_provider.dart';
import 'package:customerportal/views/home/controller/offer_provider.dart';
import 'package:customerportal/views/tickets/controller/ticket_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:customerportal/views/auth/controller/login_provider.dart';
import 'package:customerportal/app/app_state.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      builder: (_, __) {
        return MultiProvider(
          providers: [
            ChangeNotifierProvider(
              create: (_) => AppState()..loadCurrentUser(), // 🔥
            ),
            ChangeNotifierProvider(create: (_) => LoginProvider()),
            ChangeNotifierProvider(create: (_) => EnquiryProvider()),
            ChangeNotifierProvider(create: (_) => AssetProfileProvider()),
            ChangeNotifierProvider(create: (_) => AssetEntryProvider()),
            ChangeNotifierProvider(create: (_) => BrandProvider()),
            ChangeNotifierProvider(create: (_) => SignupProvider()),
            ChangeNotifierProvider(create: (_) => TicketProvider()),
            ChangeNotifierProvider(create: (_) => OfferProvider()),
          ],
          child: MaterialApp(
            debugShowCheckedModeBanner: false,
            navigatorKey: AppNavigator.navigatorKey,
            title: 'Customer Portal',
            // 👇 GLOBAL THEME
            theme: ThemeData(
              fontFamily: 'Inter', // default app font
              textTheme: const TextTheme(
                bodyMedium: TextStyle(fontWeight: FontWeight.w400),
                titleLarge: TextStyle(
                  fontFamily: 'Poppins',
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            builder: (context, child) {
              return MediaQuery(
                data: MediaQuery.of(context).copyWith(
                  textScaler: const TextScaler.linear(1), // 👈 FIXED
                ),
                child: child!,
              );
            },
            home: const AppEntry(), // 🔥 THIS IS THE KEY
          ),
        );
      },
    );
  }
}
