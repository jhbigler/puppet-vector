include vector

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
