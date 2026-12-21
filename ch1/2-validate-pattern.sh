#! /usr/bin/env bash
# validPattern -- Ensures that input consists solely of that handled by a regex pattern 
# Return 0 if it does, 1 if the pattern is not valid and 2 if it doesn't

# $1 - A regular expression pattern.
# --- RETURNS ---
# 0 if pattern is a valid regex string as understood by bash, 1 otherwise
isValidRegex() {
    local pattern=$1

    echo $pattern
    
    [[ "_" =~ $pattern ]]
    case $? in
        2 ) exit 1;;
    esac

    return 0
}


# $1 - A regular expression pattern
# $2 - Any string
# --- RETURNS ---
# 0 if string conforms to pattern, 1 otherwise
validPattern() {
    # Remove all unacceptable characters
    local pattern=$1
    local string=$2
    local sedstring="s/$pattern//g"
    local validchars="$(echo $string | sed -e $sedstring)"

    echo $string $validchars
    if [ "$validchars" = "$string" ]; then
        return 0
    else
        return 1
    fi
}


if [ "$BASH_SOURCE" = "$0" ] ; then

    if [ $# -ne 2 ]; then
        echo "Usage: $0 pattern string" >&2
        exit 1
    fi

    if  ! isValidRegex "$1"; then
        echo "Invalid regular expression" >&2
        exit 2 
    fi

    if validPattern "$1" "$2"; then
        echo "Valid";
        exit 0
    else 
        echo "Invalid";
        exit 3
    fi

fi
