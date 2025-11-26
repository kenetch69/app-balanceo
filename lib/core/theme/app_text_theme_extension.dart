import 'package:flutter/material.dart';

class SimpleAppTextThemeExtension extends ThemeExtension<SimpleAppTextThemeExtension> {
  const SimpleAppTextThemeExtension({
    required this.body1,
    required this.h1,
    required this.title,
    required this.title1,
    required this.title2,
    required this.title3,
    required this.title4,
    required this.cardTitle,
    required this.cardSubtitle,
    required this.textFieldInput,
    required this.textFieldDisabledInput,
    required this.linkQuestion,
    required this.pinCodeInput,
    required this.verificationCodeLabel,
    required this.linkTextLabel,
    required this.menuoption,
    required this.appBarTitle,
    required this.appBarSubtitle,
    required this.buttonLabel,
  });

  final TextStyle body1;
  final TextStyle h1;
  final TextStyle title;
  final TextStyle title1;
  final TextStyle title2;
  final TextStyle title3;
  final TextStyle title4;
  final TextStyle cardTitle;
  final TextStyle cardSubtitle;
  final TextStyle textFieldInput;
  final TextStyle textFieldDisabledInput;
  final TextStyle linkQuestion;
  final TextStyle pinCodeInput;
  final TextStyle verificationCodeLabel;
  final TextStyle linkTextLabel;
  final TextStyle menuoption;
  final TextStyle appBarTitle;
  final TextStyle appBarSubtitle;
  final TextStyle buttonLabel;

  @override
  ThemeExtension<SimpleAppTextThemeExtension> copyWith({
    TextStyle? body1,
    TextStyle? h1,
    TextStyle? title,
    TextStyle? title1,
    TextStyle? title2,
    TextStyle? title3,
    TextStyle? title4,
    TextStyle? cardTitle,
    TextStyle? cardSubtitle,
    TextStyle? textFieldInput,
    TextStyle? textFieldDisabledInput,
    TextStyle? linkQuestion,
    TextStyle? pinCodeInput,
    TextStyle? verificationCodeLabel,
    TextStyle? linkTextLabel,
    TextStyle? menuoption,
    TextStyle? appBarTitle,
    TextStyle? appBarSubtitle,
    TextStyle? buttonLabel,
  }) {
    return SimpleAppTextThemeExtension(
      body1: body1 ?? this.body1,
      h1: h1 ?? this.h1,
      title: title ?? this.title,
      title1: title1 ?? this.title1,
      title2: title2 ?? this.title2,
      title3: title3 ?? this.title3,
      title4: title4 ?? this.title4,
      cardTitle: cardTitle ?? this.cardTitle,
      cardSubtitle: cardSubtitle ?? this.cardSubtitle,
      textFieldInput: textFieldInput ?? this.textFieldInput,
      textFieldDisabledInput: textFieldDisabledInput ?? this.textFieldDisabledInput,
      linkQuestion: linkQuestion ?? this.linkQuestion,
      pinCodeInput: pinCodeInput ?? this.pinCodeInput,
      verificationCodeLabel: verificationCodeLabel ?? this.verificationCodeLabel,
      linkTextLabel: linkTextLabel ?? this.linkTextLabel,
      menuoption: menuoption ?? this.menuoption,
      appBarTitle: appBarTitle ?? this.appBarTitle,
      appBarSubtitle: appBarSubtitle ?? this.appBarSubtitle,
      buttonLabel: buttonLabel ?? this.buttonLabel,
    );
  }

  @override
  ThemeExtension<SimpleAppTextThemeExtension> lerp(
    covariant ThemeExtension<SimpleAppTextThemeExtension>? other,
    double t,
  ) {
    if (other is! SimpleAppTextThemeExtension) {
      return this;
    }

    return SimpleAppTextThemeExtension(
      body1: TextStyle.lerp(body1, other.body1, t)!,
      h1: TextStyle.lerp(h1, other.h1, t)!,
      title: TextStyle.lerp(title, other.title, t)!,
      title1: TextStyle.lerp(title1, other.title1, t)!,
      title2: TextStyle.lerp(title2, other.title2, t)!,
      title3: TextStyle.lerp(title3, other.title3, t)!,
      title4: TextStyle.lerp(title4, other.title4, t)!,
      cardTitle: TextStyle.lerp(cardTitle, other.cardTitle, t)!,
      cardSubtitle: TextStyle.lerp(cardSubtitle, other.cardSubtitle, t)!,
      textFieldInput: TextStyle.lerp(textFieldInput, other.textFieldInput, t)!,
      textFieldDisabledInput: TextStyle.lerp(textFieldDisabledInput, other.textFieldDisabledInput, t)!,
      linkQuestion: TextStyle.lerp(linkQuestion, other.linkQuestion, t)!,
      pinCodeInput: TextStyle.lerp(pinCodeInput, other.pinCodeInput, t)!,
      verificationCodeLabel: TextStyle.lerp(verificationCodeLabel, other.verificationCodeLabel, t)!,
      linkTextLabel: TextStyle.lerp(linkTextLabel, other.linkTextLabel, t)!,
      menuoption: TextStyle.lerp(menuoption, other.menuoption, t)!,
      appBarTitle: TextStyle.lerp(appBarTitle, other.appBarTitle, t)!,
      appBarSubtitle: TextStyle.lerp(appBarSubtitle, other.appBarSubtitle, t)!,
      buttonLabel: TextStyle.lerp(buttonLabel, other.buttonLabel, t)!,
    );
  }
}