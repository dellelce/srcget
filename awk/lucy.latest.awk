#
# lucy.latest.awk
#
# created: 2039 290314
#

### FUNCTIONS ###

### MAIN RULE ###

BEGIN {
        vers = ""
      }

# custom rules

/[0-9]+.[0-9]+.[0-9]+/ && /[lL]ucy/ && /[rR]elease/ && vers == "" \
{
  gsub(/[<>]/," ");
  array_n = split($0, array);

  for (item = 1; item <= array_n; item++)
  {
    if (array[item] ~ /[0-9]+.[0-9]+.[0-9]+/)
    {
      vers = array[item]
    }
  }
}

   

### END RULE ###

END   {
	 print vers
      }
