function fn() {
    var env = karate.env;
    karate.log('karate.env system property was:', env);

    if (!env) {
        env = 'dev';
    }

    var baseUrl = 'https://petstore.swagger.io/v2';
    var reqresUrl = 'https://reqres.in';

    var config = {
        env: env,
        baseUrl: baseUrl,
        reqresUrl: reqresUrl
    };

    // Configuracion por ambiente - se pueden agregar URLs y credenciales especificas
    // Ejemplo: if (env == 'qa') { baseUrl = 'https://qa.petstore.example.com/v2'; }

    return config;
}