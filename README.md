# MyApp -- Java puro com Makefile + libs externas

Este projeto demonstra como **compilar, empacotar e executar uma
aplicação Java sem Maven ou Gradle**, utilizando apenas:

* `javac`
* `jar`
* `make`

O objetivo é manter o processo **simples, transparente e próximo do
baixo nível**, ideal para estudos, projetos pequenos ou integração com
C/JNI.

---

## 📁 Estrutura do Projeto

```
myapp/
├── src/
│   ├── main/java/
│   │   └── br/com/consoletech/
│   │       └── Main.java
│   └── test/java/
│       └── br/com/consoletech/
│           └── MainTest.java
├── lib/
│   └── exemplo.jar          # JARs externos usados pelo projeto
├── target/
│   ├── classes/
│   ├── test-classes/
│   ├── app.jar
│   └── manifest.txt
├── Makefile
└── README.md
```

---

## ☕ Pré-requisitos

* Java JDK 8 ou superior (recomendado Java 17+)
* GNU Make
* macOS ou Linux

Verifique se o Java está instalado:

```bash
java --version
javac --version
```

---

## ⚙️ Compilação

Para compilar o projeto:

```bash
make
```

O processo irá:

1. Compilar os arquivos `.java` do projeto
2. Compilar arquivos de teste (opcional)
3. Gerar os `.class` em `target/classes`
4. Criar o `manifest.txt`
5. Empacotar tudo em `target/app.jar`

> 🔹 Todos os `.jar` dentro da pasta `libs/` são automaticamente incluídos
> no classpath durante a compilação e execução.

---

## ▶️ Executando a aplicação

### Via JAR (recomendado)

```bash
make run
```

Ou manualmente (incluindo libs externas):

```bash
java -cp "target/classes:lib/*" br.com.consoletech.Main
```

### Via classes compiladas

```bash
java -cp "target/classes:lib/*" br.com.consoletech.Main
```

> 💡 No Windows, substitua `:` por `;` no classpath:
> `"target/classes;lib/*"`

---

## 🧪 Executando testes

Os testes ficam em `src/test/java`:

```bash
make test
```

Isso compila os testes e executa a classe de teste principal, incluindo os jars de `lib/`.

---

## 🧹 Limpeza

```bash
make clean
```

---

## 🛠️ Por que usar Makefile?

* Controle total do build
* Sem abstrações ocultas
* Inclui suporte a libs externas via pasta `libs/`
* Ideal para estudos e integração com C/JNI
* Fácil migração futura para Maven ou Gradle

---

## 📄 Licença

Projeto livre para estudo e uso pessoal.
