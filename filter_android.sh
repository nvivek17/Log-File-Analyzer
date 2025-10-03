echo "$1">filter.csv
echo "$2">>filter.csv
cut -d "," -f 2,3,4,5,6,7,8,9,10 result.csv >> filter.csv
sort -t"," -k 1.1,1.2n -k 1.4,1.5n -k 2.1,2.2n -k 2.4,2.5n -k 2.7,2.8n -k 2.10,2.12n filter.csv > temp.txt
awk '
    BEGIN {
        FS=",";
        done=0;
    }
    {if (done==1){
    print $0
    }
    if (to!=0 && index($0, to) > 0){
        print $0
    }
    }
    /[0-9]{2}:[0-9]{2}:[0-9]{2}$/{
       if (done==0){
        done=1; 
       }
       else{
       to=$0
       done=2;
       }
    }
    
 ' temp.txt|
 awk '
    BEGIN {
        FS=",";
        i=1;
        }
    /[0-9]{2}:[0-9]{2}:[0-9]{2}\..*,/{
        print i","$0;
        i++;
        }' > filter.csv