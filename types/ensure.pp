# @summary defines a valid value for the vector systemd service 'ensure' parameter
type Vector::Ensure  = Optional[Variant[Enum['running','stopped'],Boolean]]
