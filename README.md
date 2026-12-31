# MP3

![sklep](zrzuty/sklep.png)

Autor: Hubert Kasperek

**Demo z Wordpress Playground**

[Kliknij by otworzyć](https://playground.wordpress.net/?blueprint-url=https://raw.githubusercontent.com/HKasperekCDV/mp3-sklep/refs/heads/main/blueprint.json)

Sklep w formacie ZIP: [ostatnia wersja, czyli v1.0.3](https://github.com/HKasperekCDV/mp3-sklep/releases/download/v1.0.3/efficient_hardware_v1_0_3.zip)

## Uruchomienie projektu

### Wordpress playground

Można uruchomić [Jednym kliknięciem](https://playground.wordpress.net/?blueprint-url=https://raw.githubusercontent.com/HKasperekCDV/mp3-sklep/refs/heads/main/blueprint.json)

## GitHub Codespaces
1. Uruchom codespaces i wpisz w terminalu `./przygotuj-sklep.sh`
2. Otwórz przekierowany port 9400 w nowej karcie
3. przy kolejnym uruchomieniu wystarczy wpisać `./uruchom-sklep.sh`

(jest jeszcze wersja z localhost w nazwie obu skryptow, to było na część audytową)

dane logowania admina:

username: admin

password: 4z^x%F5%WM67!5Ui)HAIrpSJ

2fa jest u mnie, więc musimy uzyc kodów zapasowych:
1. 93890469
2. 00852832
3. 68135375
4. 56712708
5. 03076933
6. 09057832
7. 84956705
8. 30775899
9. 10662986
10. 53654505

## Konfiguracja sklepu
- 8 produktów w 3 kategoriach (Akcesoria, Podzespoły, Ksiązki IT):
   - 6 prostych i 2 wariantowe (klawiatura: układ i kolor, RAM: pojemność), kazdy z nich ma SKU, zdjecie z tekstem alternatywnym i stan magazynu
- VAT: stawki 23%, 8% i 5%, ceny wpisywane i wyświetlane brutto - sprzęt ma 23%, ksiązki i e-booki mają 5%, a obecnie stawki 8% nie uzywa zaden produkt
- Kurier na strefie "Polska: - 15,99zł i darmowa wysylka od 300zł
- płatność: za pobraniem
- strony prawne: Regulamin, Polityka prywatnosci i Prawo odstąpienia od umowy (z wzorem formularza), regulamin i polityka tez linkowane w checkoutcie

Zrzuty ekranu stawek:
[VAT 23%](zrzuty/l6-vat-23.png), [VAT 8%](zrzuty/l6-vat-8.png), [VAT 5%](zrzuty/l6-vat-5.png)

## Zamówienia testowe
wykonane na koncie klienckim, przed dodaniem grafik produktów, dlatego na zrzutach ekranowych koszyka nie ma miniatur

### Zamówienie nr 49 - mysz, ksiazka, wysylka platny kurier
suma 205,97zł, w tym VAT

#### Koszyk
![koszyk 1](zrzuty/zam1-koszyk.jpg)

#### Checkout
![checkout 1](zrzuty/zam1-checkout.jpg)

#### Potwierdzenie
![potwierdzenie 1](zrzuty/zam1-potwierdzenie.jpg)

### Zamówienie nr 50 - klawiatura i RAM, z darmową wysyłką (zamówienie za powyej 300zł)
Suma 1749,98zł w tym VAT

#### Koszyk
![koszyk2](zrzuty/zam2-koszyk.jpg)

#### Checkout
![checkout 2](zrzuty/zam2-checkout.jpg)

#### Potwierdzenie
![potwierdzenie 2](zrzuty/zam2-potwierdzenie.jpg)

## WooCommerce vs PrestaShop 9

| Kryteria              | WooCommerce                            | PrestaShop 9                              
|-----------------------|----------------------------------------|-------------------------------------------
| Architektura          | wtyczka do WordPressa                  | samodzielna aplikacja                     
| Środowisko lab        | Playground, Codespaces                 | Codespaces, Docker                        
| Warianty produktu     | atrybuty i warianty                    | kombinacje                                
| VAT                   | klasy podatkowe i stawki               | podatki i reguły podatków                 
| API                   | Store API i REST API                   | Admin API                                 
| Rozszerzenia i koszty | wtyczka darmowa, część dodatków płatna | aplikacja darmowa, wiele modułów płatnych 
| treści i blog         | wbudowany blog i strony                | strony CMS, blog przez moduł  
| Motyw i Checkout      | motyw blokowy, checkout z bloków       | motyw Hummingbird

tabelka utworzona przy pomocy [tego narzedzia](https://www.tablesgenerator.com/markdown_tables)


Wybrałem WooCommerce, bo znam ekosystem WordPressa z MP1 i MP2, ma dużo wtyczek i rozszerza WordPressa o sklep, który sam jest CMS'em do tworzenia stron i blogów

- mała firma z blogiem - poleciłbym WooCommerce, bo blog, strona i sklep są w jednym miejscu
- sklep z 5000 produktów - bardziej poleciłbym PrestaShop bo jest typowo do tego przeznaczona

## Hardening

### Aktualizacje
- usunąłem nieuywaną wtyczkę Hello Dolly i dodałem jeden motyw zapasowy

wtyczki przed:
![przed](zrzuty/l7-wtyczki-przed.png)

wtyczki po:
![po](zrzuty/l7-wtyczki-po.png)

motywy: 

przed:
![przed](zrzuty/l7-motywy-przed.png)

po:
![po](zrzuty/l7-motywy-po.png)

zaktualizowałem WooCommerce do najnowszej wersji i włączyłem automatyczne aktualizacje wtyczek i modulow

### Konta i logowanie
- zmienilem domyslne hasło admina na **4z^x%F5%WM67!5Ui)HAIrpSJ**
- włączyłem 2fa dla admina 
![zrzut](zrzuty/l7-2fa-wlaczone.png)
- ustawiłem limit logowań na 4 próby i blokade na 20 minut
![ustawienia](zrzuty/l7-limit-logowan.png)

Blokada logowania:
![blokada logowania](zrzuty/l7-blokada-logowania.png)

### Pliki i konfiguracja
- `wp-config.php`: `DISALLOW_FILE_EDIT`, `WP_AUTO_UPDATE_CORE`, `FORCE_SSL_ADMIN`, wyłączony `WP_DEBUG` i `WP_DEBUG_DISPLAY`
![zrzut](zrzuty/l7-wp-config.png)

- edytor plików zniknął z panelu

przed:
![przed](zrzuty/l7-edytor-przed.png)

po:
![po](zrzuty/l7-edytor-po.png)


- nowe klucze i sole zamiast domyslnych

przed (domyslne):
![przed](zrzuty/l7-klucze-przed.png)

- `.htaccess`: ochrona `wp-config.php`, blokada xml-rpc, brak listowania katalogow i brak PHP w uploads

glowny htaccess:
[screenshot](zrzuty/l7-htaccess-glowny.png)

uploads htaccess:
![uploads](zrzuty/l7-htaccess-uploads.png)

- 403 dla XML-RPC (w kodzie pomógł mi AI - Claude)
![kod](zrzuty/l7-mu-plugin.png)

wynik po:
![wynik](zrzuty/l7-xmlrpc-po.png)

- uprawnienia: katalogi 755, pliki 644, `wp-config` 640

przed (z skryptem do terminala w Playground pomógł mi AI - Claude):
![przed](zrzuty/l7-uprawnienia-przed.png)

po (z skryptem do terminala w Playground pomógł mi AI - Claude):
![po](zrzuty/l7-uprawnienia-po.png)

- usunąłem publicznie dostępny `debug.log` ręcznie

- dodałem nagłówki bezpieczeństwa

Przed:
![przed](zrzuty/l8-naglowki-przed.png)

w kodzie pomógł mi AI - Claude:
![kod](zrzuty/l8-mu-plugin-naglowki.png)

po:
![po](zrzuty/l8-naglowki-po.png)

Wykonywałem te zadania na Playground, gdzie nie ma Apache, wiec stąd blokada XML-RPC i nagłówki wykonuje mu-plugin zamiast htaccess

### Komponenty

| Komponent                                | Wersja | Żródło        | Aktualizacja | Auto-update            |
|------------------------------------------|--------|---------------|--------------|------------------------|
| WordPress                                | 7.2    | Wordpress.org | 26.12.2026   | tylko drobne poprawki  |
| WooCommerce                              | 11.4.2 | Wordpress.org | 30.12.2026   | tak                    |
| Two Factor                               | 0.17.0 | Wordpress.org | 30.12.2026   | tak                    |
| Limit Login Attempts Reloaded            | 3.4.14 | Wordpress.org | 30.12.2026   | tak                    |
| Ipsum (motyw aktywny)                    | 1.0    | Wordpress.org | 30.12.2026   | tak                    |
| Twenty Twenty-Five (motyw zapasowy)      | 1.5    | Wordpress.org | 30.12.2026   | tak                    |
| MF Hardening (mu-plugin)                 | -      | własny plik   | 31.12.2026   | nie, zmieniany ręcznie |
| Playground bez autologowania (mu-plugin) | -      | własny plik   | 31.12.2026   | nie, zmieniany ręcznie |

tabelka utworzona przy pomocy [tego narzedzia](https://www.tablesgenerator.com/markdown_tables)

Playground bez autologowania - mu-plugin, własny plik, zakodowany przy pomocy AI - Claude, by naprawic błąd logowania w playground po aktywacji 2fa

### Role
Administrator - uprawnienia do wszystkiego: wtyczki, motywy, uzytkownicy, ustawienia, posiada tylko uzytkownik admin (Hubert Kasperek)

Kierownik sklepu - produkty, zamówienia, kupony i ustawienia woocommerce, bez obslugi instalacji wtyczek i motywów - kierownik-test

redaktor - wpisy, strony, media, komentarze bez zamówień i ustawień sklepu - redaktor-test

klient  - zakupy, własne konto i zamówienia - klient-test

![uzytkownicy](zrzuty/l7-uzytkownicy.png)

Zakładanie kont:

kierownik:
![kierownik](zrzuty/l7-konto-kierownik.jpg)

redaktor:
![redaktor](zrzuty/l7-konto-redaktor.jpg)

klient:
![klient](zrzuty/l7-konto-klient.jpg)

### Kopie zapasowe 3-2-1
- kopia 1: zapis Playground w przeglądarce - na biezaco
- kopia 2: eksport ZIP na dysku komputera - wykonywany po kazdej większej zmianie
- kopia 3 (poza komuputerem, w chmurze): ZIP w releases na GitHubie - po kazdym większym etapie projektu

W kopii jest cała strona - pliki, baza danych, media

#### Test odtworzenia
Otworzyłem kopię v1.0.3 w nowym, czystym Playground 
- czas odtworzenia: kilka sekund na bardzo szybkim internecie
- utracone dane: zero, w kopii było 8 produktów, 2 zamówienia, w przypadku braku 2fa logowanie do panelu z kodem zapasowym dziala

![odtworzony sklep](zrzuty/l7-odtworzenie.png)

## Audyt bezpieczeństwa

Skany wpscan:

[pierwszy](wpscan-raport.txt)

[drugi, po zaktualizowaniu bazy wpscan](wpscan-raport-2.txt)

[nagłówki przed](naglowki-przed.txt)

[nagłówki po](naglowki-po.txt)

## Uzycie AI
Google Gemini - grafiki produktów, podpisane odpowiednio w opisie kazdego produktu

![zrzut](zrzuty/l6-produkt.png)

Claude - pomoc przy shell skryptach, blueprint.json - by ułatwić pracę, odpowiednio podpisane mu pluginy, o jakich pisałem tez wczesniej w tym READMe, by uzyc mu pluginów zamiast htaccess w Playgroundzie, mu plugin do wyłączenia autologowania w playground by naprawić błąd
