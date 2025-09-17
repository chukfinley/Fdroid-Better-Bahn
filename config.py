# Customization options for your F-Droid repository

# Basic information
repo_name = "Better Bahn F-Droid Repo"
repo_description = "Better Bahn."
repo_icon = "icon.png" # If you have a custom icon (place it next to config.py)

# Repository URL (where it will be served)
repo_url = "https://fdroid.chuk.dev" # IMPORTANT: Adjust this!

# Key store information (if signing)
# keystore = "/tmp/my.keystore"
# keystorepass = "your_keystore_password"
# keypass = "your_key_password"
# repo_keyalias = "repokey"

# The path where APKs are located within the container
# For the gotsunami/fdroid image, if we put APKs directly in its WORKDIR
# and don't specify a path to 'fdroid update', it processes them from there.
# If you need to specify, you'd adjust how fdroid update is run in the Dockerfile.
# For our Dockerfile setup, the APKs are copied directly into /fdroid-data,
# which is the WORKDIR for the fdroid-builder stage, so the default behavior
# of 'fdroid update' (processing current directory) is sufficient.