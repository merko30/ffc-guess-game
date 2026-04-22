#!/bin/bash

PSQL="psql --username=freecodecamp --dbname=postgres -t --no-align -c"

echo -e "\nEnter your username:"

read USERNAME

USER_FROM_DB=$($PSQL "select * from users where username='$USERNAME'")

RANDOM_NUMBER=$((1 + $RANDOM % 1000)) 

SCORE=0
BEST_RESULT=0
GAMES=0

if [[ -z $USER_FROM_DB ]]
then
  INSERT_USER=$($PSQL "insert into users(username) values('$USERNAME')")
  echo "Welcome, $USERNAME! It looks like this is your first time here."
else
  echo $USER_FROM_DB
  IFS="|" read NAME GMS BR  <<< $USER_FROM_DB
  GAMES=$GMS
  echo -e "\nWelcome back, $NAME! You have played $GMS games, and your best game took $BR guesses."
fi


echo "Guess the secret number between 1 and 1000:"
read USERS_GUESS

while [ $RANDOM_NUMBER != $USERS_GUESS ]
do
  if  [[ ! $USERS_GUESS =~ ^[0-9]+$ ]]
  then
    echo "That is not an integer, guess again:"
    read USERS_GUESS
  else

  if [[ $USERS_GUESS < $RANDOM_NUMBER ]]
  then
    echo "It's higher than that, guess again:"
    SCORE=$(($SCORE+1))
  else
    echo "It's lower than that, guess again:"
    SCORE=$(($SCORE+1))
  fi
  read USERS_GUESS
  fi
done

SCORE=$(($SCORE+1))
echo "You guessed it in $SCORE tries. The secret number was $RANDOM_NUMBER. Nice job!"


SAVE_RESULT=$($PSQL "update users set games_played=games_played+1 where username='$USERNAME'");

if [[ $SCORE < $BEST_RESULT || $GAMES == 0 ]]
then
  SAVE_RESULT=$($PSQL "update users set best_result=$SCORE where username='$USERNAME'");
fi
