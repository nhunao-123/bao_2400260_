#!/bin/bash

TONGHOP_FILE="$HOME/bao_2400260/Linux/baiso1/tonghop.csv"

if [ ! -f "$TONGHOP_FILE" ]; then
    echo "Khong tim thay file tonghop.csv"
    exit 1
fi

read -p "Nhap tu can dem: " tu_khoa

if [ -z "$tu_khoa" ]; then
    echo "Tu nhap vao rong!"
    exit 1
fi

so_lan=$(grep -o -w "$tu_khoa" "$TONGHOP_FILE" | wc -l)

if [ "$so_lan" -eq 0 ]; then
    echo "file tonghop.scv khong chua tu do"
else
    echo "Tu '$tu_khoa' xuat hien $so_lan lan trong tonghop.csv"
fi
