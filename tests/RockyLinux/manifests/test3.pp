class { 'vector':
  #manage_systemd => false,
  manage_user    => true,
  user_opts      => {},
  version        => '0.30.0',
}

vector::configfile { 'config':
  format => 'yml',
  data   => {
    sources => {
      'file' => {
        'type'       => 'file',
        'include' => ['/var/log/**/*.log'],
      },
    },
    sinks   => {
      'output_file' => {
        'type'       => 'file',
        'inputs'     => ['*'],
        'path'     => '/tmp/vector-%Y-%m-%d.log',
        'encoding' => {
          'codec' => 'json',
        },
      },
    },
  },
}
