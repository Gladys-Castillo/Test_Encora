function fn() {
  var config = {};
  config.baseUrl = 'https://serverest.dev';
  config.api = config.baseUrl + '/usuarios';

  karate.configure('connectTimeout', 10000);
  karate.configure('readTimeout', 10000);
  return config;
}