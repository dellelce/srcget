#
# lzip.latest.awk
#
# created: 020818
#

### MAIN LOOP ###

BEGIN {
        vers=""
        print ""
      }

# custom rules

$0 ~ /[0-9]+\.[0-9]+/ && /lzip-/ && !/-pre/ && !/-rc/ && !/\.sig/ && $0 ~ ext \
{
  line=$0
  gsub(/"/, " ", line);
  gsub(/[<>]/, " ", line);
  line_a_n = split(line, line_a, " ");

  print "#DEBUG: " line

  for (idx = 1; idx <= line_a_n; idx++)
  {
    item=line_a[idx]
    #print "#DEBUG: iterating line: item= "item
    if (item ~ /lzip-/)
    {
      sub("."ext, "", item);
      sub("lzip-", "", item);
      vers = item
      print "#DEBUG: version found: "vers
      next
    }
  }
}

### end loop ###

END \
{
  if (vers != "")
  {
    print "latest="vers
  }
}
