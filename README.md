# JWTBreaker

Script en bash para automatizar el crackeo de JWT usando `hashcat` (modo `-m 13500`).

## Requisitos

- `hashcat` instalado
- Una wordlist (por defecto: `/usr/share/wordlist/rockyou.txt`)

## Uso

```bash
bash crack_jwt.sh <archivo_jwt|jwt_directo> [wordlist]
```

```bash
chmod 700 jwtbreaker.sh
cp ./jwtbreaker.sh ~/.local/bin/
```

### Ejemplos

Usando un archivo con el JWT:
```bash
bash crack_jwt.sh hash.txt
```

Pasando el JWT directamente como texto:
```bash
bash crack_jwt.sh eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1aWQiOjU3fQ.firma
```

Usando una wordlist distinta a la de por defecto:
```bash
bash crack_jwt.sh hash.txt /ruta/a/otra_wordlist.txt
```

## Qué hace

1. Detecta si el primer argumento es un archivo o un JWT en texto plano.
2. Muestra el comando exacto de `hashcat` que se va a ejecutar.
3. Ejecuta el comando.
4. Muestra un mensaje al finalizar.

## Nota

Si el JWT se pasa como texto directo, se guarda temporalmente en `/tmp` y se elimina automáticamente al terminar el script.
