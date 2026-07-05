#!/bin/bash
is_palindrome() {
    local s=$1
    local rev=$(echo "$s" | rev)
    if [ "$s" = "$rev" ]; then
        echo "$s is a palindrome"
    else
        echo "$s is not a palindrome"
    fi
}
is_palindrome "madam"
