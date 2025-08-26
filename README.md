[![Review Assignment Due Date](https://classroom.github.com/assets/deadline-readme-button-22041afd0340ce965d47ae6ef1cefeee28c7c493a6346c4f15d667ab976d596c.svg)](https://classroom.github.com/a/b3SS3flP)
[![Open in Visual Studio Code](https://classroom.github.com/assets/open-in-vscode-2e0aaae1b6195c2367325f4f02e2d04e9abb55f0b24a779b69b11b9e10269abc.svg)](https://classroom.github.com/online_ide?assignment_repo_id=20141352&assignment_repo_type=AssignmentRepo)
# Exercio Solidity: Marketplace de Certificados Acadêmicos

Para fixar os conceitos de criação de Smart Contracts e Solidity, vocês um sistema de gestão de certificados emitidos nos Eventos Acadêmicos do CC@UFCG - e.g,. SACC, OpenDev, ...

O curso precisa modernizar/criar o sistema de emissão de certificados para eventos acadêmicos. Atualmente, os certificados são emitidos em papel ou PDF, facilitando falsificações e dificultando a verificação de autenticidade. Sua missão é criar uma solução blockchain que garanta a imutabilidade e transparência desses registros.

Vocês deverão desenvolver dois contratos inteligentes que trabalham em conjunto: 
1. **Contrato de registro de eventos**: Responsável por armazenar informações sobre eventos acadêmicos (palestras, workshops, seminários), como nome, data e carga horária.
  
2. **Contrato de registro de certificados**: Permite emitir certificados para os alunos, associando cada certificado a um evento específico, incluindo nome do aluno, matrícula e data de emissão.


## Sugestão de implementação

```mermaid
classDiagram
    class RegistroEventos {
        +struct Evento
        +mapping(tipo => Evento) eventos
        +event EventoRegistrado
        +function registrarEvento(string _nome, uint256 _data, uint256 _cargaHoraria)
        +function obterEvento(tipo _id) return (Evento)
    }

    class RegistroCertificados {
        +struct Certificado
        +mapping(uint256 => Certificado) certificados
        +uint256 totalCertificados
        +RegistroEventos registroEventos
        +event CertificadoEmitido
        +function emitirCertificado(string _nomeAluno, string _matricula, uint256 _idEvento)
        +function obterCertificado(uint256 _id) return (Certificado)
    }

    RegistroEventos "1" -- "0..*" RegistroCertificados : "emite"
```

O sistema deve **permitir que diferentes organizadores cadastrem eventos e emitam certificados**, implementando um controle de acesso adequado através de modificadores.


## Instruções de Desenvolvimento

Utilizem o Remix IDE para todo o desenvolvimento e testes. Aproveitem os recursos de debug e os simuladores de contas do Remix para testar diferentes cenários de uso. Lembrem-se de verificar se os eventos estão sendo emitidos corretamente e se as restrições de acesso estão funcionando como esperado.

Durante o desenvolvimento, testem situações como: tentativa de emissão de certificado para um evento inexistente, acesso por usuários não autorizados, e verificação de dados já registrados. Esses testes demonstrarão a robustez da sua solução.

Notas

1. **Registrar Eventos**: Implementar funções que permitam o registro de eventos na blockchain, garantindo que cada evento tenha um nome, data e carga horária.

1. **Emitir e Consultasr certificados**: Implementar uma função que emita certificados para alunos, garantindo que cada certificado esteja associado a um evento existente.

1. **Controle de acesso**: Utilizar modificadores para permitir que várias contas, como administradores ou organizadores de eventos, possam registrar eventos e emitir certificados.

1. **Utilizem hashing** : Para ter 10 os alunos devem utilizar um algoritmo de hash no lugar da estragia utilizada nos [codigos exemplos](https://github.com/ccufcg/dlt/tree/main/unidade_03/na10a)

## Entregas

Os alunos devem entregar:

1. **Vídeo Demonstrativo**: Um vídeo com no máximo 2 minutos mostrando o funcionamento dos contratos. O vídeo deve incluir:
   - A interface do Remix IDE.
   - Passos para registrar um evento.
   - Passos para emitir e consultar um certificado.
   - A visualização dos detalhes de um certificado.

2. **Link do Repositório**: Publicar o código fonte dos contratos em um repositório público no GitHub ou similar.
