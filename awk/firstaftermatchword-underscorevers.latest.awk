#
# firstinmatchword-trim.latest.awk
#
# created: 170619
#
# inkscape

BEGIN {
        vers=""
        print ""
        state=0
        opt_match=ENVIRON["opt_match"]
      }

# custom rules

$0 ~ opt_match { state=1; }

state == 1 && $0 ~ /[0-9]+_[0-9]+/ && vers == "" && $0 !~ /ALPHA/ && $0 !~ /BETA/ \
{
  line=$0
  gsub(/"/, " ", line);
  gsub(/[<>\/]/, " ", line);
  gsub(/&nbsp;/, " ", line);
  line_a_n = split(line, line_a, " ");

  print "#DEBUG: " line

  for (idx = 1; idx <= line_a_n; idx++)
  {
    item = line_a[idx]

    if (item ~ /[0-9]+_[0-9]+/)
    {
      vers = item

      print "#DEBUG: version path found: "vers
      next
    }
  }
}

### end rule ###

END \
{
  print "#DEBUG: END FNR = " FNR
  #extra trim
  sub("."ext,"",vers);
  hyphen_cnt = split(vers,vers_a,"_"); if (hyphen_cnt == 2) vers = vers_a[2];
  sub(/\.$/, "", vers); #trailing dots not part of a version
  sub(/^v/, "", vers); #don't need an initial v
  if (vers != "")
  {
    print "latest="vers
  }
}
