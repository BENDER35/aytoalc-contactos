# Gida didaktikoa — aytoalc Contactos

Gida honek, urratsez urrats eta programazio-ezagutza aurrekorik gabe, nola
instalatu, erabili, eguneratu eta konpilatu azaltzen du **aytoalc
Contactos**, aytoalcko Udaleko kontaktuak eta erreferentziazko pertsonak
bilatzeko tresna.

> Lotutako dokumentazioa: [README euskaraz](README.eu.md) ·
> [Español](../README.md) · [English](README.en.md) ·
> [Asturianu/Bable](README.ast.md)

---

## 1. Zertarako balio du?

Demagun Herritarrentzako Arreta Zerbitzura (HAZ/SAC) deitu nahi duzula baina ez
duzula ordutegia gogoratzen, edo Kulturako zinegotziari idatzi nahi diozula eta
ez duzula haren posta elektronikoa ezagutzen. aytoalc Contactosekin komando
batekin nahikoa da:

```bash
aytoalc search sac
aytoalc people --party PSOE
```

Tresnak berehala erantzuten du, nabigatzailea ireki gabe eta interneteko
konexiorik gabe, datu ofizialak programaren barruan gordeta daudelako.

### Norentzat da?

- **Herritarrak**: telefonoak, posta elektronikoak, helbideak eta ordutegiak
  aurkitzeko.
- **Elkarteak eta taldeak**: udal sailekin harremanetan jartzeko.
- **Kazetariak**: karguak eta iturri ofizialak egiaztatzeko.
- **Enpresak**: lizentzia, enplegu edo kontsumo sailak aurkitzeko.
- **Udal langileak eta irakasleak**: adibide eta kontsulta material gisa.

### Zer dauka?

| Blokea | Kopurua | Adibidea |
|---|---|---|
| Udal kontaktuak | 82 | HAZ, Tokiko Polizia, Emakumearen Etxea, OMIC |
| Zinegotziak (2023–2027) | 27 | Alkatea, zinegotzigintzak, bozeramaileak |
| Iturri ofizialak | 38 | `aytoalc.org` orriak |

---

## 2. Nola dago eraikita

Proiektuak bi inplementazio independente ditu, emaitza bera ematen dutenak:

```
                 ┌─────────────────────────┐
                 │   data/*.csv (ofiziala) │
                 └────────────┬────────────┘
                              │ konpilatzean txertatuak
              ┌───────────────┴───────────────┐
              │                               │
    ┌─────────▼─────────┐          ┌──────────▼──────────┐
    │  .NET 10 (Windows)│          │  Java 17 (Linux)    │
    │ aytoalcContactos│         │ aytoalcContactos │
    │      .exe         │          │       .jar          │
    └───────────────────┘          └─────────────────────┘
```

- **Datuak** hiru CSV fitxategi dira: `contacts.csv`, `people.csv` eta
  `sources.csv`.
- **Windows** bertsioa .NET 10ekin konpilatzen da `.exe` burujabe bakarrean:
  ez da ezer instalatu behar.
- **Linux/macOS** bertsioa Java 17rekin konpilatzen da eta `.jar` exekutagarri
  gisa paketatzen da.
- Konpilatzean CSVak binarioan **txertatzen** dira. Hori dela eta, lineaz kanpo
  eta kanpoko fitxategirik gabe funtzionatzen du.

---

## 3. Windowsen instalatzea

1. Deskargatu azken bertsioaren ZIPa eta deskonprimitu.
2. Ireki `windows` karpeta.
3. Egin klik eskuineko botoiarekin eremu huts batean eta aukeratu **Ireki
   Terminalean** (edo **Ireki PowerShell leihoa hemen**).
4. Egiaztatu funtzionatzen duela:

```bat
aytoalcContactos.exe --help
```

Komandoen zerrenda ikusi beharko zenuke. Azenetuen ordez karaktere arraroak
agertzen badira, exekutatu aurretik:

```bat
chcp 65001
```

> **Aholkua:** `aytoalcContactos.exe` edozein karpetara edo USB memoriara
> ere kopia dezakezu. Fitxategi bakarra eta autosufizientea da.

---

## 4. Linux edo macOSen instalatzea

1. Egiaztatu Java 17 edo berriagoa duzula:

```bash
java -version
```

Ez baduzu:

```bash
# Debian / Ubuntu
sudo apt install openjdk-17-jre

# Fedora
sudo dnf install java-17-openjdk

# macOS Homebrew-rekin
brew install openjdk@17
```

2. Sartu `linux` karpetan eta eman baimena abiarazleari:

```bash
chmod +x aytoalc
```

3. Probatu:

```bash
./aytoalc --help
```

JARa zuzenean ere exekuta dezakezu:

```bash
java -jar aytoalcContactos.jar --help
```

---

## 5. Lehen urratsak

### 5.1 Laguntza ikustea

```bash
aytoalc --help
```

Laguntza lau hizkuntzatan dago erabilgarri:

```bash
aytoalc --help --lang es
aytoalc --help --lang en
aytoalc --help --lang eu
aytoalc --help --lang ast
```

### 5.2 Bilatzea

Bilaketak **eremu guztiak** zeharkatzen ditu (izena, kategoria, barrutia,
helbidea, telefonoak, posta elektronikoak, ordutegia, arduraduna eta
deskribapena):

```bash
aytoalc search sac
aytoalc search cultura
aytoalc search "bienestar social"
```

Hitz bat baino gehiago konbina ditzakezu: **denak** dituzten kontaktuak
erakusten dira.

```bash
aytoalc search cultura norte
```

### 5.3 Zerrendatzea eta iragaztea

```bash
aytoalc list
aytoalc list --category Seguridad
aytoalc list --district Urbanizaciones
aytoalc list --category Cultura --district Norte
```

### 5.4 Fitxa osoa ikustea

Kontaktu bakoitzak identifikatzaile bat (`id`) du lehen zutabean:

```bash
aytoalc show policia-central
aytoalc show casa-mujer
```

### 5.5 Korporazioko pertsonak

```bash
aytoalc people
aytoalc people --party PSOE
aytoalc people --area Personas
aytoalc person rocio-garcia
```

### 5.6 Iturriak eta estatistikak

```bash
aytoalc sources
aytoalc stats
```

### 5.7 Iturriak sarean egiaztatzea

Internet baduzu, komando honek URL ofizial bakoitza bisitatzen du eta bat
erantzuteari utzi badio ohartarazten du:

```bash
aytoalc check-sources
```

> Segundo batzuk iraun ditzake: 38 orri egiaztatzen ditu 4 eskaera paralelorekin.

---

## 6. Bilaketak azentuak bereizten ez ditu

Oso erabilgarria da azkar idaztean:

```bash
aytoalc search malaga     # "Málaga" aurkitzen du
aytoalc search atencion   # "Atención" aurkitzen du
aytoalc search policia    # "Policía" aurkitzen du
```

Maiuskulekin eta minuskulekin berdin funtzionatzen du. Probatu:

```bash
aytoalc search MÁLAGA
aytoalc search mAlAgA
```

Hiru komandoek emaitza bera ematen dute.

---

## 7. Irteera-formatak

### Taula (lehenetsia)

Kontsolako irakurketarako pentsatua. Zutabe funtsezkoenak soilik erakusten ditu.

### JSON

Programatzeko edo beste aplikazio batean integratzeko egokia:

```bash
aytoalc search sac --json
aytoalc people --party PSOE --json
aytoalc stats --json
```

Adibidea `jq`-rekin izenak soilik gordetzeko:

```bash
aytoalc list --json | jq -r '.[].name'
```

### CSV

Excel edo LibreOfficerako ezin hobea:

```bash
aytoalc list --csv > contactos.csv
aytoalc list --category Seguridad --csv > seguridad.csv
```

Excelen: **Datuak → Datuak lortu → Testutik/CSVtik** eta aukeratu UTF-8
azentuak ondo ikusteko.

---

## 8. Emaitzak mugatzea

```bash
aytoalc list --limit 5
aytoalc search cultura --limit 3
```

Oso erabilgarria scriptetan edo begirada azkar bat nahi duzunean.

---

## 9. Datu eguneratuak erabiltzea berriz konpilatu gabe

Datuak txertatuta daude, baina kanpoko CSVekin ordezkatu ditzakezu
`--data-dir` erabiliz:

```bash
aytoalc list --data-dir ./data
```

Karpeta horretan hiru fitxategiak egon behar dute, izen eta zutabe berberekin:

- `contacts.csv`
- `people.csv`
- `sources.csv`

Horrela telefono bat zuzendu edo kontaktu bat gehitu dezakezu kodea ukitu gabe.

---

## 10. Iturburutik konpilatzea

### Baldintzak

- .NET SDK 10 (Windowserako)
- JDK 17 edo berriagoa (Javarako)
- `zip` (argitalpen paketerako)

### Dena konpilatzea

```bash
./scripts/build.sh
```

Scriptak hiru gauza egiten ditu:

1. Java konpilatzen du eta `dist/linux/aytoalcContactos.jar` sortzen du.
2. Windows bertsio burujabea `dist/windows/` karpetan argitaratzen du.
3. .NET tokiko probetarako konpilatzen du `dist/dotnet-local/` karpetan.

### Probak exekutatzea

```bash
./scripts/test.sh
```

Multzoak bi inplementazioak alderatzen ditu eta bilaketak, iragazkiak,
azentuak, hizkuntzak, JSON, CSV eta errore-kodeak egiaztatzen ditu.
`0 fallidas` (0 huts) mezuekin amaitu behar du.

### Argitalpen ZIPa sortzea

```bash
./scripts/package.sh
```

`dist/release/aytoalc-contactos-v1.0.0.zip` sortzen du Windows eta Linux
bertsioekin, datuekin, dokumentazioarekin eta SHA-256 checksumekin.

---

## 11. Datu ofizialak eguneratzea

1. Ireki zerbitzuaren orri ofiziala `aytoalc.org`-en.
2. Bilatu telefonoa, posta elektronikoa edo arduraduna.
3. Editatu dagokion CSVa `data/` karpetan.
4. Eguneratu `source` zutabea URL zehatzarekin.
5. Konpilatu berriro eta exekutatu probak.

> **Garrantzitsua:** errespetatu jatorrizko maiuskulak eta azentuak; bilaketak
> dagoeneko normalizatzen ditu. Eremu batek koma badu, jarri komatxo
> bikoitzen artean (`"..."`).

---

## 12. Argitalpena eta GitHub ↔ GitLab ispilua

Proiektua GitHub-en argitaratzen da eta GitLab-en islatzen da:

- GitHub: `BENDER35/aytoalc-contact-finder`
- GitLab: `BENDER_5000/aytoalc-contact-finder`

### Ispilu automatikoa (GitHub → GitLab)

`master` adarrera egindako push bakoitzak `.github/workflows/mirror.yml`
abiarazten du, eta honek kodea GitLab-era bidaltzen du `GITLAB_TOKEN` sekretua
erabiliz.

### Eskuzko ispilu bidirekzionala

```bash
./scripts/mirror-sync.sh
```

Scriptak bi urruneko biltegiak deskargatzen ditu, falta diren aldaketak
integratzen ditu eta bietara argitaratzen du. Gatazka badago, gelditu eta eskuz
ebazteko eskatzen du.

---

## 13. Arazoak konpontzea

| Sintoma | Ziur asko arrazoia | Konponbidea |
|---|---|---|
| `java: command not found` | Ez dago JRErik instalatuta | Instalatu OpenJDK 17+ |
| `Permission denied` Linuxen | Exekuzio-baimena falta da | `chmod +x aytoalc` |
| Azentu arraroak Windowsen | Kontsola UTF-8 gabe | `chcp 65001` |
| `No se han encontrado resultados` | Terminoa ez da existitzen | Saiatu beste hitz bat edo `list` |
| `check-sources` huts egiten du | Internetik ez edo webgunea erorita | Egiaztatu konexioa edo URLa |
| JSON baliogabea CSVa editatu ondoren | Komatxoak gaizki itxita | Berrikusi CSVa eta konpilatu berriro |

---

## 14. Hiztegia

- **HAZ/SAC**: Herritarrentzako Arreta Zerbitzua.
- **OMIC**: Kontsumitzaileari Informazio emateko Udal Bulegoa.
- **SAV**: Biktimari Laguntzeko Zerbitzua.
- **CSV**: komez bereizitako balioak dituen testu-fitxategia.
- **JSON**: programazioan oso erabilia den datu-formatua.
- **JAR**: Java pakete exekutagarria.
- **Burujabea**: funtzionatzeko beste ezer instalatu behar ez duena.

---

## 15. Proposatutako ariketak

1. Aurkitu Emakumearen Etxearen telefonoa.
2. Zenbat zinegotzi ditu PSOEk? Aurkitu.
3. Esportatu Segurtasuneko kontaktu guztiak CSVra eta ireki Excelen.
4. Bilatu `policia` eta egiaztatu hiru egoitzak agertzen direla.
5. Erakutsi alkatearen fitxa JSON formatuan.
6. Aldatu laguntzaren hizkuntza euskarara eta asturierara.
7. Exekutatu `stats` eta aurkitu kontaktu gehien dituen kategoria.
8. Egiaztatu iturriak `check-sources`-ekin eta idatzi zenbat erantzuten duten.

---

## 16. Praktika onak eta pribatutasuna

- Erabili datuak informazio eta harremanetarako helburu legitimoetarako soilik.
- Ez egin eskatu gabeko posta masiborik.
- Aipatu iturri ofiziala datu bat argitaratzean.
- Akats bat aurkitzen baduzu, zuzendu CSVa eta eguneratu iturriaren URLa.
- Proiektu hau **ez da ofiziala** Udalarena: informazio publikoan oinarritutako
  tresna independentea da.

---

## 17. Lizentzia

MIT. Proiektua erabil, kopiatu, aldatu eta banatu dezakezu jatorrizko
lizentzia aipatuz. Ikusi [LICENSE](../LICENSE).
