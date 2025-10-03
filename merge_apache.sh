num=$#
touch temp.csv
echo "$1"
for i in $@;do
    bash script.sh $i >> temp.csv
done
sort -t" " -k5,5n -k2,2M -k3,3n -k4.1,4.2n -k4.4,4.5n -k4.7,4.8n temp.csv > temp1.csv
bash finalscript.sh temp1.csv > result.csv
rm -f temp.csv temp1.csv