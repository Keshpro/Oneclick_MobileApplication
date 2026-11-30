
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_app_check/firebase_app_check.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'firebase_options.dart';
import 'app/app.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // ==========================================
  // 1. Initialize Firebase
  // ==========================================

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  debugPrint(
    'OneClick: Firebase Initialized Successfully',
  );

  if (kDebugMode) {
    debugPrint(
      'OneClick: Firebase Project ID: '
      '${Firebase.app().options.projectId}',
    );

    debugPrint(
      'OneClick: Firebase App ID: '
      '${Firebase.app().options.appId}',
    );
  }

  // ==========================================
  // 2. Initialize Firebase App Check
  // ==========================================

  bool appCheckActivated = false;

  try {
    if (kIsWeb) {
      if (kDebugMode) {
        // Read fixed debug token from dart-define
        const debugToken = String.fromEnvironment(
          'APP_CHECK_DEBUG_TOKEN',
          defaultValue: '',
        );

        await FirebaseAppCheck.instance.activate(
          providerWeb: WebDebugProvider(
            debugToken:
                debugToken.isNotEmpty ? debugToken : null,
          ),
        );

        appCheckActivated = true;

        debugPrint(
          'OneClick: Web App Check Debug Mode Enabled',
        );

        if (debugToken.isNotEmpty) {
          debugPrint(
            'OneClick: Fixed Debug Token Configured',
          );
        } else {
          debugPrint(
            'OneClick: Using Auto-Generated Debug Token',
          );
        }
      } else {
        // Production Web App Check
        const recaptchaSiteKey = String.fromEnvironment(
          'RECAPTCHA_V3_SITE_KEY',
          defaultValue: '',
        );

        if (recaptchaSiteKey.isNotEmpty) {
          await FirebaseAppCheck.instance.activate(
            providerWeb: ReCaptchaV3Provider(
              recaptchaSiteKey,
            ),
          );

          appCheckActivated = true;

          debugPrint(
            'OneClick: Web Production App Check Enabled',
          );
        } else {
          debugPrint(
            'OneClick Warning: reCAPTCHA site key is missing.',
          );
        }
      }
    } else if (
        defaultTargetPlatform == TargetPlatform.android ||
        defaultTargetPlatform == TargetPlatform.iOS ||
        defaultTargetPlatform == TargetPlatform.macOS) {

      // Android and Apple App Check
      await FirebaseAppCheck.instance.activate(
        providerAndroid: kDebugMode
            ? const AndroidDebugProvider()
            : const AndroidPlayIntegrityProvider(),

        providerApple: kDebugMode
            ? const AppleDebugProvider()
            : const AppleAppAttestProvider(),
      );

      appCheckActivated = true;

      debugPrint(
        'OneClick: Native App Check Enabled',
      );
    } else {
      debugPrint(
        'OneClick: App Check not configured for this platform.',
      );
    }
  } catch (e) {
    debugPrint(
      'OneClick: App Check Initialization Error: $e',
    );
  }

  // ==========================================
  // 3. Verify Firebase App Check Connection
  // ==========================================

  if (kDebugMode && appCheckActivated) {
    debugPrint(
      'OneClick: Testing Firebase App Check Connection...',
    );

    try {
      final token = await FirebaseAppCheck.instance
          .getToken(true)
          .timeout(
            const Duration(seconds: 20),
          );

      if (token != null && token.isNotEmpty) {
        debugPrint(
          'OneClick: App Check Status: SUCCESS',
        );

        debugPrint(
          'OneClick: App Check Token Received Successfully',
        );
      } else {
        debugPrint(
          'OneClick: App Check Status: FAILED',
        );

        debugPrint(
          'OneClick: App Check Token is Empty',
        );
      }
    } catch (e) {
      debugPrint(
        'OneClick: App Check Status: FAILED',
      );

      debugPrint(
        'OneClick: App Check Error: $e',
      );

      final error = e.toString().toLowerCase();

      if (error.contains('403')) {
        debugPrint(
          'OneClick: Firebase App Check Forbidden (403)',
        );

        debugPrint(
          'OneClick: Verify Debug Token Registration.',
        );

        debugPrint(
          'OneClick: Verify Firebase Web App ID.',
        );

        debugPrint(
          'OneClick: Verify Firebase API Key Restrictions.',
        );
      }

      if (error.contains('timeout')) {
        debugPrint(
          'OneClick: App Check Connection Timed Out.',
        );
      }
    }
  }

  // ==========================================
  // 4. Supabase Configuration
  // ==========================================

  const supabaseUrl =
      'https://ptustmvvlnddubqqowmp.supabase.co';

  const supabasePublishableKey =
      'sb_publishable_XSwpu4rj_ZBjMS-GKdo1rA_S0Nga1A9';

  // ==========================================
  // 5. Initialize Supabase
  // ==========================================

  await Supabase.initialize(
    url: supabaseUrl,
    publishableKey: supabasePublishableKey,

    accessToken: () async {
      return FirebaseAuth.instance.currentUser?.getIdToken();
    },
  );

  debugPrint(
    'OneClick: Supabase Initialized Successfully',
  );

  // ==========================================
  // 6. Launch OneClick Application
  // ==========================================

  debugPrint(
    'OneClick: Application Starting...',
  );

  runApp(const MyApp());
}
