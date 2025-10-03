level=$1
eventid=$2
if [[ $3 == "true" ]];then
    awk -v level="$level" -v eventid="$eventid" '
        BEGIN {
        FS=",";
        }
        {
            if(level!="All"&&eventid!="All"){
                if ($3==level&&$5==eventid){
                    print $0;
                }
            }
            else if(level=="All"&&eventid!="All"){
                if ($5==eventid){
                    print $0;
                }
            }
            else if(level!="All"&&eventid=="All"){
                if ($3==level){
                    print $0;
                }
            }
            else{
                print $0;
            }
        }' filter.csv > temp.csv
        cat temp.csv > filter1.csv
    rm -f temp.csv
else
     awk -v level="$level" -v eventid="$eventid" '
        BEGIN {
        FS=",";
        }
        {
            if(level!="All"&&eventid!="All"){
                if ($3==level&&$5==eventid){
                    print $0;
                }
            }
            else if(level=="All"&&eventid!="All"){
                if ($5==eventid){
                    print $0;
                }
            }
            else if(level!="All"&&eventid=="All"){
                if ($3==level){
                    print $0;
                }
            }
            else{
                print $0;
            }
        }' result.csv > filter1.csv
fi