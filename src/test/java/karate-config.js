function fn() {
    var env = karate.env;
    karate.log('karate.env system property was:', env);

    if (!env) {
        env = 'dev';
    }

    var baseUrl = 'https://petstore.swagger.io/v2';

    var config = {
        env: env,
        baseUrl: baseUrl
    };

    if (env == 'dev') {
        // configuración para ambiente dev
    } else if (env == 'qa') {
        // configuración para ambiente qa
    }

    return config;
}