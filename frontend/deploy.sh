rm -rf /var/www/advisory-tracker

rm -rf build
npm run build

rm -rf /var/www/advisory-tracker/

cp -r build/ /var/www/advisory-tracker/

systemctl reload nginx

nginx -t
