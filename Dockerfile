# Use a very small Linux base
FROM alpine:latest

# 1. Create the directory where Bahmni expects the config
RUN mkdir -p /etc/bahmni_config

# 2. Copy your local configuration files into that folder
# This includes the changes you made to enable the calendar
COPY . /etc/bahmni_config/

# 3. Set permissions so the system can read the files
RUN chmod -R 755 /etc/bahmni_config

# 4. Tell Docker that this folder is a Volume
VOLUME /etc/bahmni_config

# This container doesn't "do" anything, it just holds files
CMD ["sh"]