function fn() {
  function randomEmail(prefix) {
    var p = prefix || 'user';
    var rnd = Math.floor(Math.random() * 1000000);
    return p + rnd + '@example.com';
  }
  function novoUsuario(nomePrefix) {
    var nome = (nomePrefix || 'QA Tester') + ' ' + Math.floor(Math.random() * 9999);
    return {
      nome: nome,
      email: randomEmail('encora.'),
      password: 'teste123',
      administrador: 'true'
    };
  }
  function novoUsuarioSemEmail(nomePrefix) {
    var nome = (nomePrefix || 'QA Tester') + ' ' + Math.floor(Math.random() * 9999);
    return {
      nome: nome,
      email: "",
      password: 'teste123',
      administrador: 'true'
    };
  }
  var data = {
    getUsuario: function(prefix) { return novoUsuario(prefix); },
    getUsuarioSemEmail: function(prefix) { return novoUsuarioSemEmail(prefix); }
  };
  return data;
}
