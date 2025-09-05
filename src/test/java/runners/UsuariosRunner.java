package runners;

import com.intuit.karate.junit5.Karate;

class UsuariosRunner {
    @Karate.Test
    Karate testCrearUsuario() {
        return Karate.run("classpath:features/usuarios-crear.feature");
    }
}
