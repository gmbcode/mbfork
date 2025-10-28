import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'firebase_options.dart';
import 'features/auth/data/firebase_auth_repo.dart';
import 'features/auth/presentation/components/loading.dart';
import 'features/auth/presentation/cubits/auth_cubit.dart';
import 'features/auth/presentation/cubits/auth_states.dart';
import 'features/auth/presentation/pages/auth_page.dart';
import 'features/home/data/firebase_post_repo.dart';
import 'features/home/presentation/cubits/post_cubit.dart';
import 'features/home/presentation/pages/home_page.dart';
import 'features/moderation/data/firebase_moderation_repo.dart';
import 'features/moderation/presentation/cubits/moderation_cubit.dart';
import 'themes/dark_mode.dart';
import 'themes/light_mode.dart';

// =====================================================
// MAIN ENTRY POINT - START HERE!
// =====================================================

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // =====================================================
  // FIREBASE SETUP
  // =====================================================
  // Initialize Firebase with your firebase_options.dart file
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  // =====================================================
  // START THE APP
  // =====================================================
  runApp(const MyApp());
}

// =====================================================
// APP WIDGET - HANDLES ROUTING & STATE MANAGEMENT
// =====================================================

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Moonbase',
      theme: lightMode,
      darkTheme: darkMode,
      home: _buildFullApp(),
    );
  }

  // =====================================================
  // FULL APP - LOADS WITH FIREBASE
  // =====================================================
  Widget _buildFullApp() {
    return MultiBlocProvider(
      // Set up all state management (BLoC pattern)
      providers: [
        // Handles user authentication (login/register/logout)
        BlocProvider<AuthCubit>(
          create: (context) =>
              AuthCubit(authRepo: FirebaseAuthRepo())..checkAuth(),
        ),

        // Handles blocking users & reporting content
        BlocProvider<ModerationCubit>(
          create: (context) =>
              ModerationCubit(moderationRepo: FirebaseModerationRepo()),
        ),

        // Handles posts & comments
        BlocProvider<PostCubit>(
          create: (context) => PostCubit(
            postRepo: FirebasePostRepo(),
            moderationCubit: context.read<ModerationCubit>(),
          ),
        ),
      ],

      // Main app navigation based on authentication state
      child: BlocConsumer<AuthCubit, AuthState>(
        builder: (context, state) {
          // User not logged in → Show login/register pages
          if (state is Unauthenticated) return const AuthPage();

          // User logged in → Show main app (home page)
          if (state is Authenticated) return const HomePage();

          // Loading → Show loading spinner
          return const LoadingScreen();
        },

        // Listen for state changes to show errors
        listener: (context, state) {
          // Show error messages to user
          if (state is AuthError) {
            ScaffoldMessenger.of(context)
                .showSnackBar(SnackBar(content: Text(state.message)));
          }
        },
      ),
    );
  }
}
