class { 'vector':
  #manage_systemd => false,
}

$dropin = @(EOT)
  [Service]
  LimitNOFILE=65536
  LimitNPROC=4096
  | EOT
vector::systemd_dropin { '00-resource-limits':
  content => $dropin,
}

vector::source { 'file':
  type       => 'file',
  parameters => {
    include => ['/var/log/**/*.log'],
  },
}

vector::sink { 'null':
  type       => 'blackhole',
  inputs     => ['file'],
  parameters => {},
}
