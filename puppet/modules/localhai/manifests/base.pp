class localhai::base {
  package { 'curl':
    ensure => installed,
  }

  file { '/etc/motd':
    ensure  => file,
    content => "Managed by Puppet on ${::hostname}\n",
    mode    => '0644',
  }
}