  void processarNumeros(List<num> lista) {
    var crescente = List.from(lista)
      ..sort();
    var decrescente = crescente.reversed.toList();
    num maior = lista.reduce((a, b) => a > b ? a : b);
    num menor = lista.reduce((a, b) => a < b ? a : b);
    num soma = lista.reduce((a, b) => a + b);
    double media = soma / lista.length;
    num somaPares = lista.where((n) => n % 2 == 0).fold(0, (a, b) => a + b);
    num somaImpares = lista.where((n) => n % 2 != 0).fold(0, (a, b) => a + b);
    print("Crescente: $crescente");
    print("Decrescente: $decrescente");
    print("Maior: $maior | Menor: $menor");
    print("Soma: $soma | Média: ${media.toStringAsFixed(2)}");
    print("Soma Pares: $somaPares | Soma Ímpares: $somaImpares");
  }


  void analisarTexto(String texto) {
    String t = texto.toLowerCase();
    int vogais = RegExp(r'[aeiouáéíóúãõ]')
        .allMatches(t)
        .length;
    int letras = RegExp(r'[a-z]')
        .allMatches(t)
        .length;
    int palavras = texto
        .trim()
        .split(RegExp(r'\s+'))
        .length;

    print("Vogais: $vogais");
    print("Consoantes: ${letras - vogais}");
    print("Total de letras: $letras");
    print("Palavras: $palavras");
  }

  void tabuada(int x) {
    for (int i = 0; i <= 9; i++) {
      print('$x x $i = ${x * i}');
    }
  }

  void calcularFatorial(double n) {
    int num = n.toInt();
    int resultado = 1;

    for (int i = 1; i <= num; i++)
      resultado *= i;

    print('Fatorial de $num: $resultado');
  }

  double calcularRQ(double numero) {
    if (numero == 0 || numero == 1) return numero;

    double estimativa = numero / 2;
    double precisao = 0.000001;

    while ((estimativa * estimativa - numero).abs() > precisao) {
      estimativa = (estimativa + (numero / estimativa)) / 2;
    }
    return estimativa;
  }

  void calcularHipotenusa(double cat1, double cat2) {
    final a = (cat1 * cat1);
    final b = (cat2 * cat2);

    double hip = calcularRQ(a + b);

    print('Hipotenusa: $hip');
  }

  void bhaskaraSB(double a, double b, double c) {
    double delta = (b * b) - (4 * a * c);

    if (delta < 0) {
      print('Nao possui raiz real.');
    } else {
      double raizDelta = calcularRQ(delta);

      double x1 = (-b + raizDelta) / (2 * a);
      double x2 = (-b - raizDelta) / (2 * a);

      print('X1: $x1, X2: $x2');
    }
  }

  int calcularMDC(int a, int b) => b == 0 ? a : calcularMDC(b, a % b);

  void imprimirMMC(double a, double b) {
    int x = a.toInt();
    int y = b.toInt();
    int mmc = (x * y).abs() ~/ calcularMDC(x, y);
    print('MMC aproximado: $mmc');
  }

  void subtracao(double a, double b) {
    print('Resultado: ${(a - b).abs()}');
  }

  void numeroImpar(List<int> numeros) {
    print('Ímpares: ${numeros.where((n) => n % 2 != 0).toList()}');
  }

  void maiorMenor(double a, double b) {
    double maior = (a > b) ? a : b;
    double menor = (a > b) ? b : a;
    if (menor == 0) {
      print("Erro: Divisão por zero.");
    } else {
      print("Resultado: ${maior / menor}");
    }
  }