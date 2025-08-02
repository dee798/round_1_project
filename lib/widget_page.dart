import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

Widget text(String text, [double ? size, Color ? color] ) {
  return Text(
    text,
    style: GoogleFonts.ubuntu(
      fontSize: size ?? 12,
       color: color ?? Colors.black,
      fontWeight: FontWeight.w500,
    ),
  );
}

Widget button (VoidCallback onTap, Widget child){
  return Expanded(
    child: ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: Color(0xFF325AFB),
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10)
        ),
      ),
      onPressed: onTap,
        child: child ,
    ),
  );
}

Widget textFormField (String textType) {
  return TextFormField(
    cursorColor: Colors.black,
    cursorWidth: 1.5,
    decoration: InputDecoration(
      hintText: textType,
      filled: true,
      fillColor: Colors.grey.shade200,
      contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: BorderSide.none,
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: BorderSide.none,
      ),
    ),
  );
}