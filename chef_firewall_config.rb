# Chef recipe to configure firewall rules
# This is a sample configuration for setting up basic firewall rules

# Install and enable the firewall
firewall 'ufw' do
  action [:install, :enable]
end

# Open essential ports
firewall_rule 'allow_ssh' do
  port 22
  protocol 'tcp'
  direction 'in'
  source '0.0.0.0/0'  # In production, restrict this to specific IPs
  action 'allow'
  notifies :reload, 'firewall[ufw]'
end

firewall_rule 'allow_http' do
  port 80
  protocol 'tcp'
  direction 'in'
  action 'allow'
  notifies :reload, 'firewall[ufw]'
end

firewall_rule 'allow_https' do
  port 443
  protocol 'tcp'
  direction 'in'
  action 'allow'
  notifies :reload, 'firewall[ufw]'
end

# Allow all outgoing connections
firewall_rule 'allow_outgoing' do
  direction 'out'
  action 'allow'
end

# Allow connections from localhost
firewall_rule 'allow_localhost' do
  interface 'lo'
  action 'allow'
end