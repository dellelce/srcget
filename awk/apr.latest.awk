#
# apr.latest.awk
#
# created: 020614
#

### FUNCTIONS ###

### MAIN RULE ###

BEGIN {
        vers = ""
      }

# custom rules

$0 ~ ext && !/_mod/ && vers == "" \
{
  line = $0
  gsub(/["<>]/, " ", line);
  line_a_n = split(line, line_a, " ");

  for (idx = 1; idx <= line_a_n; idx++)
  {
    item = line_a[idx]

    if (item ~ ext && item ~ /http/ && vers == "")
    {
      vers = item
    }
  }
}

### END RULE ###

END   {
	if (vers != "") { print vers; } 
      }
