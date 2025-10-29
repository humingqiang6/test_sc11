class puppet {
  # Network configuration parameters
  $network_config = {
    'eth0' => {
      'ip' => '192.168.1.10',
      'netmask' => '255.255.255.0',
      'gateway' => '192.168.1.1',
      'dns' => ['8.8.8.8', '8.8.4.4']
    }
  }

  # Apply network configuration
  define network_interface(
    String $ip,
    String $netmask,
    Optional[String] $gateway = undef,
    Optional[Array[String]] $dns = []
  ) {
    # Configure the network interface
    file { "/etc/network/interfaces.d/${name}":
      ensure  => file,
      content => template('puppet/network_interface.erb'),
      owner   => 'root',
      group   => 'root',
      mode    => '0644',
    }
  }

  # Create network interfaces based on configuration
  create_resources(network_interface, $network_config)

  # Configure DNS settings
  file { '/etc/resolv.conf':
    ensure  => file,
    content => epp('puppet/resolv_conf.epp', { 'dns_servers' => $network_config['eth0']['dns'] }),
    owner   => 'root',
    group   => 'root',
    mode    => '0644',
  }

  # Ensure networking service is running
  service { 'networking':
    ensure  => running,
    enable  => true,
    require => [File['/etc/network/interfaces.d/eth0'], File['/etc/resolv.conf']],
  }
}