# RA Assembly Exercises

Willkommen zum Übungsbetrieb in Rechnerarchitektur. In diesem Repository werden Sie praktische Aufgaben zur Assembler-Programmierung lösen. 

## Voraussetzungen zum lokalen Testen
- Linux x86_64
- git, gcc, nasm

## Anleitung

### 1. Repository forken
Zunächst müssen Sie das Repository forken, um eine eigene Kopie davon zu erstellen, an der Sie arbeiten können.

1. Klickt oben rechts im GitLab auf den "Fork"-Button.
2. Wählen Sie das Zielprojekt aus, in dem Ihr Fork erstellt werden soll (normalerweise Ihr eigener GitLab-Bereich).

### 2. Repository klonen
Klonen Sie das geforkte Repository auf Ihren lokalen Rechner.

```bash
git clone <URL_Ihres_forked_Repos>
```

Ersetzen Sie <URL_Ihres_forked_Repos> durch die URL Ihres geforkten Repositories, die Sie im GitLab finden (z.B. https://gitlab.com/username/RA-Assembly-Exercises.git).

### 3. In den Branch uebung-01 wechseln

Nachdem das Repository geklont wurde, wechseln Sie in den entsprechenden Branch, in dem die Übung stattfindet.


```bash
cd <name_des_repos>
git checkout uebung-01
```
Ersetzen Sie <name_des_repos> durch den Namen des Repository-Ordners, der nach dem Klonen erstellt wurde.

### 4. Änderungen vornehmen

Bearbeiten Sie die geforderten Dateien und implementieren Sie Ihre Lösungen. Die Aufgabenstellungen befinden sich in den entsprechenden Dateien im Branch uebung-01.

### 5. Änderungen hinzufügen und committen

Fügen Sie die geänderten Dateien zur Staging-Area hinzu und führen Sie einen Commit durch.


```bash
git add .
git commit -m "Meine Lösung für Übung 01"
``` 

Die Commit-Nachricht sollte eine kurze Beschreibung Ihrer Änderungen enthalten.

### 6. Änderungen pushen

Pushen Sie die Änderungen in Ihr Repository auf GitLab.


```bash
git push origin uebung-01
```

Dadurch werden Ihre Änderungen in den Branch uebung-01 Ihres geforkten Repositories auf GitLab hochgeladen.

### 7. Automatische Tests in der Build-Pipeline überprüfen

Sobald Sie Ihre Änderungen gepusht haben, werden automatisch Tests in der GitLab CI/CD-Pipeline ausgeführt. Überprüfen Sie die Testergebnisse, um sicherzustellen, dass Ihre Lösung korrekt ist.

Navigieren Sie in Ihrem geforkten Repository zu CI/CD > Pipelines.
Schauen Sie sich die Ergebnisse der automatischen Tests an. Bei Fehlern können Sie die Fehlermeldungen einsehen und Ihre Lösung entsprechend anpassen.

## Nützliche Hinweise

Sie können Ihre Lösung jederzeit aktualisieren und erneut pushen, um die Tests erneut auszuführen.