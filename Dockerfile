FROM rootgg/plik:latest
USER root
RUN rm -rf /home/plik/clients/* /home/plik/changelog
USER plik
