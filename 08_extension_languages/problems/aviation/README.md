# Extension Languages (PL/pgSQL) · Problem task — Aviation (Haversine distance)

> Course: SQL
> Date: 2026-11-27

[← Extension Languages (PL/pgSQL)](../../README.md)

## Task

### 🇵🇱 Treść zadania (PL)

Zadania należy zrealizować z wykorzystaniem schematu bazy danych **Aviation 2.0.0** – zob. [`setup.sql`](setup.sql).

**Wprowadzenie:**

Ziemia jednak nie jest płaska... i choć dziś brzmi to jak truizm, ludzkość potrzebowała tysięcy lat, żeby tę wiedzę zamienić w liczby, a liczby w bezpieczne podróże.

Około 240 roku p.n.e. Eratostenes z Cyreny, zarządca Biblioteki Aleksandryjskiej, usłyszał ciekawą opowieść. W Syene, mieście daleko na południu Egiptu, w samo południe dnia przesilenia letniego promienie słońca sięgały dna głębokiej studni. Przedmioty nie rzucały wtedy cienia. Eratostenes zauważył, że w tym samym momencie w Aleksandrii pionowy obelisk cień rzucał. Gdyby Ziemia była płaska, cienie w obu miastach byłyby takie same. Skoro się różniły, powierzchnia Ziemi musiała być zakrzywiona. Zmierzył kąt cienia, oszacował odległość między miastami i obliczył obwód planety. Pomylił się zaskakująco niewiele. Za pomocą kija, cienia i geometrii pokazał, że odległość na kuli to coś zupełnie innego niż odległość na kartce papieru.

Mijały stulecia. Statki wypływały coraz dalej, a nawigatorzy musieli wyznaczać drogę między dwoma punktami na globie bez komputerów i kalkulatorów. Mieli tylko sekstant, chronometr i grube księgi tablic matematycznych. Do zapisu pozycji używali systemu odziedziczonego po starożytnych Babilończykach tj. stopni, minut i sekund (DMS). Na mapach morskich i w dziennikach pokładowych pojawiały się zapisy w rodzaju 50° 04' 16.82'' N.

W 1835 roku brytyjski matematyk James Inman spopularyzował w swoich tablicach nawigacyjnych funkcję o nazwie Haversine (ang. half versed sine): hav θ = sin²(θ/2). Funkcja ta przyjmuje tylko wartości nieujemne, więc nawigatorzy nie musieli pilnować znaków. Dobrze współpracowała też z tablicami logarytmicznymi i dawała dokładne wyniki nawet dla małych odległości, przy których inne wzory sferyczne zawodziły. Formuła Haversine stała się cichym bohaterem nawigacji. Dzięki niej statki trafiały do portów, a później samoloty do lotnisk.

![Formuła Haversine](haversine.svg)

### 🇬🇧 Task description (EN)

The tasks are to be done on the **Aviation 2.0.0** database schema – see [`setup.sql`](setup.sql).

**Introduction:**

The Earth is not flat after all... and although it sounds like a truism today, humanity needed thousands of years to turn this knowledge into numbers, and the numbers into safe travel.

Around 240 BC, Eratosthenes of Cyrene, head of the Library of Alexandria, heard an interesting story. In Syene, a city far in the south of Egypt, at noon on the summer solstice the sun's rays reached the bottom of a deep well. Objects cast no shadow then. Eratosthenes noticed that at the same moment a vertical obelisk in Alexandria did cast a shadow. If the Earth were flat, the shadows in both cities would be the same. Since they differed, the Earth's surface had to be curved. He measured the angle of the shadow, estimated the distance between the cities and calculated the circumference of the planet. He was surprisingly close. With a stick, a shadow and geometry he showed that a distance on a sphere is something completely different from a distance on a sheet of paper.

Centuries passed. Ships sailed further and further, and navigators had to plot a course between two points on the globe without computers or calculators. They had only a sextant, a chronometer and thick books of mathematical tables. To record positions they used a system inherited from the ancient Babylonians, i.e. degrees, minutes and seconds (DMS). Nautical charts and logbooks contained entries like 50° 04' 16.82'' N.

In 1835 the British mathematician James Inman popularised in his navigation tables a function called Haversine (half versed sine): hav θ = sin²(θ/2). The function takes only non-negative values, so navigators did not have to watch the signs. It also worked well with logarithm tables and gave accurate results even for small distances, where other spherical formulas failed. The Haversine formula became the quiet hero of navigation. Thanks to it ships reached their ports, and later planes their airports.

## Tasks

| #   | Title | Status |
| --- | ----- | ------ |
| [1.A](task_01_a/) | Haversine distance in PL/pgSQL | ✅ |
| [1.B](task_01_b/) | Haversine distance in plain SQL | ✅ |
| [2](task_02/) | Tests of both functions | ✅ |
| [3](task_03/) | Performance of the PL/pgSQL vs SQL function | ✅ |
| [4](task_04/) | Converting DD to DMS | ⏳ |
| [5](task_05/) | Converting DMS to DD | ⏳ |
| [6](task_06/) | The two most distant locations | ⏳ |

## Files

| File            | Description |
| --------------- | ----------- |
| `setup.sql`     | Lecturer's `aviation` schema (Aviation 2.0.0) |
| `haversine.svg` | Haversine formula (from the task sheet) |
| `task_NN/`      | One folder per task: task (`README.md`) and the solution |
