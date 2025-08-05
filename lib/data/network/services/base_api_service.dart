abstract class BaseApiService {

  Future<dynamic> getResponse(String url, {Map<String, dynamic>? queryString});

  Future<dynamic> sendRequest<T>(String url, T? params);

}