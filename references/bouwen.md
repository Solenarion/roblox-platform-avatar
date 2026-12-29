# Bouwen en beoordelen

Gebruik Python 3.14 voor de basisinstallatie in README.md en daarna Python 3.10+ voor de generator met standaardbibliotheek. Voer de scripts uit met absolute paden of vanuit de skillmap. Maak een eigen projectmap en kopieer assets/voorbeeld.json naar een ontwerpbestand. Kies een nieuwe uitvoermap per revisie.

```powershell
python scripts/build.py assets/voorbeeld.json "../Vesper/rev01"
python scripts/build.py "../Vesper/rev01/design.json" "../Vesper/rev02" --design "../Vesper/rev01/design.luau"
```

Pas body en hat aan. Gebruik null voor hat als geen accessoire gewenst is. Geef dark, light, detail en iris als #RRGGBB op. Kies snow, diamond of none voor motif. Het voorbeeld is Vesper. Voor een nieuw ontwerp stem je de keuzes en schilderregels af op de referentie.

In design.luau staan de UV-projectie, textuurregels, de functie star voor decoratie, de oogtextuur met dot, de helmprofielen shell en het voorhoofddetail gem. Bewerk die projectkopie gericht. Iedere profielrij bepaalt straal, hoogte, voorwaartse hoogtecorrectie, kleurindex en optionele vervormingen. Bij een andere accessoirecategorie moeten ook type, attachment, bouwcode, checks en bewegingstest kloppen. Een nieuw label volstaat niet.

assets/block.b64 bevat de gecomprimeerde geometrie van de [officiële Roblox BlockyCharacter-basis](https://create.roblox.com/docs/avatar/character-bodies/project-files), geëxtraheerd uit FBX. De generator verpakt de gegevens voor EncodingService. Houd de koppeling van vertexvolgorde, UV, gewichten, kledingkooien en poses intact. De reparaties in rig.luau gelden voor die specifieke basis. Bij een andere mesh moet je de indexafhankelijke code opnieuw ontwerpen. Verander voor scherpere ogen eerst de textuur. In de eerste proef verstoorde het verbreden van de ooggeometrie de automatische knippertest.

## Gegenereerde Luau-bestanden

Lees een bestand volledig en geef de inhoud als code aan execute_luau. Bewaak vooral de lange gegevensregels, gebruik geen afgekapt terminalresultaat. Controleer bij time-outs de console en het bestaan van het object vóór herhaling.

- smoke.luau bouwt en valideert los in geheugen. De lokale mesh-ID-teller mag hier nul zijn. Het script retourneert de afzonderlijke resultaten en verwijdert de tijdelijke map.
- preview.luau maakt PREVIEW_<naam> voor visuele inspectie in Edit. Gebruik screen_capture op het lichaam en gezicht, frontaal en schuin. Het model staat rond (0,4,0) met gezicht naar negatieve Z. blink.luau schakelt tussen neutraal en ogen dicht met geopende kaak. Herstel neutraal.
- motion.luau werkt op de server van een tijdelijke Play-test in een lege place met de preview. Het voegt een testvloer toe, ontgrendelt de root, stuurt de Humanoid en laat hem springen. Controleer horizontale verplaatsing, spronghoogte, 15 verbindingen, gezondheid en de afstand van de HatAttachment. Inspecteer visueel onder beweging. Stop de eigen testsessie. Dit is geen bewijs van standaard spelerbesturing.
- local.luau maakt LOCAL_<naam> met los ongeankerd model en eventueel losse Hat. check-local.luau controleert deze items. Controleer ook een screenshot zonder helm. Gebruik voor wijzigingen een verse testmap of een nieuwe revisienaam. Verwijder nooit andermans map.
- De andere gegenereerde scripts horen bij de indieningsroute. Bewaar de JSON en design.luau samen met de resultaten.

Als Studio ontbreekt, lever de lokale bestanden en vermeld welke Studio-tests nog openstaan.

