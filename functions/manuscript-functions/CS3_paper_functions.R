# Functions for CS3 manuscript 2026

# Last updated 2026-06-17
# Created/updated by Matt Harris
# matt.harris@earthsciences.nz
# https://www.github.com/MRPHarris

# Written and run in:
#   Rstudio v2022.02.3
#   R v4.2.2
#   Windows 10 (Education)

# Some of these functions are used during internal error-checking of the CS3 R package, and are thus not necessarily utilised in the manuscript.
# I've left them in just in case.

# Plot fmax versus mSSC for a given PARAFAC component.
mSSC_versus_fmax <- function(PESSC, pfmodel, eemlist_for_fmax, denormalise = TRUE, component = 1, label = FALSE, max_val_y = NULL, min_val_x = NULL, x_axis_div = 5, pass_dat = FALSE){
  dat <- PESSC[[component]]
  dat$index <- seq.int(nrow(dat))
  fmax <- extrpf_fmax(pfmodel = pfmodel, eemlist = eemlist_for_fmax, denormalise = denormalise)[,2:((2+ncol(pfmodel$A))-1)]
  dat$fmax <- fmax[,component]
  dat_forplot <- dat %>%
    select(mSSC, fmax, index)
  if(is.null(max_val_y)){
    dat_ylimval <- round_any_m(max(dat$fmax, na.rm = TRUE),1.5, ceiling)
  } else {
    dat_ylimval <- max_val_y
  }
  if(is.null(min_val_x)){
    dat_xlimval <- 0
  } else {
    dat_xlimval <- min_val_x
  }
  ## dat mSSC
  dat_loadscatter <-  ggplot() +
    geom_point(data = dat, aes(x = mSSC, y = fmax), colour = 'black', size = 1.5) +
    geom_vline(xintercept = 0.95, linetype = 'dashed') +
    geom_hline(yintercept = max(dat$fmax)*0.15, linetype = 'dashed') +
    scale_y_continuous(expand = c(0,0), limits = c(0, dat_ylimval), breaks = seq(0,dat_ylimval,0.25)) +
    scale_x_continuous(expand = c(0,0), limits = c(dat_xlimval, 1), breaks = seq(dat_xlimval,1,((1-dat_xlimval)/x_axis_div))) +
    labs(y = "Fmax") +
    theme_cowplot(12) +
    coord_cartesian(xlim = c(dat_xlimval,1))
  if(isTRUE(label)){
    dat_loadscatter <- dat_loadscatter +
      geom_text(data = dat, aes(x = mSSC, y = fmax, label = paste0("S",index)),
                size = 3, hjust = -0.2, vjust = -0.4)
  }
  if(!isTRUE(pass_dat)){
    print(dat_loadscatter)
  } else {
    return(dat)
  }
}

# Plot fits in a given sample, at a given ex/em pair
plot_spectra_fits <- function(target_em, target_ex, residuals, sample, which = NULL){
  if(!is.character(sample)){
    sample <- unique(residuals$sample)[sample]
  }
  if(!is.null(which)){
    if(which == "ex"){
      grob_ex <- residuals[which(residuals$em == target_em),]
      grob_ex_sample <- grob_ex[which(grob_ex$sample == sample),]
      p1 <- ggplot(data = grob_ex_sample, aes(x = as.numeric(ex), y = as.numeric(value), group = type)) +
        geom_line(aes(colour = type)) +
        theme_cowplot(12) +
        labs(x = "Excitation (nm)", y = "Normalised response") +
        scale_x_continuous(expand = c(0,0)) +
        scale_y_continuous(expand = c(0,0)) +
        coord_cartesian(ylim = c(0,1))
      p1
    } else if(which == "em"){
      grob_em <-  residuals[which(residuals$ex == target_ex),]
      grob_em_sample <- grob_em[which(grob_em$sample == sample),]
      p1 <- ggplot(data = grob_em_sample, aes(x = as.numeric(em), y = as.numeric(value), group = type)) +
        geom_line(aes(colour = type)) +
        theme_cowplot(12) +
        labs(x = "Emission (nm)", y = "Normalised response") +
        scale_x_continuous(expand = c(0,0)) +
        scale_y_continuous(expand = c(0,0)) +
        coord_cartesian(ylim = c(0,1))
      p1
    }
  } else if(is.null(which)){
    grob_ex <- residuals[which(residuals$em == target_em),]
    grob_em <-  residuals[which(residuals$ex == target_ex),]
    grob_ex_sample <- grob_ex[which(grob_ex$sample == sample),]
    grob_em_sample <- grob_em[which(grob_em$sample == sample),]
    pex <- ggplot(data = grob_ex_sample, aes(x = as.numeric(ex), y = as.numeric(value), group = type)) +
      geom_line(aes(colour = type)) +
      theme_cowplot(12) +
      labs(x = "Excitation", y = "Normalised response") +
      scale_x_continuous(expand = c(0,0)) +
      scale_y_continuous(expand = c(0,0)) +
      coord_cartesian(ylim = c(0,1))
    pem <- ggplot(data = grob_em_sample, aes(x = as.numeric(em), y = as.numeric(value), group = type)) +
      geom_line(aes(colour = type)) +
      theme_cowplot(12) +
      labs(x = "Emission", y = "Normalised response") +
      scale_x_continuous(expand = c(0,0)) +
      scale_y_continuous(expand = c(0,0)) +
      coord_cartesian(ylim = c(0,1))
    cowplot::plot_grid(pex,pem,
                       ncol = 1, nrow = 2, align = 'v')
  }
}

# Round to nearest specified value type. From https://stackoverflow.com/questions/43627679/round-any-equivalent-for-dplyr
round_any_m = function(x, accuracy, f = round){
  f(x/ accuracy) * accuracy
}

# Modified, newer get peak coordinates for a given comp
get_comp_maxcoords <- function(pfmodel, comp = 1){
  # For each type, extract the target spectra.
  # get PARAFAC spectra
  pf_peak_spectra <- extrpf_peak_spectra(pfmodel, component = comp)
  # get PARAFAC Emission 'B' mode
  mat_pf_em_main <- as.matrix(pfmodel$B[,comp])
  # get PARAFAC Excitation 'C' mode
  mat_pf_ex_main <- as.matrix(pfmodel$C[,comp])
  # Confirm only one component was extracted
  if(length(unique(pf_peak_spectra$max_ex)) > 1 | length(unique(pf_peak_spectra$max_em)) > 1 ){
    message("Oops! More than one spectra extracted.")
  }
  # Get target wavelength pair
  target_em <- pf_peak_spectra$max_em[1]
  target_ex <- pf_peak_spectra$max_ex[1]
  lst <- list(target_em,target_ex)
  names(lst) <- c("target_em","target_ex")
  lst
}

# Modified scatter removal function to ensure ex cannot be > em
eem_remove_scattering_mod <- function (eem, type, order = 1, width = 10, corr0 = TRUE){
  if (class(eem) == "eemlist") {
    res <- lapply(eem, eem_remove_scattering_mod, type = type,
                  order = order, width = width)
    class(res) <- class(eem)
    return(res)
  }
  x <- eem$x
  em <- eem$em
  ex <- eem$ex
  if (type == "raman") {
    ex <- .find_raman_peaks(eem$ex)
  }
  ind1 <- mapply(function(x) em <= x, order * ex)
  ind2 <- mapply(function(x) em <= x, order * ex + width)
  ind3 <- ifelse(ind1 + ind2 == 1, NA, 1)
  x <- x * ind3
  if(isTRUE(corr0)){
    ind4 <- mapply(function(x) em <= x, ex)
    ind5 <- ifelse(ind4 == 1, 0, 1)
    x <- x * ind5
  }
  res <- eem
  res$x <- x
  attributes(res) <- attributes(eem)
  attr(res, "is_scatter_corrected") <- TRUE
  class(res) <- class(eem)
  return(res)
}

# Turn bro data into an eemlist
make_eemlist_BroData <- function(data, Em_axis, Ex_axis){
  mats <- vector("list", length = ncol(data))
  for(e in seq_along(mats)){
    dat <- data[,e]
    dat2 <- matrix(dat, nrow = length(Em_axis), ncol = length(Ex_axis))
    colnames(dat2) <- Ex_axis
    rownames(dat2) <- Em_axis
    mats[[e]] <- eemdf_to_eem(dat2,
                              sample = paste0('sample_',e))
  }
  class(mats) <- "eemlist"
  mats
}

## For troubleshooting the internals of the main CS3 function

# A useful helper function when error fixing
plot_interim_mats <- function(mat1 = mat_pf_ex, mat2 = mat_ex_it,
                              mat3 = mat_pf_em, mat4 = mat_em_it){
  mats <- list(mat1, mat2,
               mat3, mat4)
  structure <- lapply(mats, function(matrix){
    matrix <- matrix %>%
      data.frame() %>%
      rownames_to_column('wavelength') %>%
      'colnames<-'(c("wavelength","value")) %>%
      mutate_if(is.character,as.numeric)
  })

  plots <- lapply(structure, function(struc){
    p <- ggplot() +
      geom_line(data = struc, aes(x = wavelength, y = value)) +
      scale_x_continuous(expand = c(0,0)) +
      scale_y_continuous(expand = c(0,0)) +
      theme_cowplot(12)
  })
  print(plot_grid(plots[[1]],plots[[2]],
                  plots[[3]],plots[[4]], nrow = 2, ncol = 2,
                  labels = c("mat_pf_ex","mat_ex_it",
                             "mat_pf_em","mat_em_it"),
                  label_x = 0.8,
                  label_y = 0.8,
                  label_size = 8,
                  hjust = 1))

}
# Save the mats
save_interim_mats <- function(dir = holding_dir,
                              mat_pf_ex = mat_pf_ex, mat_ex_it = mat_ex_it,
                              mat_pf_em = mat_pf_em, mat_em_it = mat_em_it){
  if(!dir.exists(dir)){
    dir.create(dir)
  }
  # Ok, neato. Now, save the objects.
  names <- c("mat_pf_ex","mat_ex_it","mat_pf_em","mat_em_it")
  matlist <- list(mat_pf_ex,mat_ex_it,mat_pf_em,mat_em_it)
  names(matlist) <- deparse(substitute)
  for(i in seq_along(matlist)){
    saveRDS(matlist[[i]], file = paste0(dir,names[i],".RDS"))
  }
}
# Get them mats!
load_interim_mats <- function(dir = holding_dir){
  mat_list <- lapply(list.files(dir, pattern = ".RDS", full.names = TRUE),readRDS)
  mat_list %>%
    'names<-'(c("mat_em_it","mat_ex_it","mat_pf_em","mat_pf_ex"))
}

## Functions borrowed from SampleQueue (https://www.github.com/MRPHarris/SampleQueue)
trim_path <- function(filenames){
  if(length(filenames) > 1){
    it_list <- vector(mode = "list", length = length(filenames))
    trimmed_filenames <- vector(mode = "character", length = length(filenames))
    for(f in seq_along(filenames)){
      filename_trimmed <- unlist(strsplit(filenames[f],"/"))[length(unlist(strsplit(filenames[f],"/")))]
      trimmed_filenames[f] <- filename_trimmed
    }
    trimmed_filenames
  } else if(length(filenames) == 1){
    filename <- filenames
    filename_trimmed <- unlist(strsplit(filename,"/"))[length(unlist(strsplit(filename,"/")))]
    filename_trimmed
  } else{
    message("Empty object; no path to trim.")
  }
}
is_date <- function(mydate, date.format = "%d/%m/%y"){
  tryCatch(!is.na(as.Date(mydate, date.format)),
           error = function(err) {FALSE})
}
compact_date_present <- function(string){
  # check if a period is present in the given string.
  periodpresent <- str_detect(string,"[.]")
  if(isTRUE(periodpresent)){
    string_noperiod <- unlist(strsplit(string,"[.]"))[1]
  } else{
    string_noperiod <- string
  }
  # Dismantle at spaces.
  string_spacesep <-  unlist(strsplit(string_noperiod,"\\s+"))
  # check for dates in project file name strings.
  check_string_date <- is_date(mydate = string_spacesep, date.format = "%d%m%y")
  # Getting the date from the string, if it exists. First one.
  if(isTRUE(any(check_string_date))){
    # So, there's a datestring.
    string_date <- string_spacesep[first(which(check_string_date))]
  } else {
    # No datestring! NULL.
    string_date <- NULL
  }
  string_date
}
