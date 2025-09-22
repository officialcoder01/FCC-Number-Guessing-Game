#!/bin/bash
PSQL="psql -U freecodecamp -d number_guess -t --no-align -c"

echo -e "\nEnter your username:"
read USERNAME

USER_EXIST=$($PSQL "SELECT user_id FROM users WHERE username='$USERNAME'")

if [[ -z $USER_EXIST ]]; then
  INSERT=$($PSQL "INSERT INTO users(username) VALUES('$USERNAME')")
  if [[ $INSERT == "INSERT 0 1" ]]; then
    USER_ID=$($PSQL "SELECT user_id FROM users WHERE username='$USERNAME'")
    echo -e "\nWelcome, $USERNAME! It looks like this is your first time here."
  fi
else
  USER_ID=$USER_EXIST
  GAMES_PLAYED=$($PSQL "SELECT COUNT(*) FROM games WHERE user_id=$USER_ID")
  BEST_GAME=$($PSQL "SELECT MIN(number_of_guesses) FROM games WHERE user_id=$USER_ID")
  echo -e "\nWelcome back, $USERNAME! You have played $GAMES_PLAYED games, and your best game took $BEST_GAME guesses."
fi

SECRET_NUMBER=$(( RANDOM % 1000 + 1 ))
COUNT_GUESSES=0

echo -e "\nGuess the secret number between 1 and 1000:\n"

while true; do
  read -p "Your guess: " USER_GUESS

  if [[ ! "$USER_GUESS" =~ ^[0-9]+$ ]]; then
    echo -e "\nThat is not an integer, guess again:"
    continue
  fi

  ((COUNT_GUESSES++))

  if [[ $USER_GUESS -eq $SECRET_NUMBER ]]; then
    echo -e "\nYou guessed it in $COUNT_GUESSES tries. The secret number was $SECRET_NUMBER. Nice job!"
    INSERT=($PSQL "INSERT INTO games(secret_number, number_of_guesses, user_id) VALUES($SECRET_NUMBER, $COUNT_GUESSES, $USER_ID)")

    if [[ $INSERT == "INSERT 0 1" ]]; then
      return ""
    fi

    break     
  elif [[ $USER_GUESS -lt $SECRET_NUMBER ]]; then
    echo -e "\nIt's higher than that, guess again:"
  else
    echo -e "\nIt's lower than that, guess again:"
  fi
done