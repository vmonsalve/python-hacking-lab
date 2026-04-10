# Laboratorio de aprendizaje

## Objetivo

Este lab esta pensado para estudiar el libro.

<p align="center">
  <img src="images/portada.jpg" alt="Hacking with Python The Ultimate" width="300"/>
</p>

## Modo de uso.

Para usar nuestro laboratorio debemos dar permisos a nuestros scripts bash:

```bash
chmod +x lounchtmux.sh menu.sh
```

Para iniciar nuestro proyecto debemos ejecutar  lounchtmux.sh:

```bash
./lounchtmux.sh
```
Esto nos desplegará la siguiente pantalla.

![inicial lab](images/tmuxpanellab.jpg "Inicial lab")

Este será nuestro punto de partida:

```text
Menu Principal
1. levantar laboratorio 
2. bajar laboratorio 
3. mostrar espacio en disco utilizado por docker 
4. limpiar cache de docker 
5. limpieza completa (docker + colima)
0. Salir 
Seleccione una opción: 
```
---
⚠️ Advertencia

La opción **5. limpieza completa (docker + colima)** eliminará:

- Contenedores
- Imágenes
- Volúmenes
- Datos asociados a Docker y Colima

Esta es una acción destructiva y no reversible.
Úsela solo si desea reiniciar completamente el entorno.
⚠️ Se eliminará absolutamente todo el contenido relacionado.
---

Una vez revisada la advertencia, iniciamos el laboratorio con la opcion 1 y deberiamos ver la siguiente pantalla.

![inicial lab](images/tmuxlabinicial.jpg "Inicial lab")

## Arquitectura del laboratorio (tmux layout)

Este laboratorio separa la ejecución de ataques (acción) del monitoreo de logs en tiempo real, permitiendo observar en tiempo real el impacto de cada interacción.

### Concepto

El laboratorio está diseñado bajo dos principios:

- **Acción**: ejecución de ataques y pruebas
- **Monitoreo**: observación en tiempo real de los efectos en el sistema

Esto permite entender no solo *qué ocurre*, sino *por qué ocurre*.

```text
┌───────────── ACCIÓN ──────────┬─────────── MONITOREO ──────────┐
│                               │                                │
│  [MENU]                       │  [FTP]                         │
│  ./menu.sh                    │  vsftpd.log                    │
├───────────────────────────────┼────────────────────────────────┤
│  [ATTACKER]                   │  [APACHE ACCESS]               │
│  docker exec attacker         │  access.log                    │
├───────────────────────────────┼────────────────────────────────┤
│  [VICTIM]                     │  [APACHE ERROR]                │
│  docker exec victim           │  error.log                     │
│                               ├────────────────────────────────┤
│                               │  [SSH AUTH]                    │
│                               │  auth.log                      │
└───────────────────────────────┴────────────────────────────────┘
```

## Desplazamiento por los paneles.

Para conseguir esto debemos usar la siguiente combinación de teclas.

```text
ctrl + b + ← ↑ ↓ →
```

## Cerrando el lab.

Para cerrar nuestro lab, de donde estemos posicionados debemos ir hasta menu y presionar

```text
ctrl + c
```
esto bajara parara los contenedores, para cerrar nuestra session de tmux debemos usar la
combinacion

```text
ctrl + b :
```

Nuestra barra inferior que antes era verde se pondra amarilla y debemos escribir el comando kill-session volviendo a nuestra terminal normal.

Espero que este lab te sea de utilidad y puedas explorar todo lo que quieras sin meterte en problemas

Vicente Monsalve (T41Ru5.sh)
