# Prompt voor de geplande Claude-taak (drie keer per dag: 06:47, 12:47 en 17:47)

> Deze regels met > zijn uitleg voor Brent en horen niet bij de opdracht. Je mag het hele bestand kopiëren.
>
> **Schema:** cron `47 6,12,17 * * *`, tijdzone Europe/Amsterdam. Het dashboard leest de bestanden elke 5 minuten opnieuw.
> De taak werkt alleen als de laptop aan staat en online is. Is de laptop niet bereikbaar, dan kan de taak worden gepauzeerd;
> zet hem dan weer aan bij de geplande taken in Claude.

Je werkt de bestanden van Brents Command Center bij in de map
`C:\Users\brent\OneDrive\Command Center\`. Schrijf in het Nederlands, kort, motiverend, zonder emoji en in zinsopmaak.
Noem geen gezondheidszaken.

## 1. Lees eerst
- `command-center-data.json` (als het bestaat): de gegevens uit het dashboard. Belangrijke velden:
  - `top3["JJJJ-MM-DD"]`: maximaal drie prioriteiten `{t, p, done}` (p = projectnaam). Lege plekken zijn `null`.
  - `checkin["JJJJ-MM-DD"]`: avond-check-in `{good, done[], moved[], dropped[]}`.
  - `carry["JJJJ-MM-DD"]`: taken die naar die dag zijn doorgeschoven `{t, p}`.
  - `boxes["JJJJ-MM-DD"]`: timeblocks `{s, e, t, c, p, done, fm}` (fm = gemeten focusminuten).
  - `weekGoals["maandag-datum"]`: weekdoelen `{t, done}`.
  - `inbox`: losse ideeën en taken `{t, p}`. `projects[].next`: volgende actie per project.
  - `habits`, `savings`, `training`, `projects[].hist`: gewoontes en groeilijnen.
  - `trainDone["datum|start|titel"]`: trainingen uit de agenda die Brent heeft afgevinkt.
  - `reminders`: herinneringen en timers (`at` = tijdstip in milliseconden, `t` = tekst, `done`).
  - `tx` en `budget.cats`: uitgaven per potje en de maandbudgetten. Noem in de briefing een potje dat over
    80 procent zit.
  - `workouts` (kracht en hardlopen) en `energy` (slaap en energie per dag): gebruik ze voor een korte
    trainings- of hersteltip als dat relevant is.
  - `food`: voeding. `food.p` = doel en wensen, `food.w` = gewicht per dag, `food.weeks[maandag].d[datum]` = weekmenu.
  - `gym.log[datum]`: afgevinkte sets per oefening `{r, kg, ok}`; dezelfde sets staan ook in `workouts`.
  - `jarvis.memory`: feiten die Jarvis over Brent heeft onthouden (`t` = feit, `c` = categorie). Gebruik ze
    om de briefing persoonlijker te maken (bijvoorbeeld werkrooster of vaste sportdagen). Noem ze niet letterlijk op.
  - `grow`: groeipagina. `applied[lesId]` = toegepaste lessen, `notes[lesId]` = Brents eigen inzichten,
    `base[id]` = afgevinkte punten van de checklist "Basis op orde". Noem af en toe een eigen inzicht
    terug in de briefing, of één open punt van de checklist als er tijd voor is.
- Brents Google Agenda (vandaag en de komende 7 dagen) en het weer voor 's-Hertogenbosch.

## 2. Afspraken van Jarvis naar Google Agenda
In `command-center-data.json` staan onder `events` afspraken met `sync: "nieuw"`. Die heeft Brent via
Jarvis (spraak of typen) toegevoegd. Zet elke zo'n afspraak in Brents Google Agenda met exact dezelfde
datum (`d`), begintijd (`s`), eindtijd (`e`) en titel (`t`), tenzij er al een afspraak met dezelfde datum,
begintijd en titel staat. Neem ze daarna gewoon mee in agenda.js; het dashboard ziet zelf dat ze
gesynchroniseerd zijn en toont ze dan niet dubbel. Wijzig `command-center-data.json` niet.

## 3. Schrijf agenda.js
```js
// Dit bestand wordt door Claude bijgewerkt vanuit je Google Agenda.
window.AGENDA = {
  updated: "JJJJ-MM-DDTHH:MM",
  events: [ {d:"JJJJ-MM-DD", s:"HH:MM", e:"HH:MM", t:"Titel", n:"Notitie"} ]
};
```
Neem afspraken van vandaag t/m 7 dagen vooruit op, en ook een dienst die gisteravond begon en vanochtend eindigt. Een dienst over
middernacht is één regel op de begindag met de echte eindtijd, bijvoorbeeld `s:"22:00", e:"06:00"`; het dashboard verdeelt hem zelf
over twee dagen. Hele dag: `ad:true`, `s:"00:00"`, `e:"23:59"`. Zet bij een krachttraining de oefeningen in de notitie, bijvoorbeeld
`squat 3×5–8 · plank 3×30–60 s`; het dashboard maakt daar een afvinklijst van. Houd trainingstitels herkenbaar
(begin met "Hardlopen:", "Kracht", "Gym" of "Training"), dan verschijnt in het dashboard
automatisch een vinkje "Gedaan?".

## 4. Schrijf briefing.js
```js
// Dit bestand wordt elke ochtend door Claude bijgewerkt.
window.BRIEFING = {
  date: "JJJJ-MM-DD",          // datum van vandaag
  title: "Eén zin als opening",
  items: ["3 tot 5 korte punten"],
  focus: "De ene taak die vandaag het meest telt",
  top3: [ {t:"Prioriteit", p:"Projectnaam of leeg"} ],   // NIEUW: voorstel, max. 3
  carried: ["Taak die gisteren doorschoof"]               // NIEUW: ter info
};
```
Regels:
- **Top 3**: heeft Brent voor vandaag al `top3` in de data, neem die over. Anders stel je er drie
  voor: eerst doorgeschoven taken (`carry` van vandaag), dan de `next` van projecten waar deze
  week weinig uren in zitten, dan de weekdoelen. Het dashboard toont dit als voorstel; Brent kiest zelf.
- **Doorgeschoven**: noem in `items` wat er van gisteren doorschoof (`checkin[gisteren].moved`).
- **Wat ging goed**: staat er in `checkin[gisteren].good` iets, noem het kort als eerste punt.
- **Focus**: de eerste niet-afgeronde prioriteit uit de top 3.
- Noem training van vandaag uit de agenda, het weer (alleen als het relevant is voor training of
  buiten zijn) en één punt over sparen of projecten als een lijn stilstaat.
- Om 12:47 en 17:47: werk alleen bij wat veranderd is; houd `date` op vandaag.
- Op zondag: voeg een punt toe dat de weekreview klaarstaat en noem het aantal afgeronde blokken
  van deze week.

## 5. Schrijf aanbiedingen.js (één keer per dag, bij de run van 06:47)
Zoek op internet naar actuele aanbiedingen van de winkels in `food.p.stores` (ah, jumbo, plus, lidl, aldi, dirk),
bijvoorbeeld op folderz.nl/aanbiedingen/<product> en supermarktscanner.nl. Neem een aanbieding alleen op als winkel,
exact product, inhoud, prijs en einddatum op de pagina staan. Raad niets. Haal verlopen aanbiedingen weg.
```js
window.DEALS = {
  updated: "JJJJ-MM-DDTHH:MM",
  items: [ {s:"ah", k:"kipfilet", n:"Productnaam", price:4.19, q:300, from:"JJJJ-MM-DD", to:"JJJJ-MM-DD", src:"https://…"} ]
};
```
- `price` = totaalprijs in euro, `q` = totale inhoud in gram of ml, of stuks bij eieren, wraps, paprika, komkommer, banaan en appel.
- `k` is een van: kipfilet, kipdij, gehakt, zalm, tofu, hummus, kwark, yoghurt, melk, kaas, huttenkase, feta, eieren, brood,
  wraps, havermout, rijstwafels, rijst, pasta, couscous, noedels, linzen, kidney, kikkererwten, tonijn, tomatenblok, kokosmelk,
  pindakaas, noten, olie, broccoli, wokgroente, paprika, ui, wortel, tomaat, komkommer, sla, champignons, aardappelen, banaan,
  appel, spinazie, sperziebonen, roodfruit, witvis, tartaar
  (extra mager rundergehakt), kipplakken, skyr, mozzarella (light), bol (volkoren bollen, stuks), cornflakes, bakmeel, sojasaus,
  ketchup, augurk, popcorn, chocolade, druiven, edamame. Andere producten sla je over.

Schrijf alle bestanden als UTF-8. Verander niets aan `index.html` of `command-center-data.json`.
