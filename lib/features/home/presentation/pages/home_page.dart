import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../components/drawer.dart';
import '../../../auth/presentation/cubits/auth_cubit.dart';
import '../cubits/post_cubit.dart';
import '../cubits/post_states.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // Cubits
  late final postCubit = context.read<PostCubit>();

  @override
  void initState() {
    super.initState();

    // load posts initially (optional - removed for blank dashboard)
    // postCubit.loadPosts();
  }

  // BUILD UI
  @override
  Widget build(BuildContext context) {
    // SCAFFOLD
    return Scaffold(
      // APP BAR
      appBar: AppBar(
        title: const Text("Moonbase"),
        foregroundColor: Theme.of(context).colorScheme.primary,
      ),

      // DRAWER
      drawer: const MyDrawer(),

      // BODY - Blank Dashboard
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.dashboard_outlined,
              size: 100,
              color: Theme.of(context).colorScheme.primary,
            ),
            const SizedBox(height: 20),
            Text(
              "Welcome to Moonbase",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Theme.of(context).colorScheme.inversePrimary,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              "Your blank dashboard",
              style: TextStyle(
                fontSize: 16,
                color: Theme.of(context).colorScheme.primary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
