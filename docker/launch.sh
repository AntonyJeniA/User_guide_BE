#!/bin/sh

SOURCE_DIR="/tmp_html"
APP_FOLDER="/var/www/html"

echo "[ 💡 ] Checking the Existing Project"
if [ -d "$SOURCE_DIR" ] && [ "$(ls -A $SOURCE_DIR)" ]; then
    echo "[ 💡 ] Files found in SOURCE_DIR:"
    ls -l "$SOURCE_DIR"
    echo "[ ⏳ ] Syncing the files to ${APP_FOLDER}...."
    rsync -avh "$SOURCE_DIR/." "$APP_FOLDER"
fi

# Load environment variables from .env if present
if [ -f "${APP_FOLDER}/.env" ]; then
    echo "[ 💡 ] Loading environment variables from .env"
    while IFS= read -r line || [ -n "$line" ]; do
        # Ignore comments and empty lines
        case "$line" in
            \#*|'') continue ;;
        esac
        
        # Clean line from carriage returns
        line=$(echo "$line" | sed 's/\r$//')
        
        # Split key and value
        key="${line%%=*}"
        value="${line#*=}"
        
        # Append to apache envvars and export (safely)
        echo "export $key='$value'" >> /etc/apache2/envvars
        export "$key=$value"
    done < "${APP_FOLDER}/.env"
fi

# Check and copy VSFTPD Configuration file if not already present
if [ -f "/vsftpd.conf" ]; then
    echo "[ ⏳ ] Copying VSFTPD Configuration file..."
    cp /vsftpd.conf /etc/vsftpd.conf
    echo "[ ✅ ] VSFTPD Configuration file copied successfully!"
fi

# Ensure SSH directory exists and start service
mkdir -p /var/run/sshd
echo "[ ⏳ ] Starting SSH service..."
/usr/sbin/sshd || {
    echo "++ Starting sshd service failed..."
}

# Start FTP service
echo "[ ⏳ ] Starting FTP service..."
/usr/sbin/vsftpd /etc/vsftpd.conf &

# Start Apache server in foreground
echo "[ ⏳ ] Starting Apache server..."
exec apache2-foreground

# The following line will NOT be reached because 'exec' replaces the process
# echo "[ ✅ ] Server is Running on 41414"