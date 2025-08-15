// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

contract Voting {
    struct Kandidat {
        string nama;
        uint jumlahSuara;
    }

    Kandidat public kandidat1;
    Kandidat public kandidat2;

    mapping(address => bool) public sudahMemilih;

    constructor() {
        kandidat1 = Kandidat("Calon A", 0);
        kandidat2 = Kandidat("Calon B", 0);
    }
    
    function vote(uint _idKandidat) public {
        require(!sudahMemilih[msg.sender], "Anda sudah memberikan suara.");

        require(_idKandidat == 1 || _idKandidat == 2, "Pilihan kandidat tidak valid.");

        if (_idKandidat == 1) {
            kandidat1.jumlahSuara++;
        } else {
            kandidat2.jumlahSuara++;
        }

        sudahMemilih[msg.sender] = true;
    }
}