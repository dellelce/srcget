#
# dbus.latest.awk
#
# created: 1416 150414
#

### FUNCTIONS ###

### MAIN RULE ###

BEGIN {
        vers=""
      }

# custom rules

$0 ~ ext && !/\.asc/ \
{
  gsub(/[<>]/, "\"");
  vers_a_n = split($0, vers_a);

  for (item = 1; item <= vers_a_n; item++)
  {
    if (vers_a[item] ~ ext)
    {
      vers = vers_a[item]
    }
  }
}


### END RULE ###

END   {
	print vers
      }

## EOF ##
