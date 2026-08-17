import 'package:flutter/material.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:maezum/models/AppSettingModel.dart';
import 'package:story_view/controller/story_controller.dart';

import '../network/locale/cash_helper.dart';

var primaryColor = HexColor("#0f0cb1");
var orangeColor = HexColor("#ef5f35");
var yellowColor = HexColor("#ebbe4b");
var baseUrlOffline = 'http://10.0.2.2:8000/api';
const double defualtPadding = 8.0;
var token;
const double defualtFontSize = 18;
const double defualtCircular = 15;
late final StoryController _controller;

var emailController = TextEditingController();
var passwordController = TextEditingController();
var registerNameController = TextEditingController();
var registerPhoneController = TextEditingController();
var registerAddressController = TextEditingController();

void navigateTo(context, widget) =>
    Navigator.push(context, MaterialPageRoute(builder: (context) => widget));

final formKey = GlobalKey<FormState>();
final vendor_name_controller = TextEditingController();
final phone_controller = TextEditingController();
final address_controller = TextEditingController();
final info_controller = TextEditingController();
final vendor_email_controller = TextEditingController();

final int userId = CacheHelper.getIntData(key: 'userId');
