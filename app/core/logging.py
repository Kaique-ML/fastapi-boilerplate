import logging
import sys

def setup_logging():
    # Configura o logger raiz
    logging.basicConfig(
        level=logging.INFO,
        format="%(asctime)s - %(name)s - %(levelname)s - %(message)s",
        stream=sys.stdout,
    )
    
    # Desativa logs muito barulhentos de bibliotecas externas se quiser
    logging.getLogger("uvicorn.access").setLevel(logging.INFO)