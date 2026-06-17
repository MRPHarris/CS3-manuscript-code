# Thematic objects for figures in CS3 manuscript
# matthew.harris@unsw.edu.au
# Last modified 2023-08-31

# Themes used in figures generally generated within R notebook chunks, output to word, with widths of < 14cm.

# Some of these may not be used but are left in just in case I am mistaken.

##### Global theme settings #####

## These parameters will affect the overall text scaling

## Scaling for normal (i.e. something that is going to be ~ 14 cm wide and around 4-5 cm tall)
textsize_normal = 9 * 2.35 # Desired textsize multiplied by a scaling factor

textsize_small  = 8 * 2.3 # most used for figures

textsize_vsmall = 7 * 2.25

##### Small theme objects #####

# Terminate axes at 0, use cowplot
themes <- list(
  scale_x_continuous(expand = c(0,0)),
  scale_y_continuous(expand = c(0,0)),
  theme_cowplot(12)
)

# Remove axes for sub-panel plots
theme_rem_xaxis <- theme(
  axis.text.x = element_blank(),
  axis.ticks.x = element_blank(),
  axis.line.x = element_blank(),
  axis.title.x = element_blank()
)
theme_rem_yaxis <- theme(
  axis.text.y = element_blank(),
  axis.ticks.y = element_blank(),
  axis.line.y = element_blank(),
  axis.title.y = element_blank()
)

# For dummy axes (e.g. scaled secondary y-axes created as a blank plot and stacked with cowplot)
theme_blank <- theme(
  axis.ticks.y = element_blank(),
  axis.ticks.x = element_line(),
  #axis.ticks.length.x = unit(3, "pt"),
  axis.title.x = element_blank(),
  axis.line.y = element_blank(),
  #axis.line.x = element_line(size = 0.7, linetype = 'solid',colour = "black"),
  axis.line.x = element_blank(),
  axis.text.y = element_blank(),
  axis.text.x = element_text(
    margin = margin(t = -18, unit = "pt"),
    angle = 45,
    size = (14/5)*3),
  legend.title = element_blank(),
  panel.background = element_rect(fill = "transparent"),
  plot.background = element_rect(fill = "transparent"))

##### Larger theme objects #####

# Intended to replace theme_cowplot. A direct adaptation of that theme, incorporating the theme_text elements.
library('ggtext') # library for testing

theme_MH <- function (font_size = textsize_normal, font_family = "", line_size = 1,
                        rel_small = 12/14, rel_tiny = 11/14, rel_large = 16/14)
{
  half_line <- font_size/2
  small_size <- rel_small * font_size
  theme_grey(base_size = font_size, base_family = font_family) %+replace%
    theme(line = element_line(color = "black", size = line_size, linetype = 1, lineend = "butt"),
          rect = element_rect(fill = NA, color = NA, size = line_size, linetype = 1),
          text = element_text(family = font_family, face = "plain", color = "black", size = font_size, hjust = 0.5, vjust = 0.5, angle = 0, lineheight = 0.9, margin = margin(), debug = FALSE),
          axis.line = element_line(color = "black", size = line_size, lineend = "square"),
          axis.line.x = NULL,
          axis.line.y = NULL,
          axis.text = element_text(color = "black", size = small_size),
          axis.text.x = element_text(margin = margin(t = small_size/4), vjust = 1),
          axis.text.x.top = element_text(margin = margin(b = small_size/4),  vjust = 0),
          axis.text.y = element_text(margin = margin(r = small_size/4), hjust = 1),
          axis.text.y.right = element_text(margin = margin(l = small_size/4), hjust = 0),
          axis.ticks = element_line(color = "black",  size = line_size),
          axis.ticks.length = unit(half_line/2, "pt"),
          axis.title.x = element_markdown(margin = margin(t = half_line/2), vjust = 1),#margin = margin(t = half_line/2), vjust = 1),
          axis.title.x.top = element_markdown(margin = margin(b = half_line/2), vjust = 0),#margin = margin(b = half_line/2), vjust = 0),
          axis.title.y = element_markdown(angle = 90, margin = margin(r = half_line/2), vjust = 1),
          axis.title.y.right = element_markdown(angle = -90, margin = margin(l = half_line/2), vjust = 0),
          axis.title.y.left = element_markdown(angle = 90, margin = margin(r = half_line/2), vjust = 1),
          legend.background = element_blank(),
          legend.spacing = unit(font_size, "pt"), legend.spacing.x = NULL,
          legend.spacing.y = NULL, legend.margin = margin(0, 0, 0, 0),
          legend.key = element_blank(),
          legend.key.size = unit(1.1 * font_size, "pt"),
          legend.key.height = NULL,
          legend.key.width = NULL,
          legend.text = element_text(size = rel(rel_small)),
          legend.text.align = NULL,
          legend.title = element_text(hjust = 0),
          legend.title.align = NULL,
          legend.position = "right",
          legend.direction = NULL,
          legend.justification = c("left", "center"),
          legend.box = NULL,
          legend.box.margin = margin(0, 0, 0, 0),
          legend.box.background = element_blank(),
          legend.box.spacing = unit(font_size, "pt"),
          panel.background = element_blank(),
          panel.border = element_blank(), panel.grid = element_blank(),
          panel.grid.major = NULL, panel.grid.minor = NULL,
          panel.grid.major.x = NULL, panel.grid.major.y = NULL,
          panel.grid.minor.x = NULL, panel.grid.minor.y = NULL,
          panel.spacing = unit(half_line, "pt"), panel.spacing.x = NULL,
          panel.spacing.y = NULL, panel.ontop = FALSE, strip.background = element_rect(fill = "grey80"),
          strip.text = element_text(size = rel(rel_small),margin = margin(half_line/2, half_line/2, half_line/2, half_line/2)),
          strip.text.x = NULL,
          strip.text.y = element_text(angle = -90),
          strip.placement = "inside", strip.placement.x = NULL,
          strip.placement.y = NULL, strip.switch.pad.grid = unit(half_line/2,"pt"),
          strip.switch.pad.wrap = unit(half_line/2,"pt"),
          plot.background = element_blank(),
          plot.title = element_text(face = "bold",size = rel(rel_large), hjust = 0.5, vjust = 1,margin = margin(b = half_line)),
          plot.subtitle = element_text(size = rel(rel_small),hjust = 0, vjust = 1, margin = margin(b = half_line)),
          plot.caption = element_text(size = rel(rel_tiny),hjust = 1, vjust = 1, margin = margin(t = half_line)),
          plot.tag = element_text(face = "bold", hjust = 0,vjust = 0.7),
          plot.tag.position = c(0, 1),
          plot.margin = margin(half_line,half_line, half_line, half_line),
          complete = TRUE)
}

theme_MH_ggeem2  <- function (font_size = textsize_vsmall, font_family = "", line_size = 1,
                              rel_small = 12/14, rel_tiny = 11/14, rel_large = 16/14)
{
  half_line <- font_size/2
  small_size <- rel_small * font_size
  theme_grey(base_size = font_size, base_family = font_family) %+replace%
    theme(line = element_line(color = "black", size = line_size, linetype = 1, lineend = "butt"),
          rect = element_rect(fill = NA, color = NA, size = line_size, linetype = 1),
          text = element_text(family = font_family, face = "plain", color = "black", size = font_size, hjust = 0.5, vjust = 0.5, angle = 0, lineheight = 0.9, margin = margin(), debug = FALSE),
          axis.line = element_line(color = "black", size = line_size, lineend = "square"),
          axis.line.x = NULL,
          axis.line.y = NULL,
          axis.text = element_text(color = "black", size = small_size),
          axis.text.x = element_text(margin = margin(t = small_size/4), angle = 90, vjust = 0.5),
          axis.text.x.top = element_text(margin = margin(b = small_size/4),  vjust = 0),
          axis.text.y = element_text(margin = margin(r = small_size/4), hjust = 1),
          axis.text.y.right = element_text(margin = margin(l = small_size/4), hjust = 0),
          axis.ticks = element_line(color = "black",  size = line_size),
          axis.ticks.length = unit(half_line/2, "pt"),
          axis.title.x = element_markdown(margin = margin(t = half_line/2), vjust = 1),
          axis.title.x.top = element_text(margin = margin(b = half_line/2), vjust = 0),
          axis.title.y = element_markdown(angle = 90, margin = margin(r = half_line/2), vjust = 1),
          axis.title.y.right = element_markdown(angle = -90, margin = margin(l = half_line/2), vjust = 0),
          axis.title.y.left = element_markdown(angle = 90, margin = margin(r = half_line/2), vjust = 1),
          legend.background = element_blank(),
          legend.spacing = unit(font_size, "pt"), legend.spacing.x = NULL,
          legend.spacing.y = NULL, legend.margin = margin(0, 0, 0, 0),
          legend.key = element_blank(),
          legend.key.size = unit(1.1 * font_size, "pt"),
          legend.key.height = NULL,
          legend.key.width = NULL,
          legend.text = element_text(size = rel(rel_small)),
          legend.text.align = NULL,
          # legend.title = element_text(size = rel(rel_small)),
          legend.title = element_blank(),
          legend.title.align = 0.5,
          legend.position = "right",
          legend.direction = NULL,
          legend.justification = c("left", "center"),
          legend.box = NULL,
          legend.box.margin = margin(0, 7, 14, 7),
          legend.box.background = element_rect(colour = "black", fill = "white"),
          legend.box.spacing = unit(font_size, "pt"),
          panel.background = element_blank(),
          panel.border = element_rect(fill = NA, size = line_size, colour = 'black'),
          panel.grid = element_blank(),
          panel.grid.major = NULL, panel.grid.minor = NULL,
          panel.grid.major.x = NULL, panel.grid.major.y = NULL,
          panel.grid.minor.x = NULL, panel.grid.minor.y = NULL,
          panel.spacing = unit(half_line, "pt"), panel.spacing.x = NULL,
          panel.spacing.y = NULL, panel.ontop = FALSE, strip.background = element_rect(fill = "grey80"),
          strip.text = element_blank(),
          strip.text.x = NULL,
          strip.text.y = element_blank(),
          strip.placement = "inside", strip.placement.x = NULL,
          strip.placement.y = NULL, strip.switch.pad.grid = unit(half_line/2,"pt"),
          strip.switch.pad.wrap = unit(half_line/2,"pt"),
          plot.background = element_blank(),
          plot.title = element_text(face = "bold",size = rel(rel_large), hjust = 0.5, vjust = 1,margin = margin(b = half_line)),
          plot.subtitle = element_text(size = rel(rel_small),hjust = 0, vjust = 1, margin = margin(b = half_line)),
          plot.caption = element_text(size = rel(rel_tiny),hjust = 1, vjust = 1, margin = margin(t = half_line)),
          plot.tag = element_text(face = "bold", hjust = 0,vjust = 0.7),
          plot.tag.position = c(0, 1),
          plot.margin = margin(half_line,half_line, half_line, half_line),
          complete = TRUE)
}

theme_maps <- function (font_size = textsize_vsmall, font_family = "", line_size = 1,
                           rel_small = 12/14, rel_tiny = 11/14, rel_large = 16/14)
{
  half_line <- font_size/2
  small_size <- rel_small * font_size
  theme_grey(base_size = font_size, base_family = font_family) %+replace%
    theme(
      text = element_text(family = font_family, face = "plain", color = "black", size = font_size, hjust = 0.5, vjust = 0.5, angle = 0, lineheight = 0.9, margin = margin(), debug = FALSE),
      axis.title = element_markdown(size = axis_title_text_size),
      axis.title.y.right = element_markdown(angle = -90, margin = margin(l = half_line/2), vjust = 0),
      axis.title.y.left = element_markdown(angle = 90, margin = margin(r = half_line/2), vjust = 1),
      legend.text = element_text(size = rel(rel_small)),
      plot.title = element_text(face = "bold",size = rel(rel_large), hjust = 0.5, vjust = 1,margin = margin(b = half_line)))
}



##### Colour palettes #####

# 12-increment qualitative colour palette from colour brewer
pal12 <- c('#a6cee3','#1f78b4','#b2df8a','#33a02c','#fb9a99','#e31a1c','#fdbf6f','#ff7f00','#cab2d6','#6a3d9a','#ffff99','#b15928')
