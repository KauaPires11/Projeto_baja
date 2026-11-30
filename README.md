# projeto_baja 

Sistema de Gestão, Documentação de trabalho passados e presente, controle de tarefas e transferência/desligamento de cargo

"**Integrantes do Grupo**"
* Integrante: Giovanni Gasparetto Ra:800136
* Integrante: Kauã Ferreira Pires Ra:823507
* Integrante: Kenji Asaeda Ra: 801092
____________________________________________
## Ambiente de Desenvolvimento
* **Sistema Operacional:** Windows 11
* **Base de Dados:** PostgreSQL (Versão 15.x)
* **Linguagem / Framework:** Python 3.10 / Streamlit
____________________________________________
## Passo a Passo do zero de como executar o programa


____________________________________________
### 1. Clonar o Repositório
Abra o terminal e execute os comandos abaixo para clonar o repositório e entrar na pasta do projeto:

``` bash
 git clone [https://github.com/KauaPires11/projeto_baja.git](https://github.com/KauaPires11/projeto_baja.git)
```

### 2. Configurar Base de Dados
* Certifique-se de que o PostgreSQL está instalado e em execução no seu computador.
* Crie uma base de dados vazia para o projeto:
CREATE DATABASE projeto_baja_db;

### 3. Instalar Dependência
instalar bibliotecas necessárias para o uso 

pip install -r requirements.txt

### 4. Iniciar Aplicação
inicie a interface gráfica

streamlit run app.py
