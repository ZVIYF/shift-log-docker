# תשובות – מבחן Docker: אריזת אפליקציה עם Redis, שבוע 9

**קישור ל־Repository ב־GitHub:** ______________

**שם:** צבי יהודה פישר

**איך ממלאים:**
- בכל שלב כותבים את **כל** הפקודות שהרצתם, לפי הסדר שבו הרצתם אותן.
- את `Dockerfile`, את `.dockerignore` ואת `compose.yaml` כותבים בתוך `shift-log/`, לא כאן.

---

## שלב 1 – תיקון ה־`Dockerfile`

**הפקודות שהרצתי:**
```powershell

```

---

## שלב 2 – `.dockerignore`

**הפקודות שהרצתי** (בנייה מחדש, ואז בדיקה של מה שנכנס ל־Image):
```powershell
#docker build -t shift-log:1.0 .
docker run --rm -it shift-log:1.0 sh 
# ls -Rla
docker run --rm -p 8000:8000 shift-log:1.0 

```

**הפלט של פקודת הבדיקה:**
```
.:
total 16
drwxr-xr-x 1 root root 4096 Dec 31 09:01 .
drwxr-xr-x 1 root root 4096 Dec 31 09:27 ..
-rwxr-xr-x 1 root root    0 Dec 31 09:01 __init__.py
-rwxr-xr-x 1 root root 1400 Dec 31 09:01 main.py
-rwxr-xr-x 1 root root   47 Dec 31 09:01 requirements.txt
```

---

## שלב 3 – הרצה ידנית עם רשת

**הפקודות שהרצתי** (רשת, Redis, השרת ושלוש הבדיקות):
```powershell
# docker network create -d bridge shift-net
# docker volume create redis-data
# docker run --name shift-redis -v redis-data:/data --network=shift-net -d redis:7.4
# docker run -d --name shift-log --network=shift-net -p 8080:8000 -e STATION_NAME=north -e REDIS_HOST=shift-redis shift-log:1.0
# curl.exe http://localhost:8080/health

```

**ההסבר – למה `REDIS_HOST` הוא לא `localhost`:**
localhost is the same machine, while here we are trying to comunicate between 2 (virtual) machines connecting to the same network.

---

## שלב 4 – החלפת Container

**הפקודות שהרצתי:**
```powershell
# docker stop shift-log
# docker rm shift-log
# docker run -d --name shift-log --network=shift-net -p 8080:8000 -e STATION_NAME=north -e REDIS_HOST=shift-redis shift-log:1.0
# curl.exe http://localhost:8080/entries
```

**הפלט של `GET /entries` אחרי ההרצה מחדש:**
```
[{"time":"2026-12-31T10:09:33+00:00","station":"north","text":"radio-check"}]
```

**ההסבר – למה הרשומה לא נמחקה:**

the record is saved on the docker volume 'redis-data', by the 'redis' service running from is own container.
stoping or deleting the app container only prevent access to the records, but not deleting them.
---

## שלב 5 – `compose.yaml`

**הפקודות שהרצתי** (העלאה, ואחריה כל פקודות הבדיקה):
```powershell
docker compose up -d --build
docker compose ps
curl.exe http://localhost:8080/health
curl.exe http://localhost:8081/health
curl.exe -X POST "http://localhost:8081/entries?text=fuel-check"
curl.exe http://localhost:8081/entries
curl.exe http://localhost:8080/entries
```

---

## שלב 6 – פקודות Compose

```powershell
# 1

# 2

# 3

# 4

# 5

# 6

# 7

# 8

```

**הפלט של `GET /entries` ב־8081, אחרי משימה 7 והעלאה מחדש:**
```

```
