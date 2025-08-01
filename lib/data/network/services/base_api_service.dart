abstract class BaseApiService {




  Future<dynamic> getResponse(String url, {Map<String, String>? queryString});

  Future<dynamic> sendRequest<T>(String url, T? params);

}