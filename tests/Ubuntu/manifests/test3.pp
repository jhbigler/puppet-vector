class { 'vector':
  manage_user => true,
  version     => '0.30.0',
}

vector::configfile { 'config':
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
