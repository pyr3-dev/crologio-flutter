import '../../app_core_utils.dart';


typedef CommandAction0<T> = Future<Result<T>> Function();
typedef CommandAction1<T, A> = Future<Result<T>> Function(A);

/// Facilitates interaction with a ViewModel.
///
/// Encapsulates an action,
/// exposes its running and error states,
/// and ensures that it can't be launched again until it finishes.
///
/// Use [Command0] for actions without arguments.
/// Use [Command1] for actions with one argument.
///
/// Actions must return a [Result].
///
/// Consume the action result by listening to changes,
/// then call to [clearResult] when the state is consumed.
abstract class Command<T> {
  Command();

  /// True when the action is running.
  final RxBool _running = false.obs;
  bool get running => _running.value;

  final Rxn<Result<T>> _result = Rxn<Result<T>>();

  /// true if action completed with error
  bool get error => _result.value is Error;

  /// true if action completed successfully
  bool get completed => _result.value is Ok;

  /// Get last action result
  Rxn<Result<T>> get commandResult => _result;

  /// Clear last action result
  void clearResult() {
    _result.value = null;
  }

  /// Internal execute implementation
  Future<void> _execute(CommandAction0<T> action) async {
    // Ensure the action can't launch multiple times.
    // e.g. avoid multiple taps on button
    if (_running.value) return;

    // Notify listeners.
    // e.g. button shows loading state
    _running.value = true;
    _result.value = null;

    try {
      _result.value = await action();
    } finally {
      _running.value = false;
    }
  }
}

/// [Command] without arguments.
/// Takes a [CommandAction0] as action.
class Command0<T> extends Command<T> {
  Command0(this._action);

  final CommandAction0<T> _action;

  /// Executes the action.
  Future<void> execute() async {
    await _execute(_action);
  }
}

/// [Command] with one argument.
/// Takes a [CommandAction1] as action.
class Command1<T, A> extends Command<T> {
  Command1(this._action);

  final CommandAction1<T, A> _action;

  /// Executes the action with the argument.
  Future<void> execute(A argument) async {
    await _execute(() => _action(argument));
  }
}
