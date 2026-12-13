#
# cassandra.latest.awk
#
# created: 200214
#

### MAIN LOOP ###

BEGIN {
        vers=""
        state = 0
      }

# custom rules

# the download page no longer marks the latest version: take the first archive link
$0 ~ ext && vers=="" \
{
  line=$0
  line_a_n = split(line, line_a, "\"");

  for (idx = 1; idx <= line_a_n; idx++)
  {
   item = line_a[idx]

   if (item ~ /[0-9]+\.[0-9]/ && item ~ ext)
   {
     vers_url = item
     vu_a_n = split(vers_url, vu_a, "/");
     for (vu_idx = 1; vu_idx <= vu_a_n; vu_idx++)
     {
      vu_item = vu_a[vu_idx]
      if (vu_item ~ /[0-9]$/) { vers = vu_item; state = 2; next; }
     }
   }
  }
}

### end loop ###

END   {
        if (vers!="")
        {
          #http://www.mirrorservice.org/sites/ftp.apache.org/cassandra/2.0.5/apache-cassandra-2.0.5-src.tar.gz
          print "/"vers"/apache-cassandra-"vers"-src."ext
        }
      }
