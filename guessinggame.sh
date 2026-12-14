
count_files() {
  ls -1 | wc -l
}

total=$(count_files)
guess=-1

echo "How many files are in the current directory?"

while [[ $guess -ne $total ]]
do
  read -r -p "Enter your guess: " guess
  if ! [[ "$guess" =~ ^[0-9]+$ ]]
  then
    echo "Please enter a valid non-negative number."
  elif [[ $guess -lt $total ]]
  then
    echo "Your guess is too low. Try again."
  elif [[ $guess -gt $total ]]
  then
    echo "Your guess is too high. Try again."
  fi
done

echo "Congratulations! There are $total files in the current directory."