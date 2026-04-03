#! /bin/sh

# Check whether all the required arguments are provided to this script
if [ $# -ne 2 ]
then
	echo "Usage: ./writer.sh writefile writestr"
	echo "(1) writefile - Full path to a file"
	echo "(2) writestr - Text string which will be written in the above specified file"

	exit 1
fi

writefile=$1
writestr=$2

# Create the path of the "writefile", if not exists
mkdir -p $(dirname $writefile) && touch $writefile

# Write the given string into the given file
echo $writestr > $writefile 

# Check whether the above command has been completed successfully
if [ $? = 0 ]
then
	echo "Successfully wrote into the file"
	exit 0
fi
