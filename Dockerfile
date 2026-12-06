FROM rocker/r-ver:4.5.3

RUN apt-get update && apt-get install -y pandoc libcurl4-openssl-dev libssl-dev libxml2-dev libfontconfig1-dev libfreetype6-dev libpng-dev libharfbuzz-dev libfribidi-dev libnode-dev

ENV RENV_CONFIG_REPOS_OVERRIDE=https://packagemanager.posit.co/cran/__linux__/noble/latest

RUN mkdir /project_2
WORKDIR /project_2

RUN mkdir code output data report
COPY code code
COPY data data
COPY Makefile .
COPY project_2.Rmd .

COPY renv.lock .
COPY .Rprofile .
COPY renv/activate.R renv/
COPY renv/settings.json renv/

RUN Rscript -e "renv::restore(prompt = FALSE)"

CMD make && mv project_2.html report