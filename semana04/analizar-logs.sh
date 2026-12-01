#!/bin/bash
# analizar-logs.sh - Procesa acceso.log y genera un reporte de 4 secciones
# Autor: Brittany Alicia Mendoza Soria
# Fecha: 2026-11-30
# Uso: ./analizar-logs.sh
# Descripcion: lee acceso.log (en esta misma carpeta) y resume IPs, estados,
# errores 500 y hora pico usando tuberias.

LOG="acceso.log"

echo "=== Top 5 IP con mas peticiones ==="
# awk imprime la IP (campo 1); sort agrupa iguales; uniq -c cuenta; sort -nr ordena de mayor a menor; head -n 5 toma el top 5
awk '{print $1}' "$LOG" | sort | uniq -c | sort -nr | head -n 5

echo ""
echo "=== Conteo por codigo de estado ==="
# awk toma el codigo de estado (campo 9); sort agrupa; uniq -c cuenta; sort -n ordena de menor a mayor
awk '{print $9}' "$LOG" | sort | uniq -c | sort -n

echo ""
echo "=== Lineas con error 500 ==="
# grep con espacios alrededor de " 500 " evita falsos positivos; || imprime "( ninguna )" si no hay coincidencias
grep " 500 " "$LOG" || echo "( ninguna )"


echo ""
echo "=== Hora pico ( hora con mas peticiones ) ==="
# Primer cut separa tras '['; segundo cut extrae la hora tras ':'; luego sort, uniq -c, sort -nr y head -n 1 eligen la hora pico
cut -d'[' -f2 "$LOG" | cut -d':' -f2 | sort | uniq -c | sort -nr | head -n 1

echo ""
echo "Analisis completado."
