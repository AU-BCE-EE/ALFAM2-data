# Look for change in pmid

cat('\nChecking for pmid or other ID changes.\n')

pdat.check <- merge(
  pdatrelease[, .(pmid, pid, eid, file, inst, row.in.file.plot)],
  pdat.comb[, .(pmid, pid, eid, file, inst, row.in.file.plot)],
  by = c('pid', 'pmid'),
  suffixes = c('.old', '.new'),
  all.x = TRUE
)

if (any(pdat.check$file.new != pdat.check$file.old)) {
  stop('pmid or pid values seem to have changed from release based on `file`')
}

if (any(pdat.check$inst.new != pdat.check$inst.old)) {
  stop('pmid or pid values seem to have changed from release based on `inst`')
}

if (any(pdat.check$eid.new != pdat.check$eid.old)) {
  stop('pmid, pid, or eid values seem to have changed from release based on `eid`')
}

if (any(pdat.check$inst.new != pdat.check$inst.old)) {
  stop('pmid or pid values seem to have changed from release based on `row.in.file.plot`')
}

cat('\nNo pmid or related problems found.\n')
