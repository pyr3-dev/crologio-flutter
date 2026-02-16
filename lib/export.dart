export 'dart:async';
export 'package:flutter/material.dart';
export 'package:flutter/foundation.dart';
export 'package:flutter/services.dart';

// Routing
export 'package:flutter_web_plugins/url_strategy.dart';
export 'package:crologio/routing/app_routes.dart';
export 'package:crologio/routing/app_pages.dart';

export 'app_initializer.dart';

// Utils
export 'package:crologio/utils/result.dart';
export 'package:crologio/utils/command.dart';
export 'package:crologio/services/get_storage_service.dart';
export 'package:crologio/apis/dio_base_client.dart';
export 'package:crologio/utils/di/di_app_core_utils.dart';
export 'package:crologio/utils/constants/app_constants.dart';
export 'package:crologio/utils/constants/assets_constants.dart';
export 'package:crologio/utils/constants/api_constants.dart';
export 'package:crologio/utils/extensions/build_context_extensions.dart';
export 'package:crologio/utils/form_validation.dart';
export 'package:crologio/utils/enums/user_role.dart';
export 'package:crologio/apis/errors/api_exceptions.dart';
export 'package:crologio/apis/errors/dio_error_handler.dart';

// Packages
export 'package:calendar_view/calendar_view.dart';
export 'package:dio/dio.dart';
export 'package:get/get.dart'
    hide IntExtension, ambiguate, FormData, MultipartFile, Response;
export 'package:get_storage_wasm/get_storage_wasm.dart';
export 'package:form_field_validator/form_field_validator.dart'
    hide FormFieldValidator;
export 'package:logging/logging.dart';
export 'package:freezed_annotation/freezed_annotation.dart';
export 'package:flutter_svg/svg.dart';
export 'package:get_it/get_it.dart';
export 'package:google_fonts/google_fonts.dart';
export 'package:loading_animation_widget/loading_animation_widget.dart';

// Theme
export 'package:crologio/theme/app_theme.dart';
export 'package:crologio/theme/scale.dart';

// Widgets
export 'package:crologio/widgets/spacing_widget.dart';
export 'package:crologio/widgets/primary_button.dart';
export 'package:crologio/widgets/secondary_button.dart';
export 'package:crologio/widgets/custom_app_bar.dart';
export 'package:crologio/widgets/global_appbar.dart';
export 'package:crologio/widgets/custom_app_logo.dart';
export 'package:crologio/widgets/app_base_screen.dart';
export 'package:crologio/widgets/circular_animation_indicator.dart';
export 'package:crologio/widgets/responsive_popup.dart';
export 'package:crologio/widgets/error_state_widget.dart';
export 'package:crologio/widgets/responsive.dart';
export 'package:crologio/widgets/custom_toast.dart';
export 'package:crologio/widgets/main_app_error_widget.dart';
export 'package:crologio/widgets/custom_text_form_field.dart';
export 'package:crologio/widgets/calendar_widgets/calendar_header.dart';

// Models
export 'package:crologio/models/login_response.dart';
export 'package:crologio/models/dashboard/schedule_response.dart';
export 'package:crologio/models/club_response.dart';
export 'package:crologio/models/invoice_response.dart';
export 'package:crologio/models/notification_response.dart';
export 'package:crologio/models/conversation_response.dart';
export 'package:crologio/models/message_response.dart';
export 'package:crologio/models/user_response.dart'
    hide ClubAssignment, Club, $ClubAssignmentCopyWith, $ClubCopyWith;
export 'package:crologio/models/coach/coach_student_response.dart';
export 'package:crologio/presentation/coach/dashboard/widget/add_schedule_dialog.dart';
// APIs
export 'package:crologio/apis/auth_api_client.dart';
export 'package:crologio/apis/coach_dashboard_api_client.dart';
export 'package:crologio/apis/club_api_client.dart';
export 'package:crologio/apis/invoice_api_client.dart';
export 'package:crologio/apis/notification_api_client.dart';
export 'package:crologio/apis/message_api_client.dart';
export 'package:crologio/services/socket_service.dart';

// Auth screens
export 'package:crologio/presentation/auth/splash/splash_binding.dart';
export 'package:crologio/presentation/auth/splash/splash_screen.dart';
export 'package:crologio/presentation/auth/login/login_binding.dart';
export 'package:crologio/presentation/auth/login/login_screen.dart';
export 'package:crologio/presentation/auth/login/login_controller.dart';
export 'package:crologio/presentation/auth/register/register_binding.dart';
export 'package:crologio/presentation/auth/register/register_screen.dart';
export 'package:crologio/presentation/auth/register/register_controller.dart';

// Coach screens
export 'package:crologio/presentation/coach/dashboard/coach_dashboard_binding.dart';
export 'package:crologio/presentation/coach/dashboard/coach_dashboard_controller.dart';
export 'package:crologio/presentation/coach/dashboard/coach_dashboard_screen.dart';
export 'package:crologio/presentation/coach/calendar/coach_calendar_controller.dart';
export 'package:crologio/presentation/coach/calendar/coach_calendar_screen.dart';
export 'package:crologio/presentation/coach/drawer/coach_drawer.dart';

// Shared screens
export 'package:crologio/presentation/student/dashboard/student_dashboard_binding.dart';
export 'package:crologio/presentation/student/dashboard/student_dashboard_controller.dart';
export 'package:crologio/presentation/student/dashboard/student_dashboard_screen.dart';
export 'package:crologio/presentation/coach/dashboard/widget/schedule_card.dart';
