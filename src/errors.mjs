// Errors meant for the user: printed without a stack trace.
export class PressmarkError extends Error {
  constructor(message, hint) {
    super(message);
    this.name = "PressmarkError";
    this.hint = hint;
  }
}
