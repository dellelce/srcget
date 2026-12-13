#
# gnu.latest.awk
#
# created: 261018
#

### FUNCTIONS ###

function compare_versions(a, b)
{
  c_1 = split(a, a_a, ".");
  c_2 = split(b, b_a, ".");

  print "#DEBUG: compare_versions = a:"a " b:"b

  if (c_1 < 2 || c_2 < 2)
  {
    print "#DEBUG: compare_version: ERRINPUT c_1 = "c_1 " c_2 = "c_2
    return "compare_fail"
  }

  if (a_a[1] > b_a[1]) return a;
  if (a_a[1] < b_a[1]) return b;

  if (a_a[2] > b_a[2]) return a;
  if (a_a[2] < b_a[2]) return b;

  if (a_a[3] > b_a[3]) return a;
  if (a_a[3] < b_a[3]) return b;

  if (a_a[4] > b_a[4]) return a;
  if (a_a[4] < b_a[4]) return b;

  return a
}

function get_pkg_version(name,    cnt, name_a, v, idx, i)
{
 cnt = split(name, name_a, "[.-]")
 v = ""
 idx = 1

 while(idx <= cnt)
 {
  i = name_a[idx]

  if (i ~ /[0-9]+/)
  {
   if (v == "") { v = i; idx += 1; continue; }
   v=v"."i
  }
  idx += 1
 }

 return v
}

### MAIN LOOP ###

# begin rule
BEGIN {
        good_vers = "0.0.0"
        initial_vers = good_vers
        print ""
      }

# main rule
$0 ~ ext && $0 ~ pkgprofile && !/\.sig/ && !/latest/ && !/beta/ && !/alpha/ && !/-rc/ && !/_patchset/ \
{
  # filter out opt_nonmatch
  if (opt_nonmatch != "" && $0 ~ opt_nonmatch)
  {
    print("#DEBUG: opt_nonmatch: skipped FNR = "FNR)
    next
  }
  if (customout != "" && $0 ~ customout)
  {
    next
  }
  gsub(/[<>"]/, " ", $0);
  cnt = a_n = split($0, a, " ");

  for (i = 1; i <= a_n; i++)
  {
    if (a[i] ~ ext)
    {
      tmpvers=a[i]
      fullvers_temp = tmpvers
      sub("."ext, "", tmpvers)
      vers = get_pkg_version(tmpvers)
    }
  }

  good_vers = compare_versions(good_vers, vers);
  print("#DEBUG: good_vers="good_vers);
  print("#DEBUG: vers="vers);
  if (good_vers == vers)
  {
    fullvers = fullvers_temp
    print "#DEBUG: new fullvers: "fullvers_temp
  }
}

END \
{
 if (initial_vers != good_vers)
 {
  print "version="good_vers
  print "latest="good_vers
 }
}

### EOF ###
