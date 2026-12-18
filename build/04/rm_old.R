# Delete old data files

out.files <- paste0('../../data-output/04/', c('ALFAM2_plot.csv.gz', 'ALFAM2_interval.csv.gz', 'data_version.txt'))
unlink(out.files)
if (any(file.exists(out.files))) stop('Could not delete old output files.')

