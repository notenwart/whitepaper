---
title: notenwart
subtitle: Your sheet music, sorted and at hand
version: 0.1
status: Draft
---

> [!NOTE]
> Written after the whitepaper rule of falkoss/starterpack (docs/practices.md, "The whitepaper"): why and where to, not how
> far. Notes like this one and the section "Open points" stay in the Markdown only – the PDF leaves them out. Statements
> that are not verified yet are marked **OPEN**.

*This paper says why notenwart exists and what it wants to become. What it can do today is in the
[main repository](https://github.com/notenwart/notenwart).*


## 1. The problem

Thursday evening, half past seven, rehearsal of a wind band. The second clarinet is ill, and somebody could take over
the part. But where is it? The folder is at the clarinettist's home. The original is in a cabinet, behind sixty other
pieces. There is a scan in the shared folder, called `Scan_0417.pdf`, with all the parts in one file, and the band
waits while someone scrolls.

Whoever makes music alone owns their sheet music. Whoever makes music together shares it, and that is much harder. A
piece for an orchestra is not a book. It is a set of parts, a different one for every desk, and it is worth something
only as long as it is complete. Each part has to reach the right person, in time, in the right version, and later has
to come back.

In most amateur orchestras, choirs and bands one person takes care of this, unpaid and largely unnoticed. They buy,
copy, sort, hand out, collect, search. A paper from 2023 describes this work, using the example of a symphonic wind
orchestra. The digital archive it examined held 351 works in 12,403 single parts, 17,372 pages of music, and most of
the full scores were not even counted [1]. That is one amateur orchestra. On average there are thirty-five parts to a
piece, and each of them has to reach the right person. In Germany alone about 75,000 choirs, orchestras and ensembles
were organised in associations and churches in 2023, with some two million people making music in them [2].

What goes wrong is always the same:

- **The part is missing.** Older sets have holes, because in the days before the photocopier the originals were handed
  out and some never returned [1]. Often it is noticed only when the piece is to be played again.
- **Everybody gets everything.** A shared folder with a hundred files does not know who plays what. A ten-year-old
  with a trumpet has to find out alone which file is theirs.
- **The knowledge sits in one head.** Which edition is it, who has borrowed the score, what was played at the
  Christmas concert three years ago? When that person stops, the band starts again from the beginning.
- **The markings are lost.** Breaths, bowings and cuts agreed on in rehearsal live in pencil on paper. The next set of
  copies knows nothing of them.

## 2. How it came to this

At first singers shared one large choirbook, which held all the voices. In the Renaissance the partbook spread beside
it: a volume for a single voice or instrument. It was cheaper to make and handier, and every performer could have
their own [3]. They were flimsy, though, and not many of the originals have survived [3]. The lost part is as old as
the part. In 1501 Ottaviano Petrucci in Venice printed the first collection of polyphonic music from movable type [4].
Music could now be multiplied, and from the moment it lies on many stands in separate parts, somebody has to keep them
together.

Large orchestras made a profession of it. An ensemble librarian obtains the music, corrects errors, enters the
bowings, assembles for each musician a folder with the whole concert, and afterwards takes the folders apart again and
looks for what is missing [5]. Amateur ensembles have the same work and no position for it.

Then came the copier, and originals could stay in the cabinet. Then the scanner. In many bands the parts are put
through the office copier one after another and end up in one long file, which the machine names with date and time.
It is filed with a cloud provider, and what is known about the piece is kept in a spreadsheet [1]. Finally came the
tablet, light enough for the music stand and bright enough for a dark orchestra pit.

So the paper went digital, and the order did not come along. A cabinet at least had drawers with labels. A cloud
folder has file names. It knows nothing about works, parts, instruments or people, and those four are what the job
consists of.

## 3. What there is today

**Apps for the music stand** are excellent at what the single player needs. *forScore* manages, displays and annotates
sheet music on Apple devices, with setlists and page turning by pedal [6]. Its sync belongs to one person: it does not
share content between users or accounts, as the documentation says [7]. *MobileSheets* does much the same on Android,
Windows, iOS and macOS. It links tablets in a room, so that one turns the pages of the others, and it can pass a
library on to them without overwriting anybody's markings [8]. What both know is the library and the device. Who plays
which part, and who should therefore get what, is somebody else's concern.

**IMSLP** has solved another part of the problem, the source. Since 2006 it has gathered more than 900,000 scores that
are in the public domain or were released by their authors [9]. It is a treasure for everyone who plays. It is a
public library, though, and an ensemble's own collection, with bought arrangements, own markings and own members, has
no place in it.

**Services for ensembles** come closest. *Newzik* lets an orchestra keep a shared library, assign the parts to groups
and reserve the score for the conductor; each musician sees their own part and can take it offline [10]. In the
German-speaking world *Musicorum* does something similar for clubs, choirs and orchestras [11]. They show that the
idea is right. Both are services that somebody else runs, and an ensemble that builds its library there depends on
them going on and on their terms still suiting it. Newzik states that the music remains the customer's property after
the contract ends and that the data is stored in the EU [12], which is more than many others promise. The program
itself still belongs to someone else.

**Free programs** exist, too. *SheetAble* is a sheet music organiser for one's own server, with accounts for family
and friends [13]; its description knows neither parts nor ensembles. *Sheetopia* is an app for the single player with
sync through a server of one's own [14]. *AllanaCrusis*, made for concert bands, is a real library: inventory, missing
parts, concert programmes, links for downloading parts [15]. A viewer for the stand is on its list of plans [15]. And
*Rehorse*, a band's own app shown at FOSDEM 2026, goes the same way as notenwart: one person uploads the music and
assigns pages to parts, everybody reads and annotates theirs, offline as well [16].

It is good that several people are working on this. It shows how real the need is. What we miss is the whole path in
one place, from the cabinet to the stand and back: made for the person who keeps the library **and** for the child who
only wants to find their part, easy enough for a village choir and orderly enough for a music school with dozens of
ensembles.

## 4. The idea

**The library knows who plays what.** Everything else follows from that.

A work consists of parts. A part belongs to an instrument. A person plays an instrument in an ensemble. If the library
knows these three things, nobody has to hand out files any more. Give a piece to the youth orchestra, and every member
has their part. Someone switches from second to first trumpet, and the right music is there. Someone leaves, and their
access ends with their membership.

What has been printed, or lies on a device that never goes online again, nobody can call back. That was no different
with the copier.

Seven principles come out of this:

- **Only your part.** A player opens the library and sees what is theirs to play. Less to see is what makes it usable.
- **Structure instead of file names.** Title, composer, arranger, instrument, difficulty and when it was last played
  are information in their own right, so that one can search, plan and notice gaps.
- **The original stays the original.** A scan is kept as it came. Cut parts and markings are layers on top of it.
- **Markings have an owner.** What an ensemble has agreed on belongs to the piece and is there the next time it is
  played. What a player writes for themselves belongs to them, and nobody else sees it.
- **The stand comes first.** On stage there may be no network, and nobody has a hand free. What is needed there has to
  be on the device, turn its pages quietly and get out of the way.
- **Paper belongs to it.** Many ensembles will play from paper for a long time. A library has to know the cabinet as
  well as the tablet, and who has borrowed what.
- **People before data.** Pupils are often minors. The library needs to know who plays which instrument, and hardly
  more than that.

### Only what is about music

Accounts, sign-in, notifications, storing and reading documents: every library needs these, and none of it is about
music. notenwart does not build it again. People and their accounts come from [kernoid](https://kernoid.org), the
common foundation of the falkOSS projects, and the documents from [aktujo](https://aktujo.org), its archive. What is
improved there reaches the sheet music, too.

notenwart itself takes care of what only an ensemble knows: works and parts, instruments and desks, programmes,
markings, loans, and the stand. Whoever installs it still installs one program and does not have to know the others.

## 5. The vision

Thursday evening, half past seven. The second clarinet is ill. The conductor lends the part to a guest for one
evening. The guest opens a link and plays. Nobody has left the room.

The person who looks after the music comes with a stack of old marches from the attic. The pages are photographed, and
the library suggests what they are: this is the title, here the flute begins, here the horn. It does this on the
library's own computer. No page goes anywhere else unless the ensemble has decided so. A human being looks it over and
confirms. In the end it says that the third trombone is missing, before anybody has put the piece on a programme.

A teacher at a music school plans the summer concert. What have we got for nine players, not too difficult, that we
have not played for two years? The programme is put together, and every pupil has it in the right order on the stand
or takes the printed pages home. The markings from the last rehearsal are in it.

A choir disbands, another is founded. The collection moves on, with everything known about it. What one generation has
gathered, the next finds in order. Two bands from neighbouring villages, whose cabinets hold different halves of the
same repertoire, can see what the other has and ask to borrow it, as far as the rights allow.

And the person who used to spend their evenings at the copier has time to do what they joined for. They play.

That is the aim: **every ensemble, however small, has a library as well kept as that of a great orchestra**, and every
player finds their part on the stand. notenwart does not want to replace the person who cares for the music. It wants
to take the searching and copying off their hands. The choice, the care and the knowledge remain with people.

One thing it cannot take off their hands is the law. In Germany, for example, copying printed music generally needs
the consent of the rights holder, even for private use [17]. Who may use which music is for the ensemble to clarify; a
library in good order, which records where a piece came from and under what terms, makes that easier.

## 6. Why free and open

A sheet music archive grows over generations. Some bands keep music from the 1950s and 60s in their cabinets [1]. Few
software companies get that old. If the order of a collection depends on a subscription, it ends with the
subscription, and what remains is again a heap of files. A library for decades must be able to outlive its makers. For
that, everyone must be allowed to run, understand and carry on the program, and take their collection along in formats
other programs can read.

Then there is the money. Ensembles live on membership fees and volunteers' time. A price per head hits those hardest
who take in the most people. Nobody should have to consider whether the third-row flutes are worth a licence.

There are the children. Which pupil plays in which group is no business of a stranger's server. A school should be
able to run its library itself or entrust it to someone it knows, and it should be possible to check that the program
does not report anything.

Not every choir has somebody who can look after a server, and it does not need to. A music school, a town or a
federation of bands can run one for many, and so can a small company. Since the program is free, an ensemble can move
from one to the other.

And there is music itself, which has always been passed on by people who copied, arranged and shared. A band in the
Alps needs other instruments than one on the coast, a gospel choir other fields than a string quartet. If the program
is open, each can add what they are missing, and all the others have it, too.

notenwart is therefore free software. It is published by [falkOSS](https://falkoss.org), which is being founded to
work for the common good and measures itself against its [manifesto](https://github.com/falkoss/manifesto). It is
under AGPL-3.0-or-later: improvements stay free even when somebody offers it as a service. The description of its
interface is under MIT, so that any app for the music stand may connect to it. There is one edition with everything in
it, and no telemetry.

## 7. The name

```
NOTEN + WART → notenwart
```

*Noten* is German for sheet music, and a *Wart* is a keeper – as in *Torwart*, the goalkeeper. English has the same
old word in *steward* [18]. In German orchestras and bands the *Notenwart* is the member who looks after the sheet
music: keeps the library, hands out the parts and collects them again. Few people outside music know the word, and
even inside it, the job happens in the background – until a part is missing. notenwart does that job, so that every
player finds their part on the stand. Say *NOH-ten-vart*.

The mark is a shield, for the keeper. On it are the lines of a staff and a single note in brass.

## Sources

Web pages retrieved on 2026-12-30.

[1] Stefan Balke, Adrian Maiworm, *Digitalisierung in der Amateurmusik. Anforderungen an ein digitales Notenarchiv für
einen Musikverein*, 4th Workshop InfDH, Gesellschaft für Informatik, Bonn 2023 (in German).
<https://audiolabs-erlangen.com/content/05_fau/assistant/00_balke/01_publications/2023_BalkeM_DigitalesNotenarchiv_GI.pdf>

[2] Deutsches Musikinformationszentrum (miz), *Verbandlich organisiertes Amateurmusizieren*, figures for 2023, partly
estimated (in German). <https://miz.org/de/statistiken/verbandlich-organisiertes-amateurmusizieren>

[3] Wikipedia, *Partbook*. <https://en.wikipedia.org/wiki/Partbook>

[4] Wikipedia, *Harmonice Musices Odhecaton*. <https://en.wikipedia.org/wiki/Harmonice_Musices_Odhecaton>

[5] Wikipedia, *Ensemble librarianship*. <https://en.wikipedia.org/wiki/Ensemble_librarianship>

[6] forScore, start page. <https://forscore.co/>

[7] forScore, knowledge base, *About iCloud Syncing*, in the overview of articles. <https://forscore.co/kb/>

[8] MobileSheets, product page. <https://www.zubersoft.com/mobilesheets/>

[9] IMSLP, *About*. <https://imslp.org/wiki/IMSLP:About>

[10] Newzik, *What is the best sheet music app for orchestras?*
<https://newzik.com/en/resources-sheet-music-app/best-sheet-music-app-orchestras>

[11] Musicorum, description in the App Store. <https://apps.apple.com/be/app/musicorum/id6740430635>

[12] Newzik, *Ensemble*. <https://newzik.com/en/ensemble>

[13] SheetAble, README. <https://github.com/SheetAble/SheetAble>

[14] Sheetopia, README. <https://github.com/juho05/sheetopia>

[15] AllanaCrusis, documentation and README. <https://mymaestro.github.io/AllanaCrusis>,
<https://github.com/mymaestro/AllanaCrusis>

[16] Jos van den Oever, *Rehorse, an app for bands*, slides, FOSDEM 2026.
<https://archive.fosdem.org/2026/events/attachments/UQKJMX-rehorse-pwa/slides/267700/rehorse_srnxsoz.pdf>

[17] German Copyright Act (UrhG), section 53 (4), with exceptions, among them copying by hand (in German).
<https://www.gesetze-im-internet.de/urhg/__53.html>

[18] DWDS, *Wart*, with the etymological dictionary by Wolfgang Pfeifer (in German).
<https://www.dwds.de/wb/Wart>

---

## Open points

- OPEN: where Musicorum keeps the data, what it costs and who is behind it – its website gave no readable text on
  2026-12-30. That it is a service rests on the App Store entry, which names a web application and a person as its
  developer.
- OPEN: the licence of Rehorse; its repository (Codeberg) follows REUSE, the text of the licence was not opened.
- OPEN: programs professional orchestras use for administration (such as OPAS) are not compared – no documentation read.
- OPEN: the chapter on history rests on Wikipedia; better sources are welcome.
- OPEN: the opening scene and the four points are typical situations, partly from [1], not a survey.
