#!/bin/bash
PSQL="psql -U freecodecamp -d number_guess -t --no-align -c"

echo "Enter your username:"
read USERNAME

USER_EXIST=$($PSQL "SELECT user_id FROM users WHERE username='$USERNAME'")

if [[ -z $USER_EXIST ]]; then
  $PSQL "INSERT INTO users(username) VALUES('$USERNAME')"
  USER_ID=$($PSQL "SELECT user_id FROM users WHERE username='$USERNAME'")
  echo "Welcome, $USERNAME! It looks like this is your first time here."
else
  USER_ID=$(echo $USER_EXIST | xargs)

  # Fetch the stored username and trim whitespace
  DB_USERNAME=$($PSQL "SELECT username FROM users WHERE user_id=$USER_ID")
  DB_USERNAME=$(echo $DB_USERNAME | xargs)

  GAMES_PLAYED=$($PSQL "SELECT COUNT(*) FROM games WHERE user_id=$USER_ID")
  GAMES_PLAYED=$(echo $GAMES_PLAYED | xargs)

  BEST_GAME=$($PSQL "SELECT MIN(number_of_guesses) FROM games WHERE user_id=$USER_ID")
  BEST_GAME=$(echo $BEST_GAME | xargs)
  if [[ -z $BEST_GAME ]]; then
    BEST_GAME=0
  fi

  echo "Welcome back, $DB_USERNAME! You have played $GAMES_PLAYED games, and your best game took $BEST_GAME guesses."
fi

SECRET_NUMBER=$(( RANDOM % 1000 + 1 ))
COUNT_GUESSES=0

echo "Guess the secret number between 1 and 1000:"

while true; do
  read -p "Your guess: " USER_GUESS

  if [[ ! "$USER_GUESS" =~ ^[0-9]+$ ]]; then
    echo "That is not an integer, guess again:"
    continue
  fi

  ((COUNT_GUESSES++))

  if [[ $USER_GUESS -eq $SECRET_NUMBER ]]; then
    echo "You guessed it in $COUNT_GUESSES tries. The secret number was $SECRET_NUMBER. Nice job!"
    $PSQL "INSERT INTO games(secret_number, number_of_guesses, user_id) VALUES($SECRET_NUMBER, $COUNT_GUESSES, $USER_ID)"

    break     
  elif [[ $USER_GUESS -lt $SECRET_NUMBER ]]; then
    echo "It's higher than that, guess again:"
  else
    echo "It's lower than that, guess again:"
  fi
done