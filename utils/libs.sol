// SPDX-License-Identifier: GPL
pragma solidity >=0.4.0 <0.9.0;

library Entidades {
    struct Evento{
        string nome;
        uint data;
        uint cargaHoraria;
    }
    struct Certificado{
        string nome_aluno;
        string matricula;
        bytes32 evento_id;
    }
    struct Aluno{
        string nome;
        string matricula;
        string email;
    }
}