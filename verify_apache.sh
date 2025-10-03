rm -f *.csv
awk '
    BEGIN{
    correct=0;
    total=0;
    }
    /\[[A-Z][a-z]{2} [A-Z][a-z]{2} [0-9]{2} [0-9]{2}:[0-9]{2}:[0-9]{2} [0-9]{4}\] \[(notice|error)\] workerEnv.init\(\) ok .*/{
        correct++;
        }
     /\[[A-Z][a-z]{2} [A-Z][a-z]{2} [0-9]{2} [0-9]{2}:[0-9]{2}:[0-9]{2} [0-9]{4}\] \[(notice|error)\] jk2_init\(\) Found child .* in scoreboard slot .*/{
        correct++;
        }
    /\[[A-Z][a-z]{2} [A-Z][a-z]{2} [0-9]{2} [0-9]{2}:[0-9]{2}:[0-9]{2} [0-9]{4}\] \[(notice|error)\] mod_jk child workerEnv in error state .*/{
        correct++;
        }
    /\[[A-Z][a-z]{2} [A-Z][a-z]{2} [0-9]{2} [0-9]{2}:[0-9]{2}:[0-9]{2} [0-9]{4}\] \[(notice|error)\] \[client .*\] Directory index forbidden by rule: .*/{
        correct++;
        }
    /\[[A-Z][a-z]{2} [A-Z][a-z]{2} [0-9]{2} [0-9]{2}:[0-9]{2}:[0-9]{2} [0-9]{4}\] \[(notice|error)\] jk2_init\(\) Can.t find child .* in scoreboard/{
        correct++;
        }
    /\[[A-Z][a-z]{2} [A-Z][a-z]{2} [0-9]{2} [0-9]{2}:[0-9]{2}:[0-9]{2} [0-9]{4}\] \[(notice|error)\] mod_jk child init .* .*/{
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
            print "False";
            print total-correct;
        }
    }' $1