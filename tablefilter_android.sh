level=$1
eventid=$2
component=$3
if [[ $4 == "true" ]];then
    awk -v level="$level" -v eventid="$eventid" -v component="$component" '
        BEGIN {
        FS=",";
        }
        {
            if(level!="All"&&eventid!="All"&&component!="All"){
                if ($6==level&&$9==eventid && $7==component){
                    print $0;
                }
            }
            else if(level=="All"&&eventid!="All"&&component!="All"){
                if ($9==eventid&&$7==component){
                    print $0;
                }
            }
            else if(level!="All"&&eventid=="All"&&component!="All"){
                if ($6==level&&$7==component){
                    print $0;
                }
            }
            else if(level!="All"&&eventid!="All"&&component=="All"){
                if ($6==level&&$9==eventid){
                    print $0;
                }
            }
            else if(level=="All"&&eventid=="All"&&component!="All"){
                if ($7==component){
                    print $0;
                }
            }
            else if(level=="All"&&eventid!="All"&&component=="All"){
                if ($9==eventid){
                    print $0;
                }
            }
            else if(level!="All"&&eventid=="All"&&component=="All"){
                if ($6==level){
                    print $0;
                }
            }
            else if(level=="All"&&eventid=="All"&&component=="All"){
                print $0;
            }
            else{
                print $0;
            }
        }' filter.csv > temp.csv
        cat temp.csv > filter1.csv
    rm -f temp.csv
else
    awk -v level="$level" -v eventid="$eventid" -v component="$component" '
        BEGIN {
        FS=",";
        }
        {
            if(level!="All"&&eventid!="All"&&component!="All"){
                if ($6==level&&$9==eventid && $7==component){
                    print $0;
                }
            }
            else if(level=="All"&&eventid!="All"&&component!="All"){
                if ($9==eventid&&$7==component){
                    print $0;
                }
            }
            else if(level!="All"&&eventid=="All"&&component!="All"){
                if ($6==level&&$7==component){
                    print $0;
                }
            }
            else if(level!="All"&&eventid!="All"&&component=="All"){
                if ($6==level&&$9==eventid){
                    print $0;
                }
            }
            else if(level=="All"&&eventid=="All"&&component!="All"){
                if ($7==component){
                    print $0;
                }
            }
            else if(level=="All"&&eventid!="All"&&component=="All"){
                if ($9==eventid){
                    print $0;
                }
            }
            else if(level!="All"&&eventid=="All"&&component=="All"){
                if ($6==level){
                    print $0;
                }
            }
            else if(level=="All"&&eventid=="All"&&component=="All"){
                print $0;
            }
            else{
                print $0;
            }
        }' result.csv > filter1.csv
fi