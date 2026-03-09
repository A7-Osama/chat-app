import 'package:a7_chat/screens/cubit/chat_cubit/chat_cubit.dart';
import 'package:a7_chat/screens/cubit/login_cubit/login_cubit.dart';
import 'package:a7_chat/screens/cubit/register_cubit/register_cubit.dart';
import 'package:a7_chat/widgets/cubits/text_cubit/text_cubit.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:a7_chat/firebase_options.dart';
import 'package:a7_chat/screens/chat_page.dart';
import 'package:a7_chat/screens/login_page.dart';
import 'package:a7_chat/screens/register_page.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  runApp(const A7Chat());
}

class A7Chat extends StatelessWidget {
  const A7Chat({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => LoginCubit()),
        BlocProvider(create: (context) => RegisterCubit()),
        BlocProvider(create: (context) => ChatCubit()),
        BlocProvider(create: (context) => TextCubit()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        routes: {
          LoginPage.id: (context) => const LoginPage(),
          RegisterPage.id: (context) => const RegisterPage(),
          ChatPage.id: (context) => ChatPage(),
        },
        initialRoute: LoginPage.id,
      ),
    );
  }
}
