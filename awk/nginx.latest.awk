#
# nginx.latest.awk
#
# created: 061013
#

### MAIN RULE ###

BEGIN {
        vers = ""
      }

# custom rules

/[0-9]+\.[0-9]+\.[0-9]/ && /nginx-/ &&  vers == "" \
{
 line = $0
 gsub(/[<>,]/, " ", line);
 cnt = vers_a_n = split(line,vers_a, " ");

 for (idx = 1; idx <= vers_a_n; idx++)
 {
   if (vers_a[idx] ~ /[0-9]+\.[0-9]+\.[0-9]+/)
   {
     vers = vers_a[idx]
   }
 }
 next
}

### end rule ###

END   {
	print vers
      }
