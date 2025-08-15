// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

contract Donasi {
    // Mencatat total donasi dari setiap alamat
    mapping(address => uint) public donasiDari;

    // Menyimpan alamat pemilik kontrak
    address public pemilik;

    // Berjalan sekali saat deploy, mengatur siapa pemiliknya
    constructor() {
        pemilik = msg.sender;
    }

    // Fungsi untuk siapa saja berdonasi.
    // Ditandai 'payable' agar bisa menerima ETH.
    function donate() public payable {
        // Mencatat donasi:
        // Ambil jumlah donasi sebelumnya dari alamat ini, tambahkan dengan donasi baru (msg.value)
        donasiDari[msg.sender] += msg.value;
    }

    // Fungsi untuk menarik semua dana dari kontrak
    function withdraw() public {
        // Satpam: Memastikan HANYA PEMILIK yang bisa menjalankan fungsi ini
        require(msg.sender == pemilik, "Anda bukan pemilik kontrak!");

        // Mengirim semua saldo kontrak ke alamat pemilik
        (bool sukses, ) = pemilik.call{value: address(this).balance}("");
        require(sukses, "Gagal mengirim ETH");
    }

    // Fungsi bantuan untuk melihat total saldo kontrak
    function getBalance() public view returns (uint) {
        return address(this).balance;
    }
}