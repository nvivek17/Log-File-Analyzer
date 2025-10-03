echo "$1" >filter.csv
echo "$2" >>filter.csv
cat result.csv >>filter.csv
cut -d "," -f 2,3,4,5,6 filter.csv|
sort -t" " -k5,5n -k2,2M -k3,3n -k4.1,4.2n -k4.4,4.5n -k4.7,4.8n > temp.txt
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
    / [0-9]{4}$/{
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
    / [0-9]{4},/{
        print i","$0;
        i++;
        }' > filter.csv