# flutter under the hood

This repository contains practical examples of using different techniques in Flutter.

---

### Contents
- [CustomPainter](lib/custom_painter_usage/)
    - [SmileyFace](lib/custom_painter_usage/smiley_face.dart)
        - Draws a simple smiley face using `CustomPainter`
        - Demonstrates basic shapes like circles, arcs, and positioning

    - [SmileyFaceWithText](lib/custom_painter_usage/smiley_face_with_text.dart)
        - A variant of `SmileyFace` that draws some text in the middle of the smiley face

    - [BoundedProgressPainter](lib/custom_painter_usage/bounded_progress_painter.dart)
        - A custom animated progress indicator
        - Shows how `shouldRepaint` can return `true` or `false` depending on animation state
        - Useful for understanding performance optimization in custom painting

    - [RepeatingProgressPainter](lib/custom_painter_usage/repeating_progress_indicator.dart)
        - A custom animated progress indicator
        - Shows how to use repeat so the animation repeats indefinitely

- [RenderObject](lib/render_objects/)
    - [BoundedProgressPainter](lib/render_objects/reusable_render_object.dart)
    - A custom `LeafRenderObjectWidget` which uses a custom `RenderBox` (a class that extends `RenderObject`) implementation

- [SimpleExamples](lib/simple_examples/)
    - [HttpUsage](lib/simple_examples/http_usage.dart)

- [NullableListenableBuilder](lib/nullable_listenable_builder/)
    - A variant of [ListenableBuilder] that allows the builder to return null.
      it uses a custom RenderObject instead of injecting a placeholder [SizedBox].
      
- [AnimatedNullableListenableBuilder](lib/animated_nullable_listenable_builder/)
    - A variant of [NullableListenableBuilder] that animates the switching.
    
- [widgets](lib/widgets)
    - [IndexedStack](lib/widgets/indexed_stack.dart)
    - [InheritedWidget](lib/widgets/inherited_widget.dart)

- [ChatAppConversationViewApp](lib/chat_app_conversation_view_app/)
    - A full-screen widget which vaguely resembles a chat app's conversation view.
      The main purpose of the [ChatAppConversationView] class is to feed the value
      from a [TextEditingController] into a [TimestampedChatMessage] widget. The
      [TimestampedChatMessage] is the real star of the show.
      This widget was demonstrated in https://www.youtube.com/watch?v=cq34RWXegM8
      as an example of how to build a custom render object.
    - Original code can be found here
      https://gist.github.com/craiglabenz/c6fc52e3e61f66c51f7a858115bfce51

- [ValueNotifierAnimatedBuilderExample](lib/animated_nullable_listenable_builder/animated_nullable_listenable_builder.dart)
    - A simple example of mutating state without using `setState`, this example uses
     `ValueNotifier` with `AnimatedBuilder` to mutate teh state based on the value
      of the `animation` (which is the `ValueNotifier` in this case).

- [fuse_welcome_screen](lib/fuse_welcome_screen/)
    - [fuse_welcome_screen](https://github.com/ksokolovskyi/fuse_welcome_screen) original author @ksokolovskyi.
    - An animated login screen that shows how to use a combination of [MultiChildLayoutDelegate], [CustomPainter], [CustomMultiChildLayout] to create custom animations.

    
### Tests

- To update golden images, run:
```bash
  flutter test --update-goldens
```

### Additional ressources
- [Trig Coordinates Guide](trig-coordinates-guide.md)
  - A simple math guide explaining how `sin` and `cos` work in drawing
  - Covers how to position points on a circle using angles
  - Helps bridge math concepts with Flutter rendering

- [Flutter Three Trees](flutter-three-trees.md)
  - Explains the Widget, Element, and RenderObject trees in Flutter
  - Shows how Flutter separates configuration, identity, and rendering
  - Helps understand performance and why RenderObjects are reused

- [RenderObjectWidget Hierarchy](renderobjectwidget-hierarchy.md)
  - Explains Leaf, SingleChild, and MultiChild RenderObjectWidgets
  - Shows how Flutter connects Widgets to RenderObjects via create/update logic
  - Covers markNeedsLayout, markNeedsPaint, and rendering lifecycle basics

- [Ephemeral state and App State](ephemeral-vs-app.md)
  - Explains Ephemeral state, App State and the difference between them
  - Covers when to use Ephemeral state or App state



The goal is better understanding of how flutter frameworks works and reference for my work.