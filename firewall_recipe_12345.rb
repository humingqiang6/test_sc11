#
# Cookbook:: firewall
# Recipe:: default
#
# Copyright:: 2025, Your Name
#

# Configure firewall rules using Chef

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

# Allow specific application port
firewall_rule 'app_port' do
  port     3000
  protocol :tcp
  direction :in
  action    :allow
end

# Optionally block all other incoming connections (uncomment to enable)
# firewall_rule 'block_all_incoming' do
#   port     0
#   protocol :tcp
#   direction :in
#   action    :block
# end

# Allow all outgoing connections
firewall_rule 'allow_all_outgoing' do
  protocol :tcp
  direction :out
  action    :allow
end

# Allow loopback interface
firewall_rule 'allow_loopback' do
  interface 'lo'
  action    :allow
end