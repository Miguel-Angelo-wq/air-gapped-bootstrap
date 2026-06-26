import cv2
import torch
from ultralytics import YOLO



def main(video_width = 1920, video_height = 1080):
    # 1. Verifica e exibe qual hardware está sendo usado
    device = 'cuda' if torch.cuda.is_available() else 'cpu'
    print("==============IMPORTANTE!!===============")
    print(f"Iniciando YOLO usando: {device.upper()}")
    print("=========================================")
    # 2. Carrega o modelo YOLOv8 Nano (será baixado automaticamente na primeira vez)
    model = YOLO("yolov8n.pt")


    # 3. Inicia a captura de vídeo (0 é o padrão)
    cap = cv2.VideoCapture(0)
    cap.set(cv2.CAP_PROP_FRAME_WIDTH, video_width)
    cap.set(cv2.CAP_PROP_FRAME_HEIGHT, video_height)

    if not cap.isOpened():
        print("Erro: Não foi possível acessar a câmera.")
        return

    print("Câmera iniciada! Pressione a tecla 'q' na janela do vídeo para sair.")

    while True:
        # Lê o frame da câmera
        sucesso, frame = cap.read()
        if not sucesso:
            print("Falha ao capturar frame.")
            break

        # 4. Faz a inferência no frame atual
        # classes=[0] filtra apenas para pessoas
        # verbose=False oculta os logs de cada frame no terminal
        # conf=0.5 exige 50% de confiança para desenhar a caixa
        resultados = model(frame, classes=[0], conf=0.5, verbose=False)

        # 5. Desenha as caixas delimitadoras e as porcentagens no frame
        frame_anotado = resultados[0].plot()

        # 6. Exibe o resultado na tela
        cv2.imshow("Teste YOLOv8 - Pressione 'q' para fechar", frame_anotado)

        # Aguarda 1 milissegundo e verifica se 'q' foi pressionado
        if cv2.waitKey(1) & 0xFF == ord('q'):
            break

    # 7. Limpeza e encerramento
    cap.release()
    cv2.destroyAllWindows()

if __name__ == "__main__":
    main()
