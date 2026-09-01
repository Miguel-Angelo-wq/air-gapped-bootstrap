import cv2
from time import time



def testar_camera(video:int, width, height):
    # 1. Inicia a captura de vídeo (O índice 0 é a câmera padrão)
    cap = cv2.VideoCapture(video)
    cap.set(cv2.CAP_PROP_FRAME_WIDTH, width)
    cap.set(cv2.CAP_PROP_FRAME_HEIGHT, height)

    # 2. Verifica se o OpenCV conseguiu comunicação com o hardware
    if not cap.isOpened():
        print("Erro: Não foi possível acessar a câmera no índice 0.")
        print("Dica: Se estiver usando uma câmera USB externa no Linux, tente alterar para cv2.VideoCapture(2).")
        return

    print("Câmera conectada com sucesso! Pressione a tecla 'q' na janela do vídeo para fechar.")

    # 3. Loop infinito para ler frame a frame
    while True:
        start_time = time()

        # ret (booleano) indica se o frame foi lido corretamente
        # frame é a matriz de imagem em si
        ret, frame = cap.read()

        if not ret:
            print("Erro ao receber o frame da câmera. Fechando...")
            break

        # 4. Exibe o frame capturado em uma janela com título
        cv2.imshow("Teste Puro - OpenCV", frame)

        # 5. Espera 1 milissegundo por uma ação do teclado. 
        # Se a tecla pressionada for 'q', o loop é quebrado.
        if cv2.waitKey(1) & 0xFF == ord('q'):
            print("Encerrando teste...")
            break
        print(1/(time() - start_time))

    # 6. Boas práticas: liberar a câmera e destruir as janelas criadas
    cap.release()
    cv2.destroyAllWindows()

if __name__ == "__main__":

    import argparse
    parser = argparse.ArgumentParser(description="Run open camera simple test")

    parser.add_argument(
        '--width',
        type=int, 
        default=1920, 
        help='Width of the frame capture. Default=1920'
    )
    parser.add_argument(
        '--height',
        type=int, 
        default=1080, 
        help='Height of the frame capture. Default=1080'
    )

    parser.add_argument(
        '--source', '-s',
        type=str, 
        default=2, 
        help='image source path'
    )

    args = parser.parse_args()
    testar_camera(
        video = args.source,
        width=args.width,
        height=args.height
    )




