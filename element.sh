#!/bin/bash

PSQL="psql --username=freecodecamp --dbname=periodic_table -t --no-align -c"

if [[ -z $1 ]]
then
  echo "Please provide an element as an argument."
else
  RESULT=$($PSQL "
    SELECT
      elements.atomic_number,
      elements.name,
      elements.symbol,
      types.type,
      properties.atomic_mass,
      properties.melting_point_celsius,
      properties.boiling_point_celsius
    FROM elements
    JOIN properties USING(atomic_number)
    JOIN types USING(type_id)
    WHERE
      elements.atomic_number::TEXT = '$1'
      OR elements.symbol = '$1'
      OR elements.name = '$1'
  ")

  if [[ -z $RESULT ]]
  then
    echo "I could not find that element in the database."
  else
    IFS="|" read NUMBER NAME SYMBOL TYPE MASS MELT BOIL <<< "$RESULT"

    echo "The element with atomic number $NUMBER is $NAME ($SYMBOL). It's a $TYPE, with a mass of $MASS amu. $NAME has a melting point of $MELT celsius and a boiling point of $BOIL celsius."
  fi
fi
