#!/bin/bash

# RUN THIS WITHIN THE LOCAL SITE DIR!!

######################################################
#                    Config                          #
######################################################
remote_ip=137.149.200.10
remote_path="/var/www/html/library/" # add trailing /
local_path="."
drupal_version="drupal10"
webroot="web"
local_sitename="library_local"
db_dump_filename="rob_dbtest.sql"
######################################################

commands=(
          #clone site files from remote to local
          "rsync -avz --progress rdrew@$remote_ip:$remote_path $local_path"
          #prevent original webroot from being overwritten by composer and remove vendor dir
          "mv $webroot ${webroot}_bk && mv vendor vendor_bk" 
          #Lando init and start
          "lando init --recipe $drupal_version --source cwd --name $local_sitename --webroot ./$webroot && lando start"
          #Run Composer and install Drupal
          "lando composer install && lando drush si --db-url=mysql://${drupal_version}:${drupal_version}@database:3306/${drupal_version}" 
          #Replace new modules and themes dir with the remote site clones
          "rm -rf web/modules web/themes && mv web_bk/modules web && mv web_bk/themes web" 
          #replace new site files dir with remote clone
          #
          #remove web/vendor backups
          "rm -rf *_bk"
          #Change format of the db dump so it will import locally (not sure if always required)
          "sed -i '' 's/utf8mb4_0900_ai_ci/utf8mb4_unicode_ci/g' $db_dump_filename"
          #Import DB dump, clear drupal cache & provide site login
          "lando drush sqlc < $db_dump_filename && lando drush cr && lando drush uli")

read -p "Did you backup the remote database, add 'process-timeout':0 to remote composer.json's config and start Docker locally? (y/n)" db_yn

if [ $db_yn = n ]
  then
    echo "Run: 'sudo drush sql-dump --result-file=/var/www/html/libtest/libtest_04_14_2022-17:03.sql' on server"
elif [ $db_yn = y ]
  then
    for command in "${commands[@]}"; do
        read -p "Execute \"$command\"? (yes/no): " answer
        #answer=${answer,,}  # Convert answer to lowercase

        if [[ $answer == "yes" ]]; then
            echo "Executing \"$command\"..."
            eval "$command"
        elif [[ $answer == "no" ]]; then
            echo "Skipping \"$command\"."
            continue
        else
            echo "Invalid response. Skipping \"$command\"."
        fi
    done
fi
