#
# lastinbody.latest.awk
#
# created: 230918
#

# pattern: last in body

### MAIN LOOP ###

BEGIN {
        vers=""
        print ""
      }

# custom rules

$0 ~ /[0-9]+\.[0-9]+/ && $0 ~ ext && $0 !~ /\.sig/ && $0 !~ /\.asc/ && $0 !~ /-rc/ && $0 !~ /\.sha256/ \
{
  line=$0
  gsub(/"/, " ", line);
  gsub(/[<>]/, " ", line);
  gsub(/&nbsp;/, " ", line);
  line_a_n = split(line, line_a, " ");

  print "#DEBUG: " line
  if (line ~ /\.md5/ || line ~ /\.sha256/ || line ~ /\.sig/) { print "#DEBUG: skipping line"; next; }

  if (pkgprofile != "" && line !~ pkgprofile)
  {
   print "#DEBUG: filtering out line as missing pkgprofile="pkgprofile
   next
  }

  for (idx = 1; idx <= line_a_n; idx++)
  {
    item=line_a[idx]
    if (item ~ ext && item ~ /[0-9]+\./ && item !~ /\.sig/ && $0 ~ !/\.asc/)
    {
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
