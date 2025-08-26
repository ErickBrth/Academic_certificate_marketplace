// SPDX-License-Identifier: GPL
pragma solidity ^0.8.0;

import "../utils/libs.sol";

contract AcadProof {
    // --- Controle de Acesso ---
    address public owner;
    mapping(address => bool) public admins;
    mapping(address => bool) public organizadores;

    modifier onlyOwner() {
        require(msg.sender == owner, "Apenas o owner pode executar");
        _;
    }

    modifier onlyAdmin() {
        require(admins[msg.sender] || msg.sender == owner, "Apenas admin ou owner pode executar");
        _;
    }

    modifier onlyOrganizador() {
        require(organizadores[msg.sender] || admins[msg.sender] || msg.sender == owner,
            "Apenas organizadores/admins/owner podem executar");
        _;
    }

     // --- Gestão de roles ---
    event AdminAdicionado(address admin);
    event OrganizadorAdicionado(address organizador);

    function adicionarAdmin(address _admin) public onlyOwner {
        admins[_admin] = true;
        emit AdminAdicionado(_admin);
    }

    function adicionarOrganizador(address _org) public onlyAdmin {
        organizadores[_org] = true;
        emit OrganizadorAdicionado(_org);
    }

    function removerAdmin(address _admin) public onlyOwner {
        admins[_admin] = false;
    }

    function removerOrganizador(address _org) public onlyAdmin {
        organizadores[_org] = false;
    }



    constructor() {
        owner = msg.sender;
        admins[msg.sender] = true; // Owner comeca como admin
    }

    // --- Evento ---

    mapping(bytes32 => Entidades.Evento) public eventos;

    function containsEvento(bytes32 id) public view returns (bool) {
        return (bytes(eventos[id].nome).length != 0);
    }

    event eventoRegistrado(bytes32 id, string nome, uint data,uint cargaHoraria);

    function registrarEvento(string memory _nome,uint _data,uint _cargaHoraria) 
        public onlyOrganizador returns (bytes32) {
        require(bytes(_nome).length > 0, "Nome invalido");
        require(_cargaHoraria > 0, "Carga horaria invalida");

        bytes32 id = keccak256(abi.encodePacked(_nome, _data, _cargaHoraria, block.timestamp, msg.sender));
        require(!containsEvento(id), "Evento ja registrado");

        eventos[id] = Entidades.Evento(_nome,_data,_cargaHoraria);

        emit eventoRegistrado(id, _nome, _data, _cargaHoraria);
        return id;
    }

    function obterEvento(bytes32 id) public view returns (Entidades.Evento memory evento) {
        require(containsEvento(id), "Evento nao encontrado");
        evento = eventos[id];
    }

    //Certificado

       mapping (bytes32 => Entidades.Certificado) public certificados;

    function containsCertificado(bytes32 id) public view returns (bool){
        return (bytes(certificados[id].matricula).length != 0);
    }

    event certificadoRegistrado(bytes32 id, string nome_aluno, string matricula, bytes32 evento_id);

    function registrarCertificado(string memory _nome_aluno, string memory _matricula, bytes32 _evento_id) 
        public onlyOrganizador returns (bytes32) {
        require(containsEvento(_evento_id), "Evento Nao Registrado");
        require(bytes(_nome_aluno).length > 0, "Nome Aluno invalido");
        require(bytes(_matricula).length > 0, "Matricula Invalida");

        bytes32 id = keccak256(abi.encodePacked(_nome_aluno, _matricula, _evento_id, block.timestamp, msg.sender));
        require(!containsCertificado(id), "Certificado ja registrado");

        certificados[id] = Entidades.Certificado(_nome_aluno, _matricula, _evento_id);

        emit certificadoRegistrado(id, _nome_aluno, _matricula, _evento_id);
        return id;
    }

    function obterCertificado(bytes32 id) public view returns (Entidades.Certificado memory certificado) {
        require(containsCertificado(id), "Certificado nao encontrado");
        certificado = certificados[id];
    }

}