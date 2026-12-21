#! /usr/bin/env bash
# validAlphaNum -- Ensures that input consists solely of alphanumeric characters

validAlphaNum() {
    # Remove all unacceptable characters
    # Alnum is apparently the POSIX set for all alphanumeric characters?
    local validchars="$(echo $1 | sed -e 's/[^[:alnum:]]//g')"
    if [ "$validchars" = "$1" ]; then
        return 0
    else
        return 1
    fi
}


if [ "$BASH_SOURCE" = "$0" ] ; then
    echo -n "Enter input: "
    read input

    if validAlphaNum "$input"; then
        echo "Valid";
        exit 0
    else 
        echo "Invalid";
        exit 1
    fi
fi
