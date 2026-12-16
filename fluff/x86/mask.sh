#!/bin/bash

printf 'Enter character: '
read -r input

length=${#input}

if (( length != 1 )); then
    echo "Expected 1 character, received ${length}."
    exit 1
fi

position=0
target=$(printf '%d' "'${input}")
result=0

for ((bit = 0; bit < 8; bit++)); do
    while ((position < 32 && ((0xb0bababa >> position) & 1) != ((target >> bit) & 1))); do
        ((position++))
    done

    if ((position == 32)); then
        echo "Not possible."
        exit 1
    fi

    ((result |= 1 << position))
    ((position++))
done

printf 'Mask: 0x%08x\n' "${result}"
