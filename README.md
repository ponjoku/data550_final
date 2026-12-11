# PLEASE READ CAREFULLY 

# Clinical Burden and Treatment Gaps Among Patients 
# with Sickle Cell Disease in Eastern Uganda


## Report description

This report analyzes data from 1,829 patients with sickle cell disease (SCD) 
who attended four clinics in eastern Uganda (Mbale, Soroti, Atutur, and Ngora) 
between February and August 2018.

## How to generate the final report
**This project uses `renv` to record the exact package versions used to build the report.**

1. Clone this repository
2. Move into project_2 directory 
3. Run make install in the terminal
4. Build the report: run make project_2.html in the terminal 

This runs every step in order and produces `project_2.html` in the project folder.

To delete all generated files and rebuild from scratch:
run - make clean

## File structure

| `data/SCD.xls` | Raw data from Harvard Dataverse |  

| `code/00_clean_data.R` | **Cleans data** and saves `data/clean_data.rds`|

| `code/01_table_one.R` | **Creates Table 1** and saves it to `output/table_one.rds`|

| `code/02_figure_one.R` | **Creates Figure 1** and saves it to `output/figure_one.png`|

| `code/03_render_report.R` | **Renders** `project_2.Rmd` into `project_2.html`|

| `project_2.Rmd` | R Markdown report that reads in the saved table and figure|

| `Makefile` | The build steps and their dependencies |

| `output/` | Folder for the generated table and figure |

| `Dockerfile` | Builds the Docker image used to create the report |

| `report/` | Empty folder where the Docker version saves the compiled report |

## Code for the required table

Table 1 is created in **`code/01_table_one.R`** using `gtsummary::tbl_summary()`. 
The script saves the table to `output/table_one.rds`, and the report reads it from there.

## Code for the required figure

Figure 1 is created in **`code/02_figure_one.R`** using `ggplot2`. 
The script saves the figure to `output/figure_one.png`, and the report includes 
it with `knitr::include_graphics()`.

## Building the Docker image

From the project folder, run:

    docker build --platform linux/amd64 -t ponjoku/data550_final .

## Docker image

The image is available on DockerHub: https://hub.docker.com/r/ponjoku/data550_final

## Running the automated report

From the project folder, run:

- Mac/Linux: `make docker-run`

- Windows (Git Bash): `make docker-run-windows`
**Windows users:** if `make install` fails with "Cannot create temporary file in C:\WINDOWS\",
run `export TMPDIR="$LOCALAPPDATA/Temp"` in Git Bash first, or use the Docker version below.

This pulls the image from DockerHub (no build needed), runs it, and saves the compiled
report to `report/project_2.html`.

## Troubleshooting

### R Version Compatibility

This project was configured using R version 4.5.3. We recommend using the same R version to ensure compatibility with the packages specified in `renv.lock`.

If you encounter package installation errors when running `make install`:

- Check your R version using `R.version.string`.
- Ensure that your R version matches the version specified in `renv.lock`.
- Check whether the required system dependencies are installed.
- Run `renv::status()` to identify package synchronization issues.

Newer versions of R may encounter compatibility issues with some package versions recorded in the lockfile.

### Testing and Reproducibility

The report was successfully compiled under the following scenarios:

- Original dataset (513 observations).
- Modified dataset retaining 80% of the original observations (410 observations).
- Customized report using the female configuration.

These tests were performed locally without modifying the original dataset or the lockfile.

