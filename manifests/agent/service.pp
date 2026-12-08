class check_mk::agent::service {

  # Solo cuando cambia la config del agente (la clase se suscribe a
  # check_mk::agent::config) o se instala el paquete. Sin refreshonly
  # reiniciaba xinetd en cada pasada.
  exec{ 'check_mk_service':
    command     => '/etc/init.d/xinetd restart',
    refreshonly => true,
  }
}
