// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {Test, console} from "forge-std/Test.sol";
import {Donasi} from "../../../src/donasi/Donasi.sol";

contract DonasiTest is Test {
    Donasi public donasi;
    address public pemilik;

    function setUp() public {
        donasi = new Donasi();
        pemilik = address(this);
    }

    function test_UserCanDonateSuccessfully() public {
        address donatur = address(0xABC);
        uint jumlahDonasi = 1 ether;
        
        // Cheat Code: Isi dompet donatur dengan 10 ETH agar dia bisa berdonasi
        vm.deal(donatur, 10 ether);

        vm.prank(donatur);
        donasi.donate{value: jumlahDonasi}();

        assertEq(address(donasi).balance, jumlahDonasi, "Saldo kontrak seharusnya 1 ether");
        assertEq(donasi.donasiDari(donatur), jumlahDonasi, "Catatan donasi seharusnya 1 ether");
    }

    function test_RevertIf_NonOwnerTriesToWithdraw() public {
        address donatur = address(0xABC);
        address penyerang = address(0xDEF);

        // Isi dompet donatur agar dia bisa berdonasi
        vm.deal(donatur, 1 ether);
        
        // Lakukan donasi agar kontrak ada saldonya
        vm.prank(donatur);
        donasi.donate{value: 1 ether}();
        
        // Harapkan revert dengan pesan yang benar
        vm.expectRevert("Anda bukan pemilik kontrak!");

        // Berpura-pura menjadi si penyerang (yang dompetnya kosong, tidak masalah)
        vm.prank(penyerang);
        donasi.withdraw();
    }
}