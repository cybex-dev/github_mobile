class GHResponse<T> {
  final T? body;
  final bool success;
  final String? errMessage;

  const GHResponse({required this.success, this.body, this.errMessage});

  const GHResponse.withBody(this.body) : success = true, errMessage = null;

  const GHResponse.withError({this.errMessage}) : success = false, body = null;
}
