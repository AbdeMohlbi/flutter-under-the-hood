import 'package:flutter/widgets.dart';

import 'fuse_welcome_screen/fuse_welcome_screen.dart';
import 'animated_nullable_listenable_builder/animated_nullable_listenable_builder.dart';
import 'chat_app_conversation_view_app/chat_app_conversation_view_app.dart';
import 'custom_painter_usage/bounded_progress_painter.dart';
import 'custom_painter_usage/repeating_progress_indicator.dart';
import 'custom_painter_usage/smiley_face.dart';
import 'custom_painter_usage/smiley_face_with_text.dart';
import 'custom_painter_usage/star_painter.dart';
import 'nullable_listenable_builder/nullable_listenable_builder.dart';
import 'render_objects/reusable_render_object.dart';
import 'simple_examples/http_usage.dart';
import 'value_notifier_animated_builder_example/value_notifier_animated_builder_example.dart';

const widgets = [
  SmileyFaceApp(),
  RepeatingProgressIndicatorApp(),
  BoundedProgressPainterApp(),
  ReusableRenderObjectApp(),
  NullableListenableBuilderApp(),
  AnimatedNullableListenableBuilderApp(),
  ChatAppConversationViewApp(),
  SmileyFaceWithTextApp(),
  StarPainterApp(),
  ValueNotifierAnimatedBuilderExample(),
  FuseWelcomeScreen(),
];

final nonConstWidgets = [HttpUsage(repository: UserRepositoryImpl())];
void main() {
  runApp(widgets.last);
}
