# VHDL-87 biblioteka osnovnih komponenti

Za svaku komponentu `ime.vhd` postoji testbenc `tb_ime.vhd` u istom folderu.
Fajlovi sa nastavkom `_str` su prosirene (strukturne) verzije, sastavljene od manjih komponenti.

## Simulacija (xrun)

Sve komande se pokrecu iz ovog foldera. Jedna komponenta:

    xrun -v200x 02_mux/mux4.vhd 02_mux/tb_mux4.vhd -top tb_mux4

Tacna komanda, sa svim potrebnim fajlovima, nalazi se na vrhu svakog testbenca.
Moze i preko spiska svih fajlova, menja se samo ime posle `-top`:

    xrun -v200x -f files.f -top tb_mux16_str

Za talasne oblike dodati `-gui -access +rwc`. Svi testovi odjednom: `sh run_all.sh`

Testbenc sam proverava rezultate. Ispravan rad: samo poruka `KRAJ TESTA`, bez poruke `GRESKA`.

## Sinteza (Genus) i Innovus

Primer za mux4_str (upisati svoju biblioteku celija):

    set_db library moja_biblioteka.lib
    set_db hdl_vhdl_read_version 1987
    read_hdl -language vhdl {02_mux/mux2.vhd 02_mux/mux4_str.vhd}
    elaborate mux4_str
    syn_generic
    syn_map
    syn_opt
    write_hdl > mux4_str_netlist.v

Citaju se samo fajlovi komponenti, bez `tb_` fajlova.
Innovus ne cita VHDL, vec Verilog netlistu koju napravi Genus (`write_hdl`).

## Pravila u kodu

- `rst` i `set` su aktivni na 1 i asinhroni (izuzetak je `dff_sr`, gde je reset sinhron)
- takt je na rastucu ivicu (izuzetak je `dff_neg`)
- u VHDL-87 nema operatora `xnor`, ni konstante u `port map`, pa se koriste signali `nula` i `jedan`
- u VHDL-87 izraz `r(2 downto 0) & x` daje pogresan opseg indeksa i puca u simulaciji,
  pa se pomeranje pise bit po bit ili kao `r(3 downto 1) <= r(2 downto 0); r(0) <= x;`
- upozorenje `NUMERIC_STD ... metavalue detected` u trenutku 0 ns je bezopasno (signali jos nemaju vrednost)

## Spisak komponenti

### 01_logicka_kola

| Komponenta | Opis |
|---|---|
| `logic_gates` | Osnovna logicka kola: AND, OR, NOT, NAND, NOR, XOR, XNOR |
| `tri_buf` | Trostaticki bafer: en=1 propusta ulaz, en=0 izlaz je u stanju visoke impedanse |

### 02_mux

| Komponenta | Opis |
|---|---|
| `mux2` | Multiplekser 2 na 1: s=0 bira a, s=1 bira b |
| `mux4` | Multiplekser 4 na 1 |
| `mux4_str` | Multiplekser 4 na 1 preko tri mux2 |
| `mux8` | Multiplekser 8 na 1 |
| `mux8_str` | Multiplekser 8 na 1 preko dva mux4 i jednog mux2 |
| `mux16` | Multiplekser 16 na 1 |
| `mux16_str` | Multiplekser 16 na 1 preko pet mux4 |
| `mux2_4bit` | Multiplekser 2 na 1 za 4-bitne podatke |
| `mux2_4bit_str` | 4-bitni multiplekser 2 na 1 preko cetiri mux2 |
| `mux4_4bit` | Multiplekser 4 na 1 za 4-bitne podatke |
| `mux4_4bit_str` | 4-bitni multiplekser 4 na 1 preko tri mux2_4bit |

### 03_demux

| Komponenta | Opis |
|---|---|
| `demux2` | Demultiplekser 1 na 2 |
| `demux4` | Demultiplekser 1 na 4 |
| `demux4_str` | Demultiplekser 1 na 4 preko tri demux2 |
| `demux8` | Demultiplekser 1 na 8 |
| `demux8_str` | Demultiplekser 1 na 8 preko jednog demux2 i dva demux4 |
| `demux16` | Demultiplekser 1 na 16 |
| `demux16_str` | Demultiplekser 1 na 16 preko pet demux4 |

### 04_dekoder

| Komponenta | Opis |
|---|---|
| `dec2to4` | Dekoder 2 na 4 sa dozvolom rada (en) |
| `dec3to8` | Dekoder 3 na 8 sa dozvolom rada (en) |
| `dec3to8_str` | Dekoder 3 na 8 preko dva dec2to4 |
| `dec4to16` | Dekoder 4 na 16 sa dozvolom rada (en) |
| `dec4to16_str` | Dekoder 4 na 16 preko pet dec2to4 |
| `bcd7seg` | BCD na 7 segmenata, seg = gfedcba, aktivna jedinica (zajednicka katoda) |

### 05_koder

| Komponenta | Opis |
|---|---|
| `enc4to2` | Koder 4 na 2 (tacno jedan ulaz sme biti 1) |
| `enc8to3` | Koder 8 na 3 (tacno jedan ulaz sme biti 1) |
| `enc8to3_str` | Koder 8 na 3 preko dva enc4to2 |
| `prienc4to2` | Prioritetni koder 4 na 2, najveci prioritet ima d(3), valid=1 kada postoji bar jedna jedinica |
| `prienc8to3` | Prioritetni koder 8 na 3, najveci prioritet ima d(7), valid=1 kada postoji bar jedna jedinica |
| `prienc8to3_str` | Prioritetni koder 8 na 3 preko dva prienc4to2 |

### 06_komparator

| Komponenta | Opis |
|---|---|
| `comp1` | Jednobitni komparator |
| `comp4` | 4-bitni komparator neoznacenih brojeva |
| `comp4_str` | 4-bitni komparator preko cetiri comp1 |
| `comp8` | 8-bitni komparator neoznacenih brojeva |
| `comp8_str` | 8-bitni komparator preko dva comp4 |

### 07_aritmetika

| Komponenta | Opis |
|---|---|
| `half_adder` | Polusabirac |
| `full_adder` | Potpuni sabirac |
| `full_adder_str` | Potpuni sabirac preko dva polusabiraca |
| `adder4` | 4-bitni sabirac sa ulaznim i izlaznim prenosom |
| `adder4_str` | 4-bitni sabirac preko cetiri potpuna sabiraca (ripple carry) |
| `adder4_cla` | 4-bitni sabirac sa ubrzanim prenosom (carry look-ahead) |
| `adder8` | 8-bitni sabirac sa ulaznim i izlaznim prenosom |
| `adder8_str` | 8-bitni sabirac preko dva adder4 |
| `half_subtractor` | Poluoduzimac: d = a - b, bout je pozajmica |
| `full_subtractor` | Potpuni oduzimac: d = a - b - bin, bout je pozajmica |
| `full_subtractor_str` | Potpuni oduzimac preko dva poluoduzimaca |
| `subtractor4` | 4-bitni oduzimac: d = a - b - bin, bout=1 kada je rezultat negativan |
| `subtractor4_str` | 4-bitni oduzimac preko cetiri potpuna oduzimaca |
| `addsub4` | 4-bitni sabirac/oduzimac: sub=0 sabira, sub=1 oduzima (cout=1 znaci da nema pozajmice) |
| `addsub4_str` | 4-bitni sabirac/oduzimac preko cetiri potpuna sabiraca i XOR kola |
| `bcd_adder` | Sabirac dve BCD cifre |
| `bcd_adder_str` | BCD sabirac preko dva adder4 |
| `mult4` | Mnozac 4x4 bita neoznacenih brojeva |
| `mult4_str` | Mnozac 4x4 preko tri adder4 (sabiranje parcijalnih proizvoda) |
| `alu4` | 4-bitna ALU: 000 a+b, 001 a-b, 010 AND, 011 OR, 100 XOR, 101 NOT a, 110 pomeraj ulevo, 111 pomeraj udesno |
| `alu4_str` | 4-bitna ALU preko addsub4 i tri 4-bitna multipleksera |
| `rol4` | 4-bitni kruzni pomerac ulevo za s mesta (barrel shifter) |
| `rol4_str` | 4-bitni kruzni pomerac ulevo preko osam mux2 |
| `parity4` | Generator parnosti za 4 bita: p=1 kada je broj jedinica neparan |
| `parity8` | Generator parnosti za 8 bita: p=1 kada je broj jedinica neparan |
| `parity8_str` | Generator parnosti za 8 bita preko dva parity4 |
| `bin2gray` | Pretvarac binarnog u Grejov kod, 4 bita |
| `gray2bin` | Pretvarac Grejovog u binarni kod, 4 bita |

### 08_flipflop

| Komponenta | Opis |
|---|---|
| `sr_latch` | SR lec: s postavlja, r resetuje (r ima prednost) |
| `d_latch` | D lec: transparentan dok je en=1, pamti dok je en=0 |
| `d_latch_str` | D lec preko jednog SR leca |
| `dff` | D flip-flop bez reseta, rastuca ivica |
| `dff_ms_str` | D flip-flop (master-slave) preko dva D leca |
| `dff_neg` | D flip-flop na opadajucu ivicu |
| `dff_ar` | D flip-flop sa asinhronim resetom |
| `dff_as` | D flip-flop sa asinhronim setom |
| `dff_sr` | D flip-flop sa sinhronim resetom |
| `dff_sr_str` | D flip-flop sa sinhronim resetom preko obicnog dff |
| `dff_en` | D flip-flop sa dozvolom upisa i asinhronim resetom |
| `dff_en_str` | D flip-flop sa dozvolom upisa preko mux2 i dff_ar |
| `tff` | T flip-flop sa asinhronim resetom: t=1 menja stanje, t=0 pamti |
| `tff_str` | T flip-flop preko dff_ar i XOR kola |
| `jkff` | JK flip-flop sa asinhronim resetom: 00 pamti, 01 reset, 10 set, 11 promena |
| `jkff_str` | JK flip-flop preko dff_ar i logickih kola |
| `srff` | SR flip-flop sa asinhronim resetom: 00 pamti, 01 reset, 10 set (11 nije dozvoljeno, ovde daje 0) |
| `srff_str` | SR flip-flop preko dff_ar i logickih kola |

### 09_registri

| Komponenta | Opis |
|---|---|
| `reg4` | 4-bitni registar sa paralelnim upisom (PIPO), en je dozvola upisa |
| `reg4_str` | 4-bitni registar preko cetiri dff_en |
| `reg8` | 8-bitni registar sa paralelnim upisom, en je dozvola upisa |
| `reg8_str` | 8-bitni registar preko dva reg4 |
| `siso4` | 4-bitni pomeracki registar, serijski ulaz i serijski izlaz (SISO) |
| `siso4_str` | SISO registar preko cetiri dff_ar |
| `sipo4` | 4-bitni pomeracki registar, serijski ulaz i paralelni izlaz (SIPO) |
| `sipo4_str` | SIPO registar preko cetiri dff_ar |
| `piso4` | 4-bitni pomeracki registar, paralelni ulaz i serijski izlaz (PISO), prvo izlazi d(3) |
| `piso4_str` | PISO registar preko cetiri mux2 i cetiri dff_ar |
| `univ_shift4` | Univerzalni pomeracki registar: 00 pamti, 01 pomera udesno, 10 pomera ulevo, 11 paralelni upis |
| `univ_shift4_str` | Univerzalni pomeracki registar preko cetiri mux4 i cetiri dff_ar |
| `lfsr4` | 4-bitni LFSR, polinom x^4 + x^3 + 1, perioda 15, reset na 0001 |
| `lfsr4_str` | 4-bitni LFSR preko D flip-flopova i XOR kola |

### 10_brojaci

| Komponenta | Opis |
|---|---|
| `cnt4_up` | 4-bitni brojac navise, cout=1 kada je q=15 i en=1 |
| `cnt4_up_str` | 4-bitni sinhroni brojac navise preko cetiri T flip-flopa |
| `cnt4_ripple_str` | 4-bitni asinhroni (ripple) brojac navise preko cetiri T flip-flopa |
| `cnt4_down` | 4-bitni brojac nanize |
| `cnt4_down_str` | 4-bitni sinhroni brojac nanize preko cetiri T flip-flopa |
| `cnt4_updown` | 4-bitni obostrani brojac: up=1 broji navise, up=0 nanize |
| `cnt4_updown_str` | 4-bitni obostrani brojac preko cetiri T flip-flopa |
| `cnt4_load` | 4-bitni brojac navise sa paralelnim upisom (load ima prednost nad en) |
| `cnt4_load_str` | Brojac sa paralelnim upisom preko adder4, mux2_4bit i reg4 |
| `cnt8_up` | 8-bitni brojac navise, cout=1 kada je q=255 i en=1 |
| `cnt8_up_str` | 8-bitni brojac navise preko dva cnt4_up |
| `cnt_mod6` | Brojac po modulu 6 (0 do 5), cout=1 kada je q=5 i en=1 |
| `cnt_mod10` | Dekadni (BCD) brojac (0 do 9), cout=1 kada je q=9 i en=1 |
| `cnt_mod10_str` | Dekadni brojac preko cnt4_load (posle 9 upisuje 0) |
| `cnt_00_99_str` | Dvocifreni BCD brojac 00 do 99 preko dva cnt_mod10 |
| `cnt_00_59_str` | Dvocifreni brojac 00 do 59 (sekunde, minuti) preko cnt_mod10 i cnt_mod6 |
| `cnt4_ring` | 4-bitni kruzni (ring) brojac: 0001, 0010, 0100, 1000 |
| `cnt4_ring_str` | Kruzni brojac preko cetiri D flip-flopa |
| `cnt4_johnson` | 4-bitni Dzonsonov brojac, 8 stanja |
| `cnt4_johnson_str` | Dzonsonov brojac preko cetiri dff_ar |
| `cnt4_gray` | 4-bitni brojac u Grejovom kodu |
| `cnt4_gray_str` | Brojac u Grejovom kodu preko cnt4_up i bin2gray |
| `clk_div` | Delitelj takta sa 2, 4, 8 i 16 |
| `clk_div_str` | Delitelj takta preko brojaca cnt4_up |

### 11_memorija

| Komponenta | Opis |
|---|---|
| `rom16x4` | ROM 16x4, kombinaciono citanje (sadrzaj: kvadrat adrese po modulu 16) |
| `ram16x4` | RAM 16x4, sinhroni upis i sinhrono citanje |
| `ram32x4` | RAM 32x4, sinhroni upis i sinhrono citanje |
| `ram32x4_str` | RAM 32x4 preko dva ram16x4 |
| `regfile4x4` | Registarski fajl 4x4: sinhroni upis, kombinaciono citanje |
| `regfile4x4_str` | Registarski fajl 4x4 preko dec2to4, cetiri reg4 i mux4_4bit |

### 12_automati

| Komponenta | Opis |
|---|---|
| `fsm_moore_101` | Murov automat, detektor niza 101 sa preklapanjem |
| `fsm_mealy_101` | Milijev automat, detektor niza 101 sa preklapanjem |
| `edge_det` | Detektor rastuce ivice: y traje jedan takt posle promene ulaza sa 0 na 1 |
| `edge_det_str` | Detektor rastuce ivice preko dva dff_ar |
