# Command Center op je telefoon (Android)

Eenmalig, ongeveer 20 minuten. Doe stap 1 tot en met 5 op je pc.

**Belangrijk:** er komen twee opslagplaatsen. `command-center-app` is openbaar en bevat alleen de app. `command-center-data` is privé en bevat je versleutelde gegevens. Upload nooit iets anders dan de inhoud van de map `telefoon`.

## 1. Account maken
1. Ga naar github.com en kies **Sign up**. Een gratis account is genoeg.
2. Je gebruikersnaam komt in het webadres van de app te staan. Kies er een zonder je achternaam als je dat liever niet hebt.
3. Zet tweestapsverificatie aan via **Settings > Password and authentication**.

## 2. De app online zetten
1. Klik rechtsboven op **+ > New repository**.
2. Naam: `command-center-app`. Kies **Public**. Vink **Add a README file** aan. Klik op **Create repository**.
3. Kies **Add file > Upload files**.
4. Open op je pc de map `Command Center\telefoon`, selecteer de vijf bestanden daarin en sleep ze naar de pagina. Klik op **Commit changes**.
5. Ga naar **Settings > Pages**. Kies bij Branch **main** en **/ (root)**. Klik op **Save**.
6. Na een paar minuten staat de app op `https://JOUWNAAM.github.io/command-center-app/`.

## 3. De privé-opslag maken
1. Klik weer op **+ > New repository**.
2. Naam: `command-center-data`. Kies **Private**. Vink **Add a README file** aan. Klik op **Create repository**.

## 4. De sleutel maken
1. Klik op je profielfoto en ga naar **Settings > Developer settings > Personal access tokens > Fine-grained tokens > Generate new token**.
2. Kies een naam en een verloopdatum, bijvoorbeeld over een jaar.
3. Bij **Repository access**: **Only select repositories** en dan alleen `command-center-data`.
4. Bij **Permissions**: voeg **Contents** toe en zet die op **Read and write**. Verder niets.
5. Klik op **Generate token** en kopieer de sleutel. Je ziet hem maar één keer. Bewaar hem in je wachtwoordmanager en stuur hem naar niemand, ook niet naar Claude.

## 5. Je pc verbinden (altijd eerst)
1. Open het dashboard en ga naar **Instellingen > Telefoon en pc**.
2. Vul je gebruikersnaam, `command-center-data`, de sleutel en een zelfbedacht wachtwoord van minstens 12 tekens in.
3. Klik op **Verbinden**. Bewaar ook dit wachtwoord in je wachtwoordmanager. Zonder dit wachtwoord kan niemand de opslag lezen, jij ook niet.

## 6. Je telefoon verbinden
1. Open het adres uit stap 2 in **Chrome**.
2. Tik op de drie puntjes en kies **Toevoegen aan startscherm > Installeren**.
3. Open de app en vul precies dezelfde vier gegevens in als op je pc. Tik op **Verbinden**.

## Goed om te weten
- Wijzigingen staan meestal binnen een minuut op het andere apparaat, als de app daar open is. Anders zodra je hem opent.
- Zonder internet werkt de app gewoon door. Wijzigingen gaan later mee.
- Verander je op beide apparaten precies hetzelfde veld, dan blijft de laatste versie staan.
- Een nieuwe briefing en agenda komen op je telefoon nadat het dashboard op je pc open is geweest.
- Je Claude- en stemsleutels gaan niet mee. Plak die op je telefoon opnieuw als je ze daar wilt gebruiken.
- Telefoon kwijt? Verwijder de sleutel in GitHub bij **Fine-grained tokens** en maak een nieuwe. De gegevens die al op de telefoon stonden, blijven daar staan. Zorg dus voor een schermvergrendeling.
- Is het dashboard op de pc veranderd? Start `hulp\telefoon-bouwen.py` (of vraag het Claude) en upload de inhoud van `telefoon` opnieuw naar `command-center-app`.
- Google Agenda op je telefoon: koppel eerst je pc via **Instellingen > Google Agenda**. Klik daar op **Koppelcode kopiëren** en plak die code op je telefoon op dezelfde pagina. Zonder deze stap zie je op je telefoon de agenda die je pc doorgeeft.

## De app delen met iemand anders
1. Stuur het webadres van de app (stap 2, punt 6). Stuur nooit je sleutel of je wachtwoord mee.
2. De ander opent het adres in **Chrome**, tikt op de drie puntjes en kiest **Toevoegen aan startscherm > Installeren**.
3. Bij de eerste keer openen vraagt de app om een naam. Kies daarna **Beginnen**, niet **Met pc koppelen**.

Iedereen heeft zijn eigen gegevens: die staan alleen op het eigen apparaat. Een back-up maken kan bij **Instellingen > Gegevens**. Upload jij een nieuwe versie van de app, dan krijgt de ander die ook.

## Hey Jarvis op de pc
- Aanzetten: dubbelklik op `Hey Jarvis aanzetten.cmd`. Uitzetten: `Hey Jarvis uitzetten.cmd`.
- De microfoon moet aanstaan bij Windows **Instellingen > Privacy en beveiliging > Microfoon**.
- De herkenner staat in `C:\Users\brent\Hey Jarvis`. Verwijder die map niet zolang je dit gebruikt.
