# Look for changes in pmid

cat('\nChecking for pmid or other ID changes.\n')

check.cols <- c('file', 'inst', 'eid', 'row.in.file.plot', 'plot', 'treat', 'app.start')

pdat.check <- merge(
  pdatrelease[, c('pid', 'pmid', check.cols), with = FALSE],
  pdat.comb[, c('pid', 'pmid', check.cols), with = FALSE],
  by = c('pid', 'pmid'),
  suffixes = c('.old', '.new'),
  all.x = TRUE
)

# file is never missing, so NA here means there was no match
if (anyNA(pdat.check$file.new)) {
  print(pdat.check[is.na(file.new), .(pmid, pid, eid.old, file.old)])
  stop('Some pmid/pid combinations from release are missing in new data.')
}

for (i in check.cols) {
  # Saving and reading the release turns NA into '' and drops leading/trailing spaces in
  # character columns, so treat those as the same
  old <- blank2na(as.character(pdat.check[[paste0(i, '.old')]]))
  new <- blank2na(as.character(pdat.check[[paste0(i, '.new')]]))

  # Changed if only one is missing, or if both are present and differ
  changed <- is.na(old) != is.na(new) | (!is.na(old) & !is.na(new) & old != new)

  if (any(changed)) {
    print(pdat.check[changed, c('pmid', 'pid', paste0(i, c('.old', '.new'))), with = FALSE])
    stop('pmid or pid values seem to have changed from release based on `', i, '`')
  }
}

cat('\nNo pmid or related problems found.\n')
