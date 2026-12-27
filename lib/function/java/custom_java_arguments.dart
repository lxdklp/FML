String customJavaArgumentsText(List<String> config) =>
    config.length > 5 ? config[5] : '';

List<String> parseCustomJavaArguments(String input) {
  if (input.contains('\n') || input.contains('\r')) {
    throw const FormatException('自定义 Java 参数必须填在同一行，请用空格分隔');
  }
  final arguments = <String>[];
  final value = StringBuffer();
  String? quote;
  var hasArgument = false;

  for (var index = 0; index < input.length; index++) {
    final character = input[index];
    if (quote != null) {
      if (character == quote) {
        quote = null;
      } else {
        value.write(character);
      }
    } else if (character == '"' || character == "'") {
      quote = character;
      hasArgument = true;
    } else if (character == ' ') {
      if (hasArgument) {
        arguments.add(value.toString());
        value.clear();
        hasArgument = false;
      }
    } else {
      value.write(character);
      hasArgument = true;
    }
  }
  if (quote != null) throw const FormatException('自定义 Java 参数有未闭合的引号');
  if (hasArgument) arguments.add(value.toString());
  return arguments;
}
