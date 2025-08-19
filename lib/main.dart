import 'export.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
       Widget build(BuildContext context) {
      return   ScreenUtilInit(
          designSize: Size(375, 812),
          minTextAdapt: true,
          splitScreenMode: true,
          child:  GetMaterialApp(
                  title: 'task',
              initialBinding: AppBindings(),
                  debugShowCheckedModeBanner: false,
            initialRoute: AppRoutes.splash,
            getPages: AppRoutes.routes
                )
      );
    }
}


