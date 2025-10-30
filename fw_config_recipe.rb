# Chef recipe for firewall configuration

# Configure the default firewall
firewall 'main' do
  action :create
end

# Allow specific services through firewall
%w[ssh http https].each do |service|
  firewall_rule service do
    case service
    when 'ssh'
      port 22
    when 'http'
      port 80
    when 'https'
      port 443
    end
    protocol :tcp
    direction :incoming
    action :accept
  end
end

# Block all other incoming traffic by default
firewall_rule 'block_incoming' do
  direction :incoming
  action :drop
  position 999
end

# Allow all outgoing traffic
firewall_rule 'allow_outgoing' do
  direction :outgoing
  action :accept
end