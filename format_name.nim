import std/strutils
import std/random
import std/os

# Function to format a full name
proc formatFullName(firstName, lastName: string): string =
  result = firstName.capitalizeAscii & " " & lastName.capitalizeAscii

# Generate a random filename
proc generateRandomFilename(): string =
  result = "formatted_name_" & rand(1000..9999).intToStr & ".txt"

# Main procedure
proc main() =
  let firstName = "juan"
  let lastName = "perez"
  let formattedName = formatFullName(firstName, lastName)
  let randomFilename = generateRandomFilename()
  
  # Write the formatted name to the random file
  writeFile(randomFilename, formattedName)
  echo "Formatted name '", formattedName, "' written to file: ", randomFilename

main()