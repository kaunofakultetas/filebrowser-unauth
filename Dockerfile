FROM filebrowser/filebrowser:v2.63.23


# STEP 1: User and working directory
# ==================================
USER root
WORKDIR /


# STEP 2: Copy settings and branding files
# ========================================
COPY settings.json /config/settings.json
COPY branding /branding


# STEP 3: Initialize filebrowser and add unprivileged user
# ========================================================
ENV FB_DATABASE=/db/filebrowser.db
RUN filebrowser config init
RUN filebrowser users add student 'dummypassworddummypassword'


# STEP 4: Set configuration and disable authentication
# ====================================================
RUN filebrowser config set --branding.name "Filebrowser" --branding.files "/branding" --branding.disableExternal --branding.theme "dark"
RUN filebrowser config set --auth.method=noauth


# STEP 5: Set permissions to configuration and database files
# ===========================================================
RUN chown -R 1000:1000 /config /db
RUN chmod 777 /db
RUN chmod 666 /db/filebrowser.db


# STEP 6: Switch to unprivileged user for runtime
# ===============================================
USER 1000

