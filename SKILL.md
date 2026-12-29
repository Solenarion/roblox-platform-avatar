---
name: roblox-platform-avatar
description: Maak van een idee of referentie een originele draagbare Roblox R15-avatar met dynamisch hoofd, test een volledige Body en optioneel een Hat in Studio MCP en begeleid de Marketplace-inzending. Ook voor problemen met tijdelijke meshes, HSR en ontbrekende asset-ID’s. Gebruik voor accountavatars en avatarbundels. Voor uitsluitend een NPC, in-game skin of animatie kies je de bijbehorende andere workflow.
---

# Roblox Platform Avatar

Werk in de taal van de gebruiker. Houd bouwen, lokaal valideren, ontwikkelassets opslaan, Marketplace-indiening en moderatie afzonderlijk bij. Geef de huidige fase en één concrete volgende stap. Neem nooit account-ID’s, betaaltoestemming of een Studio-sessie uit een eerder project over.

## Eerste installatie

Controleer assets/block.b64. Ontbreekt het, volg [de installatie](README.md#install) met Python 3.14, Blender en scripts/setup_base.py. Controleer de uitvoer voordat je bouwt. Start extract.py uitsluitend via setup_base.py. Gebruik de taal van de gebruiker.

## Ontwerp

- Gebruik aangeleverde beelden als visuele referentie. Beschrijf kort de gewenste vormen, het palet, gezicht, motief en losse onderdelen. Vraag alleen naar doorslaggevende ontbrekende keuzes. Maak originele details en gebruik materiaal waarvoor de maker rechten heeft.
- Houd de leesbaarheid op avatarformaat in het oog. Werk het hele hoofd af, ook onder een helm. Controleer het ontwerp met én zonder accessoires. Maak benen zonder overlappende decoratieve vlakken. Behoud de originele bron.
- De meegeleverde basis is een blokvormige R15 met beweegbare ogen en mond. Een optionele helm met mondbandana vormt samen één Hat. De referentie wordt door de agent vertaald naar parameters en code. Een willekeurige foto wordt niet automatisch een exacte 3D-kopie. Pas voor andere silhouetten de projectkopie van de geometrie aan.
- Volg voor productie [de bouwhandleiding](references/bouwen.md). Houd bestanden per ontwerp en revisie in de projectmap. Verander de geïnstalleerde templates niet voor een klantontwerp.

## Testen

Gebruik Studio MCP als beschikbaar. Volg de actieve Studio-instructies, kies de juiste place op naam en ID, en gebruik de officiële UGC-validatieskill. Gebruik geen muis of toetsenbord als de gebruiker uitsluitend MCP wil. De losse rooktest kan in geheugen. Gebruik voor zichtbare modellen en Play een afgesproken lege testplace. Publiceer die place niet voor deze workflow.

Toon de werkelijke Studio-preview en bespreek eventuele afwijkingen. Controleer knipperen, kaak, beide handen, het been bij kniebuiging, schouders en aansluiting van het hoofd. Bij een fout werk je aan een revisie en test je de wijziging opnieuw. Geef een artistieke keuze zoals de vorm van de ogen terug aan de gebruiker als die bepalend is. Bewaar de gekozen versie met de resultaten.

## Van lokaal naar draagbaar

Lees voor upload, fouten en herladen [de indieningsroute](references/indienen.md). Vraag vóór blijvende uploads toestemming voor de bedoelde assets, tenzij al uitdrukkelijk gegeven voor deze opdracht. Houd Marketplace en Robux apart van die toestemming. De gebruiker bevestigt betaalde inzendingen zelf. Voer geen extra upload uit om een demonstratie te geven.

Een geslaagde lokale test bewijst geen online acceptatie. Meld een avatar pas als daadwerkelijk draagbaar na controle in de Avatar Editor. Controleer per game of eigen avatars en R15 worden ondersteund. Een opgeslagen Model is een ontwikkelasset. Een ingediende Body of Hat wacht nog op een eigen moderatiebesluit.

