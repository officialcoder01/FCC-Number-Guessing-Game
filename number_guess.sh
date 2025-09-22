#!/bin/bash
PSQL="psql -U freecodecamp -d games -t --no-align -c"

echo "Enter your username:"
read USERNAME

USER_EXIST=$($PSQL "SELECT user_name FROM games WHERE user_name = '$USERNAME'")
if [[ -z $USER_EXIST ]]; then
  INSERT=$($PSQL "INSERT INTO games(user_name) VALUES('$USERNAME')")
  echo "Welcome, $USERNAME! It looks like this is your first time here."
fi