# RA Assembly Exercises

Willkommen zum Übungsbetrieb in Rechnerarchitektur. In diesem Repository werden Sie praktische Aufgaben zur Assembler-Programmierung lösen und grundlegende Workflows mit Git erlernen.

## Voraussetzungen zum lokalen Testen

- Linux x86_64
- git, gcc, nasm

Solange eine x86_64 Architektur vorliegt, genügt auch ein virtualisierter Linux Kernel. Alternativ kann auf die Pool-Rechner und das Andorra System der Universität zurückgegriffen werden.

Kleinere Aufgaben lassen sich auch in der WebIDE lösen und über die Gitlab Ci Pipelines testen.

## Anleitung

Sie müssne sich eine private Kopie von diesem Repository erstellen, welches leicht up to date mit unsererem Haupt Repo (upstream) gehalten werden kann. Hierzu erstellen wir einen Fork.

### 1. Repository forken

Zunächst müssen Sie das Repository forken, um eine eigene Kopie davon zu erstellen, an der Sie arbeiten können.

![Forking the Repo](https://git.imp.fu-berlin.de/tobiak04/RA-Assembly-Exercises/-/raw/main/res/images/creating_a_fork.png?ref_type=heads){width=300px}

1. Klickt oben rechts im GitLab auf den "Fork"-Button.
2. Wählen Sie das Zielprojekt aus, in dem Ihr Fork erstellt werden soll (normalerweise Ihr eigener GitLab-Bereich).

### 2. Repository klonen

Um lokal an ihrerem Repository arbeiten zu könnne, Klonen Sie das geforkte Repository auf Ihren Rechner.

```bash
git clone <URL_Ihres_forked_Repos>
```

![Copy Clone URL](https://git.imp.fu-berlin.de/tobiak04/RA-Assembly-Exercises/-/raw/main/res/images/cloning_the_repo.png?ref_type=heads){width=300px}

Ersetzen Sie <URL_Ihres_forked_Repos> durch die URL Ihres geforkten Repositories, die Sie im GitLab finden (z.B. `https://gitlab.com/username/RA-Assembly-Exercises.git`).
Für den Fall, dass Sie bereits einen SSH-Key für Gitlab auf ihrem Rechner eingerichtet haben, benutzen sie die `Clone with SSH` Url. Ansonsten benutzen sie die `Clone wiht HTTPS` Url, welche sie regelmäßig nach ihren Login-Daten fragen wird.

Das Clonen des Repositories erstellt einen Ordner mit namen des Repos im aktuellen Dateiverzeichnis.

### 3. Fork aktualisieren

Nun sollten Sie eine Arbeitesverzeichnis auf ihrem lokalen Rechner und eine private Repository auf Gitlab (im späteren Kontext als `origin` bezeichnet) besitzen. Das Ursprüngliche Repository wird von nun an auch als `upstream`bezeichnet.

Ihr Fork (origin) aktualisiert sich nicht automatisch, wenn wir Änderungen an dem Haupt upstream Repository vornehmen. Da das Repository sich jedoch noch im Aufbau befindet, sollten sie ihren Fork (origin) und ihre lokalen Dateien regelmäßig mit dem upstream synchronisieren.

Um den Prozess für sie einfacher zu gestalten, stellen wir das `sync_forks.sh` [Bash-Script](https://git.imp.fu-berlin.de/tobiak04/RA-Assembly-Exercises/-/blob/main/sync_forks.sh?ref_type=heads) bereit, welches den Ablauf automatisiert.

Lokal sollten Sie sich gerade im branch `main` befinden, wo sie die Dateien `README.md` und `sync_forks.sh` finden. Falls sie HTTPS benutzen möchten, brauchen sie keine Änderungen vornehmen. Wenn Sie SSH nutzen möchten, öffnen sie das Bash-Scipt und ersetzen die URL mit der entsprechenden SSH Url des upstream Repositories.

#### 3.1 Ausführen des Skripts

Stelle sicher, dass alle Änderungen gespeichert, commited und zum origin gepushed sind.

Erkläre die `sync_forks.sh` als Ausführbare datei:

```bash
chmod +x sync_forks.sh
```

Führe das Skript aus:

```bash
./sync_forks.sh
```

Wenn Sie die default Version per HTTPS nutzen, werden Sie nach ihrem GitLab Login gefragt. Alternativ kann auch die SSH URL benutzt werden.

Sollte das Skript fehlschlagen, stellen Sie sicher, dass wirklich alle Changes commited und up to date mit ihrem origin sind. Führen Sie dann das Skript erneut aus.

Sie sollten ihr Repository regelmäßig aktualisieren.

### 4. In den Branch uebung-01 wechseln

Nachdem das Repository geklont wurde, wechseln Sie in den entsprechenden Branch, in dem die Übung stattfindet.

```bash
cd <name_des_repos>
git checkout uebung-01
```

Ersetzen Sie <name_des_repos> durch den Namen des Repository-Ordners, der nach dem Klonen erstellt wurde, um in den Ordner zu wechseln.

### 5. Änderungen vornehmen

Bearbeiten Sie die geforderten Dateien und implementieren Sie Ihre Lösungen. Die Aufgabenstellungen befinden sich in den entsprechenden Dateien im Branch uebung-01.

### 6. Änderungen hinzufügen und committen

Fügen Sie die geänderten Dateien zur Staging-Area hinzu und führen Sie einen Commit durch.

```bash
git add <filename>
git commit -m "add NASM additions Funktion"
```

Die Commit-Nachricht sollte eine kurze Beschreibung Ihrer Änderungen enthalten. Auch wenn es möglich ist Änderungen an mehreren Dateien gleichzeitig zu stagen und in einem Commit zusammen zu fassen, ist es generell best practice für jede Änderung an unterschiedlichen Dateien einen getrennten Commit anzulegen.

### 7. Änderungen pushen

Pushen Sie die Änderungen in Ihr Repository auf GitLab.

```bash
git push origin uebung-01
```

Dadurch werden Ihre Änderungen in den Branch uebung-01 Ihres geforkten Repositories auf GitLab hochgeladen.

### 8. Automatische Tests in der Build-Pipeline überprüfen

Sobald Sie Ihre Änderungen gepusht haben, werden automatisch Tests in der GitLab CI/CD-Pipeline ausgeführt. Überprüfen Sie die Testergebnisse, um sicherzustellen, dass Ihre Lösung korrekt ist.

Navigieren Sie in Ihrem geforkten Repository zu CI/CD > Pipelines.

![Navigating to Pipelines](https://git.imp.fu-berlin.de/tobiak04/RA-Assembly-Exercises/-/raw/main/res/images/navigate_to_pipelines.png?ref_type=heads){width=300px}

Schauen Sie sich die Ergebnisse der automatischen Tests an. Bei Fehlern können Sie die Fehlermeldungen einsehen und Ihre Lösung entsprechend anpassen.

![Watch pipeline](https://git.imp.fu-berlin.de/tobiak04/RA-Assembly-Exercises/-/raw/main/res/images/view_pipelines.png?ref_type=heads){width=300px}

## Nützliche Hinweise

Sie können Ihre Lösung jederzeit aktualisieren und erneut pushen, um die Tests erneut auszuführen. Um Ressourcen zu sparen, werden Tests in der Regel nur ausgeführt, wenn Änderungen an den betroffenen Datein gemacht wurden.
