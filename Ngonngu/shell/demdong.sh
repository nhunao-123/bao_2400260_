#!/bin/bash
FILE=~/bao_2400260/Sanpham/SP2/banggia.csv
if [ ! -f "$FILE" ]; then
echo "Khong tim thay file $FILE"
exit 1
fi
so_dong=$(wc -l < "$FILE")
so_kytu=$(wc -m < "$FILE")
echo "So dong trong file banggia.csv: $so_dong"
echo "So ky tu trong file banggia.csv: $so_kytu"
