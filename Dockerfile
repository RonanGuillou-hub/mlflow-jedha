FROM continuumio/miniconda3 
WORKDIR /app

COPY conda.yaml .

RUN conda env create -f conda.yaml

SHELL ["conda", "run", "-n", "mlflow-train", "/bin/bash", "-c"]