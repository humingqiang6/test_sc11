# Chef recipe to create a user
user 'appuser' do
  comment 'Application User'
  home '/home/appuser'
  shell '/bin/bash'
  action :create
end
