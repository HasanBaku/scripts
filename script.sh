#!/bin/bash

#!/bin/bash

# Function to create a new user
create_user() {
    username=$1
    password=$2

    # Check if the user already exists
    if id "$username" &>/dev/null; then
        echo "User '$username' already exists. Skipping creation."
        return 1
    fi

    # Create the user with a home directory and default shell
    sudo useradd -m -s /bin/bash "$username"

    # Set the user's password
    echo "$username:$password" | sudo chpasswd

    echo "User '$username' has been created with the password '$password'."
}

# Example usage: create two users
create_user "newuser1" "SecurePass123"
