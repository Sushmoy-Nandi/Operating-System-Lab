#!/bin/bash
users_count=$(who | wc -l)
echo "Number of users currently logged in: $users_count"
