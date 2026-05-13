abstract class ValidationException implements Exception {
  const ValidationException();
}

/* ───────────── NAME ───────────── */

class InvalidNameException extends ValidationException {
  const InvalidNameException();
}

/* ───────────── PHONE ───────────── */

class InvalidPhoneException extends ValidationException {
  const InvalidPhoneException();
}

/* ───────────── PASSWORD ───────────── */

class WeakPasswordException extends ValidationException {
  const WeakPasswordException();
}

class PasswordMismatchException extends ValidationException {
  const PasswordMismatchException();
}
