# 🚶 Caminhadas × Calorias

Aplicativo desenvolvido em **Flutter** para registrar caminhadas, calcular as calorias gastas e manter um histórico das atividades realizadas.

O projeto foi desenvolvido com uma estrutura organizada seguindo o padrão **MVC (Model-View-Controller)**, utilizando armazenamento local para manter os dados das caminhadas.

---

##  Objetivo do projeto

O aplicativo tem como objetivo permitir que o usuário registre suas caminhadas e acompanhe informações como:

* Distância percorrida;
* Peso utilizado no cálculo;
* Calorias gastas;
* Horário de partida e chegada;
* Histórico das caminhadas realizadas.

A aplicação busca apresentar essas informações de forma simples, organizada e fácil de utilizar.

---

## ⚙️ Funcionalidades

### 🏃 Registro de caminhadas

O usuário pode cadastrar uma nova caminhada informando:

* Horário de partida;
* Horário de chegada;
* Distância percorrida em quilômetros;
* Peso atual em quilogramas.

### 🔥 Cálculo de calorias

As calorias gastas são estimadas utilizando a fórmula:

**Calorias = 0,7 × peso × distância**

Exemplo:

> Uma pessoa com 60 kg que percorreu 5 km teria uma estimativa de 210 calorias.

### 📋 Histórico

O aplicativo apresenta uma lista com as caminhadas registradas, permitindo consultar as atividades anteriores.

### ✏️ Edição

É possível editar informações de uma caminhada já cadastrada.

### 🗑️ Exclusão

O usuário pode excluir uma caminhada do histórico.

### 💾 Armazenamento local

Os dados são armazenados localmente no dispositivo em um arquivo:

`caminhadas.csv`

Para isso, o projeto utiliza o pacote **path_provider**.

---

## 🎨 Interface

O aplicativo possui suporte para:

* Tema claro;
* Tema escuro;
* Cores personalizadas;
* Cards para apresentação das caminhadas;
* Ícones;
* Botões de ação;
* Tela inicial (Splash Screen).

A interface utiliza `ThemeData.light().copyWith()` e `ThemeData.dark().copyWith()` para personalização dos temas.

---

## 🏗️ Estrutura do projeto

O projeto utiliza uma organização baseada no padrão **MVC**:

```text
lib/
│
├── main.dart
│
├── models/
│   └── caminhada.dart
│
├── controllers/
│   └── caminhada_controller.dart
│
├── views/
│   ├── splash.dart
│   └── home.dart
│
└── root/
    └── file.dart
```

## 📱 Tela inicial

Ao iniciar o aplicativo, o usuário visualiza uma tela de Splash contendo o ícone do aplicativo e a opção de entrar na aplicação.

---

## 📌 Conceitos utilizados

Durante o desenvolvimento foram aplicados conceitos importantes de programação e desenvolvimento mobile:

* Programação orientada a objetos;
* Classes e objetos;
* Modelagem de dados;
* Separação de responsabilidades;
* Arquitetura MVC;
* Manipulação de arquivos;
* Persistência local;
* Programação assíncrona;
* Interfaces gráficas;
* Gerenciamento de estado;
* Temas claro e escuro.

---

## 🚀 Como executar o projeto

### 1. Instalar o Flutter

Tenha o Flutter instalado e configurado no computador.

### 2. Clonar o projeto

```bash
git clone <url-do-repositorio>
```

### 3. Entrar na pasta

```bash
cd nome-do-projeto
```

### 4. Instalar as dependências

```bash
flutter pub get
```

### 5. Executar

```bash
flutter run
```

Para executar especificamente no Windows:

```bash
flutter run -d windows
```

---

## 📦 Dependências

A principal dependência utilizada para o armazenamento local é:

```yaml
dependencies:
  flutter:
    sdk: flutter

  path_provider: ^2.1.5
```

---

## 👩‍💻 Projeto

**Caminhadas × Calorias**

Projeto desenvolvido utilizando Flutter e Dart, com foco no registro de atividades físicas, armazenamento local e cálculo estimado de calorias gastas.
