import cv2

WIDTH  = 1920
HEIGHT = 1080


def testar_camera(video:int):
    # 1. Inicia a captura de vídeo (O índice 0 é a câmera padrão)
    cap = cv2.VideoCapture(video)
    cap.set(cv2.CAP_PROP_FRAME_WIDTH, WIDTH)
    cap.set(cv2.CAP_PROP_FRAME_HEIGHT, HEIGHT)

    # 2. Verifica se o OpenCV conseguiu comunicação com o hardware
    if not cap.isOpened():
        print("Erro: Não foi possível acessar a câmera no índice 0.")
        print("Dica: Se estiver usando uma câmera USB externa no Linux, tente alterar para cv2.VideoCapture(2).")
        return

    print("Câmera conectada com sucesso! Pressione a tecla 'q' na janela do vídeo para fechar.")

    # 3. Loop infinito para ler frame a frame
    while True:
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

    # 6. Boas práticas: liberar a câmera e destruir as janelas criadas
    cap.release()
    cv2.destroyAllWindows()

if __name__ == "__main__":
    testar_camera(video = 0)
