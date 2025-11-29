FROM python:3.10-slim

# Installer dependances systeme
RUN apt-get update && apt-get install -y build-essential

# Installer jupyter
RUN pip install jupyterlab notebook

# Permet d'acceder depuis l'extérieur
EXPOSE 10000

CMD ["jupyter", "lab", "--ip=0.0.0.0", "--port=10000", "--no-browser", "--allow-root", "--NotebookApp.token=''"]
