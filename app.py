from flask import Flask, render_template, request,  url_for,send_file
import subprocess,os
import numpy as np
import matplotlib;matplotlib.use('Agg')
import matplotlib.pyplot as plt
from matplotlib.ticker import MaxNLocator
app= Flask(__name__)
app.config["SQLALCHEMY_DATABASE_URI"]="sqlite:///test.db"
app.config["SQLALCHEMY_TRACK_MODIFICATIONS"]=False
"""db= SQLAlchemy(app)
class Upload(db.Model):
    id= db.Column(db.Integer,primary_key=True)
    filename= db.Column(db.String(50),nullable=False)
    data= db.Column(db.LargeBinary,nullable=False)
"""
content=""
mode="Apache"
""" The following function runs the script when user uploads a file checks whether it is a android log file or apache log file  """
@app.route('/run-script', methods=["POST"])
def run_script():
    global mode
    mode="Apache"
    files= request.files.getlist('file')
    if len(files)==0:
        files=request.files.getlist('_files')
    totalfiles=""
    num=0    
    if not files[0]:
        return "No file uploaded"
    for file in files:
        file_path=f"./uploads/{file.filename}"
        num+=1
        totalfiles+=file_path+" "
        file.save(file_path)

        verify_apache= subprocess.run(["bash","verify_apache.sh",file_path],capture_output=True, text=True)
        print (verify_apache.stdout)
        if "True" not in verify_apache.stdout.strip():
            verify_android= subprocess.run(["bash","verify_android.sh",file_path],capture_output=True, text=True)
            print (verify_android.stdout)
            if "True" in verify_android.stdout:
                mode="Android"
                print(verify_android.stdout)
            else:
                return "File is not in correct format"
    totalfiles=totalfiles.strip()
    print(mode)
    print (totalfiles)
    if mode =="Apache":
        _result= subprocess.run(["bash","merge_apache.sh",totalfiles],capture_output=True, text=True)
    elif mode=="Android":
        _result= subprocess.run(["bash","merge_android.sh",totalfiles],capture_output=True, text=True)  
    with open("result.csv", "r") as f:
        content= f.readlines()              
    return render_template("table.html", lines=content,mode=mode)
        
    """return result.stdout
    return result.stderr"""""
""" the below function filters according to the level and event id """""
@app.route("/tablefilter",methods=["POST"])
def tablefilter():
    level= request.form["level"]
    eventid=request.form["eventid"]
    if os.path.exists("filter.csv"):
        result= subprocess.run(["bash","tablefilter.sh",level,eventid,"true"],capture_output=True, text=True)
    else:
        result= subprocess.run(["bash","tablefilter.sh",level,eventid,"false"],capture_output=True, text=True)
    with open("filter1.csv", "r") as f:
        content= f.readlines()
    return render_template("table.html", lines=content,mode=mode)
@app.route("/tablefilter_android",methods=["POST"])
def tablefilter_android():
    level= request.form["level"]
    eventid=request.form["eventid"]
    component= request.form["component"]
    if eventid=="":
        eventid="All"
    if os.path.exists("filter.csv"):
        result= subprocess.run(["bash","tablefilter_android.sh",level,eventid,component,"true"],capture_output=True, text=True)
    else:
        result= subprocess.run(["bash","tablefilter_android.sh",level,eventid,component,"false"],capture_output=True, text=True)
    with open("filter1.csv", "r") as f:
        content= f.readlines()
    return render_template("table.html", lines=content,mode=mode)
""" the below function filters according to the time """""
@app.route("/filter",methods=["POST"])
def filter():
    to=request.form["to"]
    _from=request.form["from"]
    if mode=="Apache":
        if _from=="":
            _from="Sun Dec 04 04:52:05 0000"
        print (_from,to)
        result= subprocess.run(["bash","filter_apache.sh",_from,to],capture_output=True, text=True)
    elif mode=="Android":
        if _from=="":
            _from="00-00,00:00:00"
        result= subprocess.run(["bash","filter_android.sh",_from,to],capture_output=True, text=True)
    with open("filter.csv", "r") as f:
        content= f.readlines()         
    return render_template("table.html", lines=content,mode=mode)
"""the below functions sorts according to corresponding elements selected"""
@app.route("/sort_eventid",methods=["POST","GET"])
def sort_eventid():
    if os.path.exists("filter1.csv"):
        with open("filter1.csv", "r") as f:
            content= f.readlines()
    elif os.path.exists("filter.csv"):
        with open("filter.csv", "r") as f:
            content= f.readlines()
    else:
        with open("result.csv", "r") as f:
            content= f.readlines()
    content.sort(key=lambda x: x.split(",")[4])
    return render_template("table.html", lines=content,mode=mode)
@app.route("/sort_level",methods=["POST","GET"])
def sort_level():
    if os.path.exists("filter1.csv"):
        with open("filter1.csv", "r") as f:
            content= f.readlines()
    elif os.path.exists("filter.csv"):
        with open("filter.csv", "r") as f:
            content= f.readlines()
    else:
        with open("result.csv", "r") as f:
            content= f.readlines()
        content.sort(key=lambda x: x.split(",")[2])
    return render_template("table.html", lines=content,mode=mode)
@app.route("/sort_component",methods=["POST","GET"])
def sort_component():
    if os.path.exists("filter1.csv"):
        with open("filter1.csv", "r") as f:
            content= f.readlines()
    elif os.path.exists("filter.csv"):
        with open("filter.csv", "r") as f:
            content= f.readlines()
    else:
        with open("result.csv", "r") as f:
            content= f.readlines()
    content.sort(key=lambda x: x.split(",")[6])
    return render_template("table.html", lines=content,mode=mode)
@app.route("/sort_eventid_android",methods=["POST","GET"])
def sort_eventid_android():
    if os.path.exists("filter1.csv"):
        with open("filter1.csv", "r") as f:
            content= f.readlines()
    elif os.path.exists("filter.csv"):
        with open("filter.csv", "r") as f:
            content= f.readlines()
    else:
        with open("result.csv", "r") as f:
            content= f.readlines()
    content.sort(key=lambda x: x.split(",")[8])
    return render_template("table.html", lines=content,mode=mode)
@app.route("/sort_level_android",methods=["POST","GET"])
def sort_level_android():
    if os.path.exists("filter1.csv"):
        with open("filter1.csv", "r") as f:
            content= f.readlines()
    elif os.path.exists("filter.csv"):
        with open("filter.csv", "r") as f:
            content= f.readlines()
    else:
        with open("result.csv", "r") as f:
            content= f.readlines()
    content.sort(key=lambda x: x.split(",")[5])
    print(mode)
    return render_template("table.html", lines=content,mode=mode)

""" The following function allows to download csv file"""
@app.route("/download", methods=["GET"])
def download():
    if os.path.exists("filter1.csv"):
        return send_file("filter1.csv", as_attachment=True)
    elif os.path.exists("filter.csv"):
        return send_file("filter.csv", as_attachment=True)
    else:       
        return send_file("result.csv", as_attachment=True)
"""The following function allows to download coressponding plots"""
@app.route("/download_line", methods=["GET"])
def download_line():
    return send_file("static/line_chart.png", as_attachment=True)
@app.route("/download_bar", methods=["GET"])
def download_bar():
    return send_file("static/bar_chart.png", as_attachment=True)
@app.route("/download_bar1", methods=["GET"])
def download_bar1():
    return send_file("static/bar_chart1.png", as_attachment=True)
@app.route("/download_pie", methods=["GET"])
def download_pie():
    return send_file("static/pie_chart.png", as_attachment=True)
@app.route("/download_custom", methods=["GET"])
def download_custom():
    return send_file("static/custom_chart.png", as_attachment=True)
""" The following function allows to create a custom plot"""
@app.route("/create",methods=["POST"])
def create():
    _level=[]
    _eventid=[]
    _component=[]
    _time=[]
    if os.path.exists("filter.csv"):
        file= "filter.csv"
    else:
        file= "result.csv"
    if mode == "Apache":
        with open (file,"r") as f:
            lines=f.readlines()
            for line in lines:
                _level.append(line.split(',')[2])
                _eventid.append(line.split(',')[4])
                _time.append(line.split(',')[1])
    elif mode == "Android":
        with open (file,"r") as f:
            lines=f.readlines()
            for line in lines:
                _level.append(line.split(',')[5])
                _eventid.append(line.split(',')[8])
                _component.append(line.split(',')[6])
                _time.append(line.split(',')[2])
    level=np.array(_level)
    eventid=np.array(_eventid)
    time=np.array(_time)
    component=np.array(_component)
    content="plt.clf()\n"
    content+=request.form["code"]
    content+="\nplt.savefig('static/custom_chart.png')\nplt.clf()"
    exec(content)
    return render_template("graphs.html", custom="True",mode=mode)                              

""" The following functions render the corresponding webpages """
@app.route('/', methods=["GET","POST"])
def index():
    if request.method=="POST":
        file= request.files['file']
        upload= Upload(filename=file.filename,data=file.read())
        db.session.add(upload)
        db.session.commit()
        return f"File {file.filename} uploaded successfully!"
    return render_template('index.html')
@app.route("/log_display")
def log_display():
    if os.path.exists("filter1.csv"):
        with open("filter1.csv", "r") as f:
            content= f.readlines()
    elif os.path.exists("filter.csv"):
        with open("filter.csv", "r") as f:
            content= f.readlines()
    else:
        with open("result.csv", "r") as f:
            content= f.readlines()
    return render_template('Table.html',lines=content,mode=mode)
@app.route("/graphs")
def graphs():
    if os.path.exists("filter.csv"):
        file= "filter.csv"
    else:
        file= "result.csv"
    if mode=="Apache":
        with open(file, "r") as f:
            content= f.readlines()
            pie_dict={"notice":0,"error":0}
            bar_dict={"E1":0,"E2":0,"E3":0,"E4":0,"E5":0,"E6":0}
            line_dict={}
            for line in content:
                _line= line.strip()
                if _line:
                    line=_line.split(",")
                    if line[1] not in line_dict:
                        line_dict[line[1]]=1
                    else:
                        line_dict[line[1]]+=1
                    if line[2] == "notice":
                        pie_dict["notice"]+=1
                    elif line[2] == "error":
                        pie_dict["error"]+=1
                    if line[4] in bar_dict:
                        bar_dict[line[4]]+=1
            keys_list=list(pie_dict.keys())
            value_list=[pie_dict[key] for key in keys_list]
            verify= subprocess.run(["bash","reset.sh"],capture_output=True, text=True)
            plt.figure(figsize=(20, 14))
            plt.title("Level State Distribution",loc="left",fontdict={'family': 'serif', 'color': 'blue', 'size': 20},fontsize=40)
            plt.pie(value_list,labels=keys_list,autopct="%.2f",textprops={'fontsize': 18})
            plt.savefig("static/pie_chart.png")
            plt.clf()
            keys_list=list(bar_dict.keys())
            value_list=[bar_dict[key] for key in keys_list]
            plt.figure(figsize=(30, 8))
            plt.title("Event Code Distribution",loc="left",fontdict={'family': 'serif', 'color': 'blue', 'size': 20},fontsize=45)
            plt.bar(keys_list,value_list,color="r",width=0.5)
            plt.xlabel("Event Codes",fontdict={'family': 'serif', 'color': 'darkred', 'size': 15},fontsize=45)
            plt.ylabel("Count",fontdict={'family': 'serif', 'color': 'darkred', 'size': 15},fontsize=45)
            plt.xticks(fontsize=20)
            plt.yticks(fontsize=15)
            plt.grid(axis="y")
            plt.savefig("static/bar_chart.png")
            plt.clf()
            keys_list=list(line_dict.keys())
            _keys_list=[]
            for key in keys_list:
                w1,w2,w3,w4,w5=key.split(" ")
                _keys_list.append(str(w2+" "+w3+" "+w4))
            value_list=[line_dict[key] for key in keys_list]
            plt.figure(figsize=(50, 25))
            plt.title("Events Logged With Time",loc="left",fontdict={'family': 'serif', 'color': 'blue', 'size': 20},fontsize=100)
            fig, ax=plt.subplots(figsize=(50, 25))
            ax.plot(_keys_list,value_list,marker="o",color="r",linestyle="--")
            plt.xlabel("Time",fontdict={'family': 'serif', 'color': 'darkred', 'size': 15},fontsize=80)
            plt.ylabel("Count",fontdict={'family': 'serif', 'color': 'darkred', 'size': 15},fontsize=80)
            plt.xticks(fontsize=20,rotation=45)
            plt.yticks(fontsize=50)
            plt.grid(axis="y") 
            ax.xaxis.set_major_locator(MaxNLocator(nbins=15))
            plt.savefig("static/line_chart.png")
            plt.clf()
        return render_template('Graphs.html', custom="False",mode=mode)
    elif mode=="Android":
        with open(file, "r") as f:
            content= f.readlines()
            pie_dict={}
            bar_dict={}
            bar_dict1={}
            line_dict={}
            for line in content:
                _line= line.strip()
                if _line:
                    line=_line.split(",")
                    _time=line[2].split(".")
                    if _time[0] not in line_dict:
                        line_dict[_time[0]]=1
                    else:
                        line_dict[_time[0]]+=1
                    if line[8] not in bar_dict:
                       bar_dict[line[8]]=1
                    else:
                        bar_dict[line[8]]+=1
                    if line[5] not in pie_dict:
                        pie_dict[line[5]]=1
                    else:
                        pie_dict[line[5]]+=1
                    if line[6] not in bar_dict1:
                        bar_dict1[line[6]]=1
                    else:
                        bar_dict1[line[6]]+=1
                    
            keys_list=list(pie_dict.keys())
            value_list=[pie_dict[key] for key in keys_list]
            plt.figure(figsize=(20, 14))
            plt.title("Level Breakdown",loc="left",fontdict={'family': 'serif', 'color': 'blue', 'size': 20})
            plt.pie(value_list,labels=keys_list,autopct="%.2f",textprops={'fontsize': 18})
            verify= subprocess.run(["bash","reset.sh"],capture_output=True, text=True)
            plt.savefig("static/pie_chart.png")
            plt.clf()
            fig, ax=plt.subplots(figsize=(50, 25))
            plt.title("Event Code Distribution",loc="left",fontdict={'family': 'serif', 'color': 'blue', 'size': 20},fontsize=45)
            keys_list=list(bar_dict.keys())
            keys_list.sort(key=lambda x: int(x[1:]))
            value_list=[bar_dict[key] for key in keys_list]
            plt.bar(keys_list,value_list,color="r",width=0.5)
            plt.xlabel("Event Codes",fontdict={'family': 'serif', 'color': 'darkred', 'size': 15},fontsize=45)
            plt.ylabel("Count",fontdict={'family': 'serif', 'color': 'darkred', 'size': 15},fontsize=45)
            plt.xticks(fontsize=20,rotation=45)
            plt.yticks(fontsize=15)
            ax.xaxis.set_major_locator(MaxNLocator(nbins=15))
            plt.margins(x=0)
            plt.grid(axis="y")
            plt.savefig("static/bar_chart.png")
            plt.clf()
            plt.figure(figsize=(30, 20))
            plt.title("Component Distribution",loc="left",fontdict={'family': 'serif', 'color': 'blue', 'size': 20},fontsize=45)
            keys_list=list(bar_dict1.keys())
            value_list=[bar_dict1[key] for key in keys_list]
            plt.bar(keys_list,value_list,color="r",width=0.5)
            plt.xlabel("Component Codes",fontdict={'family': 'serif', 'color': 'darkred', 'size': 15},fontsize=45)
            plt.ylabel("Count",fontdict={'family': 'serif', 'color': 'darkred', 'size': 15},fontsize=45)
            plt.xticks(fontsize=20,rotation=45)
            plt.yticks(fontsize=15)
            plt.grid(axis="y")
            plt.savefig("static/bar_chart1.png")
            plt.clf()
            plt.figure(figsize=(50, 25))
            plt.title("Traffic trends",loc="left",fontdict={'family': 'serif', 'color': 'blue', 'size': 20},fontsize=100)
            keys_list=list(line_dict.keys())
            print(keys_list)
            value_list=[line_dict[key] for key in keys_list]
            fig, ax=plt.subplots(figsize=(50, 25))
            ax.plot(keys_list,value_list,marker="o",color="r",linestyle="--")
            plt.xlabel("Time",fontdict={'family': 'serif', 'color': 'darkred', 'size': 15},fontsize=80)
            plt.ylabel("Count",fontdict={'family': 'serif', 'color': 'darkred', 'size': 15},fontsize=80)
            plt.xticks(fontsize=20,rotation=45)
            plt.yticks(fontsize=50)
            plt.grid(axis="y") 
            ax.xaxis.set_major_locator(MaxNLocator(nbins=15))
            plt.savefig("static/line_chart.png")
            plt.clf()
        return render_template('Graphs.html', custom="False",mode=mode)
if __name__=='__main__':
    app.run(debug=True)