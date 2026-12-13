#
# geda.latest.awk
#
# created: 310718
#

### FUNCTIONS ###

function dprint(msg)
{
  if (debug == 1) print "#DEBUG: "msg;
}

### MAIN LOOP ###

BEGIN {
        print ""
        state = 0
      }

# custom rules

/stable/ && $0 ~ ext && state == 0 \
{
  line=$0
  gsub(/[<>"]/, " ", line);
  line_a_n = split(line, line_a, " ");

  for (idx = 1; idx <= line_a_n; idx++)
  {
   item=line_a[idx]
   
   if (item ~ ext && /[0-9]+\.[0-9]+/)
   {
     latest=item
     dprint("found latest url: "latest)

     latest_a_n = split(latest, latest_a, "/")
     for (lidx = 1; lidx <= latest_a_n; lidx++)
     {
       litem = latest_a[lidx]
       dprint("looking for version in url: "litem)
       if (litem !~ /^v/ && litem ~ /[0-9]+\.[0-9]+\.[0-9]+/ && litem !~ ext)
       {
         version = litem
       }
     }
     state=1
     next
   }
  }
}

### end loop ###

END   {
	if (version != "") print "version="version
	if (latest != "") print "latest="latest
      }
