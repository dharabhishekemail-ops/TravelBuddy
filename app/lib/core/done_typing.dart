import 'package:flutter/widgets.dart';

/// Lets go of the text field being typed in, before a date or time picker
/// opens.  Otherwise closing the picker gives the field its focus back, and
/// the keyboard comes up again over what was just chosen.
void doneTyping() => FocusManager.instance.primaryFocus?.unfocus();
