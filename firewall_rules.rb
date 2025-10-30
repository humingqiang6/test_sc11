# Recipe to configure firewall rules using Chef

# Configure iptables firewall rules
firewall 'default' do
  action :install
end

# Allow SSH connections
firewall_rule 'ssh' do
  port     22
  protocol :tcp
  direction :in
  action    :allow
end

# Allow HTTP connections
firewall_rule 'http' do
  port     80
  protocol :tcp
  direction :in
  action    :allow
end

# Allow HTTPS connections
firewall_rule 'https' do
  port     443
  protocol :tcp
  direction :in
  action    :allow
end

# Allow loopback connections
firewall_rule 'loopback' do
  interface 'lo'
  action    :allow
end

# Deny all other incoming connections by default
firewall_rule 'deny_incoming' do
  direction :in
  action    :deny
  position  100
end