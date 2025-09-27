import 'package:flutter/material.dart';
import 'package:flutter_application_1/views/screens/welcome.dart';
import 'package:get_storage/get_storage.dart';

void main()async{
  await GetStorage.init();
  runApp(MaterialApp(
  debugShowCheckedModeBanner: false,
    home:
     Welcome(
      
    ),
  ));
}
