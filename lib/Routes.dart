import 'package:flutter/animation.dart';
import 'package:get/get.dart';
import 'package:helia/view/bottom_Navigators.dart';
import 'package:helia/view/forgot_and_reset_pass/forgot_pass.dart';
import 'package:helia/view/forgot_and_reset_pass/new_pass.dart';
import 'package:helia/view/forgot_and_reset_pass/otp_filled.dart';
import 'package:helia/view/home/home.dart';
import 'package:helia/view/home/notifications.dart';
import 'package:helia/view/home/recently_booked.dart';
import 'package:helia/view/hotel_detail/confirm_payment.dart';
import 'package:helia/view/hotel_detail/gallery_photos.dart';
import 'package:helia/view/hotel_detail/hotel_detail.dart';
import 'package:helia/view/hotel_detail/location.dart';
import 'package:helia/view/hotel_detail/name_of_reservation.dart';
import 'package:helia/view/hotel_detail/new_card.dart';
import 'package:helia/view/hotel_detail/payment.dart';
import 'package:helia/view/hotel_detail/payment_choosed.dart';
import 'package:helia/view/hotel_detail/reviews.dart';
import 'package:helia/view/hotel_detail/select_date.dart';
import 'package:helia/view/hotel_detail/view_ticket.dart';
import 'package:helia/view/my_hotel/cancel_booking.dart';
import 'package:helia/view/my_hotel/hotel_booking.dart';
import 'package:helia/view/on_boarding/onboarding.dart';
import 'package:helia/view/on_boarding/splash_screen_one.dart';
import 'package:helia/view/on_boarding/splash_screen_two.dart';
import 'package:helia/view/profile_and_settings/edit_profile.dart';
import 'package:helia/view/profile_and_settings/profile.dart';
import 'package:helia/view/profile_and_settings/security.dart';
import 'package:helia/view/profile_and_settings/setting_notification.dart';
import 'package:helia/view/search/search_page.dart';
import 'package:helia/view/sign_in_and_sign_up/blank_form.dart';
import 'package:helia/view/sign_in_and_sign_up/lets_you_in.dart';
import 'package:helia/view/sign_in_and_sign_up/sign_in.dart';
import 'package:helia/view/sign_in_and_sign_up/sign_up.dart';

List<GetPage> getPages = [
  GetPage(name: '/', page: () => SplashScreenOne()),
  GetPage(name: '/SplashScreenOne', page: () => SplashScreenOne()),
  GetPage(name: '/SplashScreenTwo', page: () => SplashScreenTwo()),
  GetPage(name: '/Onboarding', page: () => Onboarding()),
  GetPage(name: '/LetsYouIn', page: () => LetsYouIn()),
  GetPage(name: '/SignUp', page: () => SignUp()),
  GetPage(name: '/SignIn', page: () => SignIn()),
  GetPage(name: '/BlankForm', page: () => BlankForm()),
  GetPage(name: '/ForgotPass', page: () => ForgotPass()),
  GetPage(name: '/OtpFilled', page: () => OtpFilled()),
  GetPage(name: '/NewPass', page: () => NewPass()),
  GetPage(name: '/BottomNavigators', page: () => BottomNavigators()),
  GetPage(name: '/Home', page: () => Home()),
  GetPage(name: '/Notifications', page: () => Notifications()),
  GetPage(name: '/RecentlyBooked', page: () => RecentlyBooked()),
  GetPage(name: '/SearchPage', page: () => SearchPage()),
  GetPage(name: '/HotelDetail', page: () => HotelDetail()),
  GetPage(name: '/GalleryPhotos', page: () => GalleryPhotos()),
  GetPage(name: '/Location', page: () => Location()),
  GetPage(name: '/Reviews', page: () => Reviews()),
  GetPage(name: '/SelectDate', page: () => SelectDate()),
  GetPage(name: '/NameOfReservation', page: () => NameOfReservation()),
  GetPage(name: '/Payment', page: () => Payment()),
  GetPage(name: '/NewCard', page: () => NewCard()),
  GetPage(name: '/PaymentChoosed', page: () => PaymentChoosed()),
  GetPage(name: '/ConfirmPayment', page: () => ConfirmPayment()),
  GetPage(name: '/ViewTicket', page: () => ViewTicket()),
  GetPage(name: '/HotelBooking', page: () => HotelBooking()),
  GetPage(name: '/CancelBooking', page: () => CancelBooking()),
  GetPage(name: '/Profile', page: () => Profile()),
  GetPage(name: '/EditProfile', page: () => EditProfile()),
  GetPage(name: '/SettingNotification', page: () => SettingNotification()),
  GetPage(name: '/Security', page: () => Security()),
];
