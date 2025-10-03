touch temp.csv
echo "$1"
for i in $@;do
    bash script.sh $i >> temp.csv
done 
sort -t"," -k 1.1,1.2n -k 1.4,1.5n -k 2.1,2.2n -k 2.4,2.5n -k 2.7,2.8n -k 2.10,2.12n temp.csv > temp1.csv
bash finalscript.sh temp1.csv > result.csv
