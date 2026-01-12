import '../../crologio_ui_library.dart'; // Ensure this import is correctly set up

/// A reusable base screen widget that wraps child widgets inside a
/// [SafeArea], [Scaffold], and a background [Container] with gradient.
class AppBaseScreen extends StatelessWidget {
  /// The widget that will be displayed inside the base layout.
  final Widget child;
  final PreferredSizeWidget? appBar;

  final Widget? floatingActionButton;
  final Color? scaffoldBackgroundColor;
  final Widget? bottomNavigationBar;
  final Widget? drawer;
  final bool? resizeToAvoidBottomInset;
  final EdgeInsetsGeometry? padding;

  /// Creates a [AppBaseScreen] with the given [child] widget.
  const AppBaseScreen({
    super.key,
    required this.child,
    this.padding,
    this.scaffoldBackgroundColor,
    this.floatingActionButton,
    this.appBar,
    this.bottomNavigationBar,
    this.resizeToAvoidBottomInset = false,
    this.drawer,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      key: key,
      child: Scaffold(
        backgroundColor:
            scaffoldBackgroundColor ??
            context.themeData.scaffoldBackgroundColor,
        drawer: drawer,
        appBar: appBar,
        resizeToAvoidBottomInset: resizeToAvoidBottomInset,
        body: Padding(
          padding: padding ?? EdgeInsets.all(Insets.i16),
          child: child,
        ),
        bottomNavigationBar: bottomNavigationBar,
        floatingActionButton: floatingActionButton,
        floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      ),
    );
  }
}
