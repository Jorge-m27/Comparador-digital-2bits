<!---

This file is used to generate your project datasheet. Please fill in the information below and delete any unused
sections.

You can also include images in this folder and reference them in the markdown. Each image must be less than
512 kb in size, and the combined size of all images must be less than 1 MB.
-->

# Comparador digital de 2 bits

## Descripción del proyecto

Este proyecto consiste en el diseño de un circuito lógico digital capaz de comparar dos números binarios de 2 bits.

El circuito recibe cuatro señales de entrada, correspondientes a dos números binarios (A y B), y determina cuál de ellos tiene mayor valor.

## Funcionamiento

El comparador cuenta con tres salidas:

- **S:** Se activa cuando el número A es mayor que B.
- **Cout:** Se activa cuando los números A y B son iguales.
- **Y0:** Se activa cuando el número A es menor que B.

## Entradas

- A1 y A0: bits del primer número.
- B1 y B0: bits del segundo número.

## Salidas

- Mayor que.
- Igual que.
- Menor que.

## Implementación

El circuito fue diseñado mediante compuertas lógicas AND, OR y NOT, y se verificó mediante simulación en Wokwi.

El objetivo es demostrar el funcionamiento de un comparador digital utilizando lógica combinacional.
