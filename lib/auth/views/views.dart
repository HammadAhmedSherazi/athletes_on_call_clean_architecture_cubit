import 'dart:io';
import 'dart:ui';

import 'package:athletes_on_call/auth/auth.dart';
import 'package:athletes_on_call/auth/repo/repo.dart';
import 'package:athletes_on_call/coach/coach_root/views/views.dart';
import 'package:athletes_on_call/custom_widgets/form_widgets/form_widgets.dart';
import 'package:athletes_on_call/player/player.dart';
import 'package:athletes_on_call/team_manager/team_manager.dart';
import 'package:athletes_on_call/umpire/umpire_root/views/views.dart';

import 'package:athletes_on_call/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:general_repository/general_repository.dart';
import 'package:image_picker/image_picker.dart';

import '../../custom_widgets/generic_widgets/generic_widgets.dart';

part 'login_page.dart';
part 'select_role_view.dart';
part 'create_account_view.dart';
part 'create_player_profile_view.dart';
part 'notification_view.dart';
part 'create_parent_profile_view.dart';
part 'create_team_manager_profile_view.dart';
part 'create_coach_profile_view.dart';