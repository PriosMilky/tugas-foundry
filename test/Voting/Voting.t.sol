// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {Test, console} from "forge-std/Test.sol";
import {Voting} from "../../src/voting/Voting.sol";

contract VotingTest is Test {
    Voting public voting;

    function setUp() public {
        voting = new Voting();
    }

    function testVoteSuccessfully() public {
        voting.vote(1);

        // Kita tidak butuh variabel nama, jadi kita biarkan kosong untuk kode yang lebih bersih
        (, uint jumlahSuara) = voting.kandidat1();
        assertEq(jumlahSuara, 1, "Suara kandidat 1 seharusnya 1");
        
        assertTrue(voting.sudahMemilih(address(this)), "Pemilih seharusnya ditandai sudah memilih");
    }

    // Nama fungsi diubah sesuai aturan baru, tidak lagi memakai 'testFail'
    function test_RevertIf_VoteTwice() public {
        // Lakukan vote pertama
        voting.vote(1);

        // Harapkan vote kedua gagal dengan pesan ini
        vm.expectRevert("Anda sudah memberikan suara.");
        
        // Coba vote kedua
        voting.vote(1);
    }
}