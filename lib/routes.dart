import 'package:get/get.dart';
import 'package:carepoint/pages/splash_page.dart';
import 'package:carepoint/pages/login_page.dart';
import 'package:carepoint/pages/form_login.dart';
import 'package:carepoint/pages/home_page.dart';  
import 'package:carepoint/pages/notification_page.dart';  
import 'package:carepoint/pages/conselor_page.dart';   
import 'package:carepoint/pages/page_konselor/cheryl_tan.dart';
import 'package:carepoint/pages/page_konselor/illiyin.dart';
import 'package:carepoint/pages/page_konselor/nadine_pratama.dart';
import 'package:carepoint/pages/page_konselor/samantha_ng.dart'; 
import 'package:carepoint/pages/searching_page.dart';   
import 'package:carepoint/pages/searching_succesfull.dart';

class Routes {
  static const splashPage = "/splashPage";
  static const loginPage = "/loginPage";
  static const loginFormPage = "/loginFormPage";
  static const homePage = "/homePage";    
  static const notificationPage = "/notification";         
  static const conselorPage = "/conselorpage";         
  static const cherylTan = "/cheryl";
  static const illiyin = "/illiyin";
  static const nadinePratama = "/nadine";
  static const samanthaNg = "/samantha";
  static const searchingPage = "/searching";
  static const searchingSucces = "/succes";

  static final myPages = [
    GetPage(name: splashPage, page: () => SplashPage()),
    GetPage(name: loginPage, page: () => LoginPage()),
    GetPage(name: loginFormPage, page: () => FormLogin()),
    GetPage(name: homePage, page: () => HomePage()),       
    GetPage(name: notificationPage, page: () => NotificationPage()),
    GetPage(name: conselorPage, page: () => ConselorPage()),
    GetPage(name: cherylTan, page: () => CherylTan()),
    GetPage(name: illiyin, page: () => Illiyin()),
    GetPage(name: nadinePratama, page: () => NadinePratama()),
    GetPage(name: samanthaNg, page: () => SamanthaNg()),
    GetPage(name: searchingPage, page: () => SearchingPage()),
    GetPage(name: searchingSucces, page: () => SearchingSuccesfull()),

    GetPage(
      name: loginPage,
      page: () => LoginPage(),
      transition: Transition.fadeIn, // efek transisi dari splash ke login_page
      transitionDuration: Duration(milliseconds: 800), // Durasi animasi
    ),

    
  ];
}