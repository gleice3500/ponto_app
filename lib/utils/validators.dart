bool validarEmail(String email) {
  return RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(email);
}

bool validarNIF(String nif) {
  return RegExp(r'^\d{9}$').hasMatch(nif);
}

bool validarSenha(String senha) {
  return senha.length >= 6;
}
