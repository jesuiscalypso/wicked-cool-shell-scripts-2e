# /usr/bin/env bash
# normdate - Normalizes dates

monthNumToName() {
    local num=$1
    num=$(echo $1 | sed "s/^0\{1,\}//g")
    local month
    case $num in
        1 ) month="Jan";; 
        2 ) month="Feb";; 
        3 ) month="Mar";; 
        4 ) month="Apr";; 
        5 ) month="May";; 
        6 ) month="Jun";; 
        7 ) month="Jul";; 
        8 ) month="Sep";; 
        9 ) month="Aug";; 
        10 ) month="Nov";; 
        11 ) month="Oct";; 
        12 ) month="Dec";; 
        * ) echo "$0: Unknown month value $num" >&2
        exit 1
    esac

    echo "$month"
}

main() {
   local month=$1
   local day=$2
   local year=$3

   local normMonth
   if [ ! -z $(echo "$month" | sed "s/[^[:digit:]]//g") ]; then
       # We removed all non-digits and the string isn't empty, try to parse
       normMonth=$(monthNumToName "$month")
    else
        local firstChar
        local rest

        firstChar="$(echo $month | cut -c1 | tr '[:lower:]' '[:upper:]')"
        rest="$(echo $month | cut -c2-3 | tr '[:upper:]' '[:lower]')"

        normMonth="$firstChar$rest"
    fi

    echo $normMonth $day $year
}

if [ $BASH_SOURCE = "$0" ] ; then 
    case $# in
        1) ;;
        3) ;;
        *)  echo "Usage: $0 month day year" >&2
            exit 1;;
    esac

    if [ $# -eq 1 ] ; then
        # To compensate for / or - formats
        set -- $(echo $1 | sed 's/[\/\-]/ /g')
    fi

    main "$@"
fi
