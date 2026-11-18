import os
from ultralytics import YOLO

def baixar_modelos_yolov8():
    # Lista dos modelos desejados: Nano (n), Small (s) e Medium (m)
    modelos = [
        "yolov8n.pt",
        "yolov8s.pt",
        "yolov8m.pt",
        "yolov8l.pt"
    ]
    
    print(f"Iniciando a verificação e download de {len(modelos)} modelos...")
    print(f"Os arquivos serão salvos em: {os.getcwd()}\n")

    for nome_modelo in modelos:
        print(f"--- Processando: {nome_modelo} ---")
        try:
            # O simples ato de instanciar a classe YOLO com o nome do arquivo
            # força a biblioteca a procurar localmente. Se não achar, ela baixa.
            modelo = YOLO(nome_modelo)
            
            # Imprime uma confirmação usando os metadados do próprio modelo carregado
            print(f"✔ Sucesso! {nome_modelo} (Tarefas: {modelo.task}) carregado/baixado.\n")
            
        except Exception as e:
            print(f"✖ Erro ao processar {nome_modelo}. Pode ter havido uma queda de conexão.")
            print(f"Detalhe do erro: {e}\n")

    print("=== Processo finalizado! ===")

if __name__ == "__main__":
    baixar_modelos_yolov8()
