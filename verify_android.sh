rm -f *.csv
awk '
    BEGIN{
    correct=0;
    total=0;
    }
    /^[0-9]{2}-[0-9]{2} \S* {1,2}([0-9]{4,6}) {1,2}[0-9]{4,6} [A-Z] .*: .*/{
        correct++;
        }
    {
        total++;
    }
    END{
        if (total-correct == 0){
            print "True";
        }
        else{
            print "False"
            print total-correct;
        }
    }' $1