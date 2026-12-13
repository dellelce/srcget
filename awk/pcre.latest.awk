#
# pcre.latest.awk
#
# created: 0133 301213
#

### FUNCTIONS ###

### MAIN RULE ###

BEGIN {
        vers = ""
      }

# custom rules

$2 ~ ext && $2 !~ /\.sig$/ && !/pcre2/ \
{
  line = $2

  vers_cnt = vers_a_n = split(line, vers_a, "/");

  for (idx = 1; idx <= vers_a_n; idx++)
  {
   vers_i = vers_a[idx]

   if (vers_i ~ ext)
   {
    vers = vers_i
   }
  } 
}

### END RULE ###

END   {
	print vers
      }

### EOF ###
