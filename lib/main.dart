import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:workshop_4/core/blocs/cart_bloc/bloc/cart_bloc.dart';
import 'package:workshop_4/core/blocs/favorite_bloc/bloc/favorite_bloc.dart';
import 'package:workshop_4/core/blocs/product_bloc/bloc/product_bloc.dart';
import 'package:workshop_4/core/blocs/product_bloc/bloc/product_event.dart';
import 'package:workshop_4/core/config/sl.dart';
import 'package:workshop_4/services/product_service.dart';
import 'package:workshop_4/views/splash_view.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await setup();

  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) =>
              ProductBloc(service: ProductService())..add(LoadProducts()),
        ),
        BlocProvider(create: (_) => FavoriteBloc()),
        BlocProvider(create: (_) => CartBloc()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: SplashView());
  }
}
