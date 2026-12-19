while True:
    try:
        customer_satisfaction = int(input("De 0 a 100, qual foi seu nível de satisfação com este atendimento? "))
        if 90 <= customer_satisfaction <= 100:
            print("Atendimento de qualidade.")
            break
        elif 70 <= customer_satisfaction <= 89:
            print("Atendimento neutro.")
            break
        elif 0 <= customer_satisfaction <= 69:
            print("Atendimento insatisfatório.")
            break
        else:
            print("Nota inválida. Por favor, insira um valor entre 0 e 100.")
    except ValueError:
        print("Entrada inválida. Insira um número inteiro entre 0 e 100.")
