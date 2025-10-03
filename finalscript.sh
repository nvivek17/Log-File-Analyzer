tr -d "\r" < $1 |awk '
Begin{
i=1;
OFS=",";
}
/(notice|error).*E1/{printf "%d,%s,% s\n",i,$0,"jk2_init() Found child <*> in scoreboard slot <*>"; i++;}
/(notice|error).*E2/{printf "%d,%s,% s\n",i,$0,"workerEnv.init() ok <*>";i++;}
/(notice|error).*E3/{printf "%d,%s,% s\n",i,$0,"mod_jk child workerEnv in error state <*>";i++;}
/(notice|error).*E4/{printf "%d,%s,% s\n",i,$0,"[client <*>] Directory index forbidden by rule: <*>";i++;}
/(notice|error).*E5/{printf "%d,%s,% s\n",i,$0,"jk2_init() Cant find child <*> in scoreboard";i++;}
/(notice|error).*E6/{printf "%d,%s,% s\n",i,$0,"mod_jk child init <*> <*>";i++;}
/[0-9]{2}-[0-9]{2}.*E1$/{printf "%d,%s,% s\n",i,$0,"*** register callback for <*>@<*>"; i++;}
/[0-9]{2}-[0-9]{2}.*E2$/ {printf "%d,%s,% s\n",i,$0,"*** unregister callback for <*>@<*>";i++}
/[0-9]{2}-[0-9]{2}.*E3$/ {printf "%d,%s,% s\n",i,$0,"*** unregister callback for null";i++}
/[0-9]{2}-[0-9]{2}.*E4$/ {printf "%d,%s,% s\n",i,$0,"[HSM] stayAwake false uid: <*>, pid: <*>";i++;}
/[0-9]{2}-[0-9]{2}.*E5$/ {printf "%d,%s,% s\n",i,$0,"[PhoneIntfMgr] getDataEnabled: subId=<*> phoneId=<*>";i++;}
/[0-9]{2}-[0-9]{2}.*E6$/ {printf "%d,%s,% s\n",i,$0,"[PhoneIntfMgr] getDataEnabled: subId=<*> retVal=true";i++;}
/E7$/ {printf "%d,%s,%s\n", i, $0, "<*>: <*> cannot be cast to <*>$Token"; i++;}
/E8$/ {printf "%d,%s,%s\n", i, $0, "<*>: Must execute in UI"; i++;}
/E9$/ {printf "%d,%s,%s\n", i, $0, "abandonAudioFocus"; i++;}
/E10$/ {printf "%d,%s,%s\n", i, $0, "acquire lock=<*>, flags=<*>, tag=\"<*>\", name=<*>, ws=<*>, uid=<*>, pid=<*>"; i++;}
/E11$/ {printf "%d,%s,%s\n", i, $0, "Acquiring suspend blocker \"PowerManagerService.WakeLocks\"."; i++;}
/E12$/ {printf "%d,%s,%s\n", i, $0, "ACTION_BATTERY_CHANGED AMP: <*>; Volt: <*>"; i++;}
/E13$/ {printf "%d,%s,%s\n", i, $0, "ACTION_BATTERY_CHANGED pluggedType: <*>"; i++;}
/E14$/ {printf "%d,%s,%s\n", i, $0, "ACTIVITY check resid: <*>, size=<*>"; i++;}
/E15$/ {printf "%d,%s,%s\n", i, $0, "ActivityManagerService,attachApplication,callingPid = <*>"; i++;}
/E16$/ {printf "%d,%s,%s\n", i, $0, "ActivityRecord info: ActivityInfo{<*> <*>}, euid: <*>"; i++;}
/E17$/ {printf "%d,%s,%s\n", i, $0, "addNotification key=<*>|<*>|<*>|null|<*>"; i++;}
/E18$/ {printf "%d,%s,%s\n", i, $0, "animateCollapsePanels:flags=<*>, force=false, delayed=false, mExpandedVisible=false"; i++;}
/E19$/ {printf "%d,%s,%s\n", i, $0, "animateCollapsePanels:flags=<*>, force=false, delayed=false, mExpandedVisible=true"; i++;}
/E20$/ {printf "%d,%s,%s\n", i, $0, "animateCollapsePanels:flags=<*>, force=true, delayed=true, mExpandedVisible=true"; i++;}
/E21$/ {printf "%d,%s,%s\n", i, $0, "Animating brightness: target=<*>, rate=<*>"; i++;}
/E22$/ {printf "%d,%s,%s\n", i, $0, "Application requested orientation <*>, got rotation <*> which has compatible metrics"; i++;}
/E23$/ {printf "%d,%s,%s\n", i, $0, "applyOptionsLocked: Unknown animationType=<*>"; i++;}
/E24$/ {printf "%d,%s,%s\n", i, $0, "ApStaDisabledState what=<*>"; i++;}
/E25$/ {printf "%d,%s,%s\n", i, $0, "Bad activity token: <*>@<*>"; i++;}
/E26$/ {printf "%d,%s,%s\n", i, $0, "battery changed pluggedType: <*>"; i++;}
/E27$/ {printf "%d,%s,%s\n", i, $0, "cancelAutohide"; i++;}
/E28$/ {printf "%d,%s,%s\n", i, $0, "cancelNotification,cancelNotificationLocked,callingUid = <*>,callingPid = <*>"; i++;}
/E29$/ {printf "%d,%s,%s\n", i, $0, "cancelNotification,index:<*>"; i++;}
/E30$/ {printf "%d,%s,%s\n", i, $0, "cancelNotificationLocked called,tell the app,reason = <*>"; i++;}
/E31$/ {printf "%d,%s,%s\n", i, $0, "cancelNotificationLocked,remove =<*>"; i++;}
/E32$/ {printf "%d,%s,%s\n", i, $0, "cancelNotificationLocked:<*>|<*>|<*>|null|<*>"; i++;}
/E33$/ {printf "%d,%s,%s\n", i, $0, "cancelNotificationWithTag pid <*>,uid = <*>,tag = null,pkg =<*>,id =<*>"; i++;}
/E34$/ {printf "%d,%s,%s\n", i, $0, "cancelPeek: false"; i++;}
/E35$/ {printf "%d,%s,%s\n", i, $0, "ChargingSpeed  Wattage: <*> ST: <*> --> <*>"; i++;}
/E36$/ {printf "%d,%s,%s\n", i, $0, "cleanUpApplicationRecord -- <*>"; i++;}
/E37$/ {printf "%d,%s,%s\n", i, $0, "cleanUpApplicationRecordLocked, pid: <*>, restart: false"; i++;}
/E38$/ {printf "%d,%s,%s\n", i, $0, "cleanUpApplicationRecordLocked, reset pid: <*>, euid: <*>"; i++;}
/E39$/ {printf "%d,%s,%s\n", i, $0, "closeQs"; i++;}
/E40$/ {printf "%d,%s,%s\n", i, $0, "DefaultState what=<*>"; i++;}
/E41$/ {printf "%d,%s,%s\n", i, $0, "Destroying surface Surface(name=<*>) called by <*>"; i++;}
/E42$/ {printf "%d,%s,%s\n", i, $0, "disable: < expand icons* alerts system_info* back home recent clock navigationbar search quick_settings >"; i++;}
/E43$/ {printf "%d,%s,%s\n", i, $0, "disable: < expand ICONS* alerts SYSTEM_INFO* back home recent clock navigationbar search quick_settings >"; i++;}
/E44$/ {printf "%d,%s,%s\n", i, $0, "enqueueNotificationInternal: n.getKey = <*>"; i++;}
/E45$/ {printf "%d,%s,%s\n", i, $0, "enqueueNotificationInternal: pkg=<*> id=<*> notification=Notification(pri=<*> contentView=null vibrate=[<*>] sound=null tick defaults=<*> flags=<*> color=<*> category=msg vis=PRIVATE)"; i++;}
/E46$/ {printf "%d,%s,%s\n", i, $0, "enqueueNotificationInternal: pkg=<*> id=<*> notification=Notification(pri=<*> contentView=null vibrate=[<*>] sound=null tick defaults=<*> flags=<*> color=<*> vis=PRIVATE)"; i++;}
/E47$/ {printf "%d,%s,%s\n", i, $0, "flingToHeight: vel=<*>.<*>, expand=false, target=<*>.<*>, collapseSpeedUpFactor=<*>.<*>, expandBecauseOfFalsing=false"; i++;}
/E48$/ {printf "%d,%s,%s\n", i, $0, "flingToHeight: vel=<*>.<*>, expand=true, target=<*>.<*>, collapseSpeedUpFactor=<*>.<*>, expandBecauseOfFalsing=false"; i++;}
/E49$/ {printf "%d,%s,%s\n", i, $0, "getAllCellInfo is blocked by permission manager . callingPackage = <*>"; i++;}
/E50$/ {printf "%d,%s,%s\n", i, $0, "getCellLocation is blocked by permission manager uid:<*> pid:<*>"; i++;}
/E51$/ {printf "%d,%s,%s\n", i, $0, "getDevicesForStream  streamType: <*>"; i++;}
/E52$/ {printf "%d,%s,%s\n", i, $0, "getLastAudibleStreamVolume  treamType: <*>"; i++;}
/E53$/ {printf "%d,%s,%s\n", i, $0, "getMode..."; i++;}
/E54$/ {printf "%d,%s,%s\n", i, $0, "getNeighboringCellInfo calling app is <*>"; i++;}
/E55$/ {printf "%d,%s,%s\n", i, $0, "getRecentTasks: num=<*>,flags=<*>,totalTasks=<*>"; i++;}
/E56$/ {printf "%d,%s,%s\n", i, $0, "getRecentTasks: topActivity=ComponentInfo{<*><*>.<*>}"; i++;}
/E57$/ {printf "%d,%s,%s\n", i, $0, "getRingerMode..."; i++;}
/E58$/ {printf "%d,%s,%s\n", i, $0, "getRingtonePlayer..."; i++;}
/E59$/ {printf "%d,%s,%s\n", i, $0, "getRunningAppProcesses: caller <*> does not hold REAL_GET_TASKS; limiting output"; i++;}
/E60$/ {printf "%d,%s,%s\n", i, $0, "getStreamVolume  treamType: <*>"; i++;}
/E61$/ {printf "%d,%s,%s\n", i, $0, "getTasks: caller <*> does not hold REAL_GET_TASKS; limiting output"; i++;}
/E62$/ {printf "%d,%s,%s\n", i, $0, "handleBatteryUpdate"; i++;}
/E63$/ {printf "%d,%s,%s\n", i, $0, "handleTimeUpdate"; i++;}
/E64$/ {printf "%d,%s,%s\n", i, $0, "HBM brightnessIn =<*>"; i++;}
/E65$/ {printf "%d,%s,%s\n", i, $0, "HBM brightnessOut =<*>"; i++;}
/E66$/ {printf "%d,%s,%s\n", i, $0, "instantCollapse"; i++;}
/E67$/ {printf "%d,%s,%s\n", i, $0, "interceptKeyBeforeQueueing: key <*> , result : <*>"; i++;}
/E68$/ {printf "%d,%s,%s\n", i, $0, "interceptKeyTq keycode=<*> interactive=true keyguardActive=false policyFlags=<*> down false canceled false"; i++;}
/E69$/ {printf "%d,%s,%s\n", i, $0, "interceptKeyTq keycode=<*> interactive=true keyguardActive=false policyFlags=<*> down true canceled false"; i++;}
/E70$/ {printf "%d,%s,%s\n", i, $0, "isBluetoothA2dpOn..."; i++;}
/E71$/ {printf "%d,%s,%s\n", i, $0, "isBluetoothScoOn..."; i++;}
/E72$/ {printf "%d,%s,%s\n", i, $0, "isMusicActive..."; i++;}
/E73$/ {printf "%d,%s,%s\n", i, $0, "isSimPinSecure mSimDatas is null or empty"; i++;}
/E74$/ {printf "%d,%s,%s\n", i, $0, "isWiredHeadsetOn..."; i++;}
/E75$/ {printf "%d,%s,%s\n", i, $0, "Killing <*>:<*><*> (adj <*>): empty for <*>"; i++;}
/E76$/ {printf "%d,%s,%s\n", i, $0, "logNotificationVisibilityChanges runInThread over"; i++;}
/E77$/ {printf "%d,%s,%s\n", i, $0, "logNotificationVisibilityChanges runInThread start"; i++;}
/E78$/ {printf "%d,%s,%s\n", i, $0, "makeExpandedInvisible: mExpandedVisible=false"; i++;}
/E79$/ {printf "%d,%s,%s\n", i, $0, "makeExpandedInvisible: mExpandedVisible=true"; i++;}
/E80$/ {printf "%d,%s,%s\n", i, $0, "Marking notification as seen <*>|<*>|<*>|null|<*>"; i++;}
/E81$/ {printf "%d,%s,%s\n", i, $0, "mHeadsUpExistenceChangedRunnable"; i++;}
/E82$/ {printf "%d,%s,%s\n", i, $0, "mVisiblity.getValue is false"; i++;}
/E83$/ {printf "%d,%s,%s\n", i, $0, "new Process app=ProcessRecord{<*> <*>:<*>:qzone<*>}, name: <*>:qzone, euid: <*>"; i++;}
/E84$/ {printf "%d,%s,%s\n", i, $0, "notifyUiVisibilityChanged:vis=<*>, SystemUiVisibility=<*>"; i++;}
/E85$/ {printf "%d,%s,%s\n", i, $0, "onExpandingFinished"; i++;}
/E86$/ {printf "%d,%s,%s\n", i, $0, "onExpandingStarted"; i++;}
/E87$/ {printf "%d,%s,%s\n", i, $0, "onInterceptTouchEvent MotionEvent { action=ACTION_DOWN, actionButton=<*>, id[<*>]=<*>, x[<*>]=<*>.<*>, y[<*>]=<*>.<*>, toolType[<*>]=TOOL_TYPE_FINGER, buttonState=<*>, metaState=<*>, flags=<*>, edgeFlags=<*>, pointerCount=<*>, historySize=<*>, eventTime=<*>, downTime=<*>, deviceId=<*>, source=<*> }, mBlockTouches=false"; i++;}
/E88$/ {printf "%d,%s,%s\n", i, $0, "onInterceptTouchEvent MotionEvent { action=ACTION_UP, actionButton=<*>, id[<*>]=<*>, x[<*>]=<*>.<*>, y[<*>]=<*>.<*>, toolType[<*>]=TOOL_TYPE_FINGER, buttonState=<*>, metaState=<*>, flags=<*>, edgeFlags=<*>, pointerCount=<*>, historySize=<*>, eventTime=<*>, downTime=<*>, deviceId=<*>, source=<*> }, mBlockTouches=false"; i++;}
/E89$/ {printf "%d,%s,%s\n", i, $0, "onNotificationClick called"; i++;}
/E90$/ {printf "%d,%s,%s\n", i, $0, "onNotificationExpansionChanged called"; i++;}
/E91$/ {printf "%d,%s,%s\n", i, $0, "onNotificationVisibilityChanged called"; i++;}
/E92$/ {printf "%d,%s,%s\n", i, $0, "onReceive, action:<*>"; i++;}
/E93$/ {printf "%d,%s,%s\n", i, $0, "onTouchEvent::<*>, x=<*>.<*>, y=<*>.<*>"; i++;}
/E94$/ {printf "%d,%s,%s\n", i, $0, "onTrackingStarted"; i++;}
/E95$/ {printf "%d,%s,%s\n", i, $0, "onTrackingStopped: true"; i++;}
/E96$/ {printf "%d,%s,%s\n", i, $0, "orientation change is complete, call stopFreezingDisplayLocked"; i++;}
/E97$/ {printf "%d,%s,%s\n", i, $0, "overlapAmount:<*>.<*>, previousNotificationEnd:<*>.<*>, newYTranslation:<*>.<*>, location:<*>, i:<*>, getTopPadding:<*>.<*>, getLocationOnScreen():<*>"; i++;}
/E98$/ {printf "%d,%s,%s\n", i, $0, "Pid:<*> MediaPlayer destructor"; i++;}
/E99$/ {printf "%d,%s,%s\n", i, $0, "playSoundEffect   effectType: <*>"; i++;}
/E100$/ {printf "%d,%s,%s\n", i, $0, "printFreezingDisplayLogsopening app wtoken = AppWindowToken{<*> token=Token{<*> ActivityRecord{<*> u0 <*>/.<*> t761}}}, allDrawn= false, startingDisplayed =  false, startingMoved =  false, isRelaunching =  false"; i++;}
/E101$/ {printf "%d,%s,%s\n", i, $0, "Process <*>:qzone (pid <*>) has died"; i++;}
/E102$/ {printf "%d,%s,%s\n", i, $0, "querySoundEffectsEnabled..."; i++;}
/E103$/ {printf "%d,%s,%s\n", i, $0, "ready=true,policy=<*>,wakefulness=<*>,wksummary=<*>,uasummary=<*>,bootcompleted=true,boostinprogress=false,waitmodeenable=false,mode=false,manual=<*>,auto=<*>,adj=<*>.0userId=<*>"; i++;}
/E104$/ {printf "%d,%s,%s\n", i, $0, "received broadcast <*>"; i++;}
/E105$/ {printf "%d,%s,%s\n", i, $0, "Received TIME_TICK alarm; rescheduling"; i++;}
/E106$/ {printf "%d,%s,%s\n", i, $0, "RefreshBatteryInfo isBatteryLow: <*>"; i++;}
/E107$/ {printf "%d,%s,%s\n", i, $0, "registerCallback not in UI."; i++;}
/E108$/ {printf "%d,%s,%s\n", i, $0, "release:lock=<*>, flg=<*>, tag=\"<*>\", name=<*>, ws=<*>, uid=<*>, pid=<*>"; i++;}
/E109$/ {printf "%d,%s,%s\n", i, $0, "Releasing suspend blocker \"PowerManagerService.WakeLocks\""; i++;}
/E110$/ {printf "%d,%s,%s\n", i, $0, "remove(PendingIntent{<*>: PendingIntentRecord{<*> <*> broadcastIntent}}) changed bounds; rebatching"; i++;}
/E111$/ {printf "%d,%s,%s\n", i, $0, "removeNotification:<*>|<*>|<*>|null|<*>"; i++;}
/E112$/ {printf "%d,%s,%s\n", i, $0, "removeNotificationChildren"; i++;}
/E113$/ {printf "%d,%s,%s\n", i, $0, "resumeSuspendedAutohide"; i++;}
/E114$/ {printf "%d,%s,%s\n", i, $0, "rotationForOrientationLw(orient=<*>, last=<*>); user=<*> USER_ROTATION_LOCKED"; i++;}
/E115$/ {printf "%d,%s,%s\n", i, $0, "schedulePeek"; i++;}
/E116$/ {printf "%d,%s,%s\n", i, $0, "scheduleTimeTickEvent triggerAtTime = <*>"; i++;}
/E117$/ {printf "%d,%s,%s\n", i, $0, "Scheduling restart of crashed service <*>.<*> in <*>"; i++;}
/E118$/ {printf "%d,%s,%s\n", i, $0, "Screen frozen for <*> due to Window{<*> u0 <*>.<*>}"; i++;}
/E119$/ {printf "%d,%s,%s\n", i, $0, "sending alarm Alarm{<*> type <*> when <*> PendingIntent{<*>: PendingIntentRecord{<*> <*> broadcastIntent}}},repeatInterval = <*>,listenerTag =null"; i++;}
/E120$/ {printf "%d,%s,%s\n", i, $0, "sending alarm Alarm{<*> type <*> when <*> PendingIntent{<*>: PendingIntentRecord{<*> android broadcastIntent}}},repeatInterval = <*>,listenerTag =time_tick"; i++;}
/E121$/ {printf "%d,%s,%s\n", i, $0, "Sending non-protected broadcast <*> from system <*>:<*> pkg <*>"; i++;}
/E122$/ {printf "%d,%s,%s\n", i, $0, "setDataSource(<*>, <*>, <*>)"; i++;}
/E123$/ {printf "%d,%s,%s\n", i, $0, "setLightsOn(true)"; i++;}
/E124$/ {printf "%d,%s,%s\n", i, $0, "setSpeakerphoneOn  on: true"; i++;}
/E125$/ {printf "%d,%s,%s\n", i, $0, "setSpeakerphoneOn on:true"; i++;}
/E126$/ {printf "%d,%s,%s\n", i, $0, "setSystemUiVisibility vis=<*> mask=<*> oldVal=<*> newVal=<*> diff=<*> fullscreenStackVis=<*> dockedStackVis=<*>, fullscreenStackBounds=Rect(<*>, <*> - <*>, <*>), dockedStackBounds=Rect(<*>, <*> - <*>, <*>)"; i++;}
/E127$/ {printf "%d,%s,%s\n", i, $0, "setWiredDeviceConnectionState  type: <*>  state: <*>"; i++;}
/E128$/ {printf "%d,%s,%s\n", i, $0, "shouldBlockLocation  ret:false"; i++;}
/E129$/ {printf "%d,%s,%s\n", i, $0, "shouldBlockLocation  ret:true"; i++;}
/E130$/ {printf "%d,%s,%s\n", i, $0, "shouldBlockLocation running ..."; i++;}
/E131$/ {printf "%d,%s,%s\n", i, $0, "Skipping AppWindowToken{<*> token=Token{<*> ActivityRecord{<*> u0 <*>}}} -- going to hide"; i++;}
/E132$/ {printf "%d,%s,%s\n", i, $0, "Skipping, withExcluded: false, tr.intent:Intent { act=<*> dat=<*> flg=<*> cmp=<*> (has extras) }"; i++;}
/E133$/ {printf "%d,%s,%s\n", i, $0, "Skipping, withExcluded: false, tr.intent:Intent { act=<*> dat=<*> typ=<*> flg=<*> cmp=<*> (has extras) }"; i++;}
/E134$/ {printf "%d,%s,%s\n", i, $0, "Skipping, withExcluded: false, tr.intent:Intent { act=<*> flg=<*> cmp=<*> (has extras) }"; i++;}
/E135$/ {printf "%d,%s,%s\n", i, $0, "Skipping, withExcluded: false, tr.intent:Intent { flg=<*> cmp=<*> (has extras) }"; i++;}
/E136$/ {printf "%d,%s,%s\n", i, $0, "Skipping, withExcluded: false, tr.intent:Intent { flg=<*> cmp=<*> bnds=<*> }"; i++;}
/E137$/ {printf "%d,%s,%s\n", i, $0, "Start dump, calling from : pid=<*>, uid=<*>"; i++;}
/E138$/ {printf "%d,%s,%s\n", i, $0, "Start proc <*>:<*>:qzone<*> for service <*>.<*>"; i++;}
/E139$/ {printf "%d,%s,%s\n", i, $0, "START u0 {act=<*> cat=[<*>] flg=<*> cmp=<*> bnds=<*>} from uid <*> on display <*>"; i++;}
/E140$/ {printf "%d,%s,%s\n", i, $0, "START u0 {act=<*> flg=<*> cmp=<*> (has extras)} from uid <*> on display <*>"; i++;}
/E141$/ {printf "%d,%s,%s\n", i, $0, "START u0 {flg=<*> cmp=<*> (has extras)} from uid <*> on display <*>"; i++;}
/E142$/ {printf "%d,%s,%s\n", i, $0, "startActivity called from non-Activity context; forcing Intent.FLAG_ACTIVITY_NEW_TASK for: Intent { flg=<*> cmp=<*> (has extras) }"; i++;}
/E143$/ {printf "%d,%s,%s\n", i, $0, "startAnimation begin"; i++;}
/E144$/ {printf "%d,%s,%s\n", i, $0, "startAnimation end"; i++;}
/E145$/ {printf "%d,%s,%s\n", i, $0, "state.clipTopAmount:<*>, i:<*>"; i++;}
/E146$/ {printf "%d,%s,%s\n", i, $0, "stopWifiDisplayScanLocked mWifiDisplayScanRequestCount=<*>"; i++;}
/E147$/ {printf "%d,%s,%s\n", i, $0, "stopWifiDisplayScanLocked record.mWifiDisplayScanRequested=false"; i++;}
/E148$/ {printf "%d,%s,%s\n", i, $0, "suspendAutohide"; i++;}
/E149$/ {printf "%d,%s,%s\n", i, $0, "Taking screenshot from Surface with crop:[Rect(<*>, <*> - <*>, <*>)], width:[<*>], height:[<*>], minLayer:[<*>], maxLayer:[<*>], inRotation:[false], rot:[<*>]"; i++;}
/E150$/ {printf "%d,%s,%s\n", i, $0, "The change in focus caused us to need to do a layout begin"; i++;}
/E151$/ {printf "%d,%s,%s\n", i, $0, "The change in focus caused us to need to do a layout end"; i++;}
/E152$/ {printf "%d,%s,%s\n", i, $0, "Unable to start service Intent { act=<*> cmp=<*>.<*> } U=<*>: not found"; i++;}
/E153$/ {printf "%d,%s,%s\n", i, $0, "unregisterAudioFocusListener..."; i++;}
/E154$/ {printf "%d,%s,%s\n", i, $0, "updateChargingLocked: charging=false"; i++;}
/E155$/ {printf "%d,%s,%s\n", i, $0, "updateClipping isOverlap:false, getTopPadding=<*>.<*>, Translation=<*>.<*>"; i++;}
/E156$/ {printf "%d,%s,%s\n", i, $0, "updateClipping isOverlap:true, getTopPadding=<*>.<*>, Translation=<*>.<*>"; i++;}
/E157$/ {printf "%d,%s,%s\n", i, $0, "updateDimmedActivatedHideSensitive overlap:false"; i++;}
/E158$/ {printf "%d,%s,%s\n", i, $0, "updateDimmedActivatedHideSensitive overlap:true"; i++;}
/E159$/ {printf "%d,%s,%s\n", i, $0, "updateIsPoweredLocked: wasPowered=false, mIsPowered=false, oldPlugType=<*>, mPlugType=<*>, mBatteryLevel=<*>"; i++;}
/E160$/ {printf "%d,%s,%s\n", i, $0, "updateLightsLocked,mInCall =false,mScreenOn = true,ledNotification == null?false"; i++;}
/E161$/ {printf "%d,%s,%s\n", i, $0, "updateLightsLocked,mInCall =false,mScreenOn = true,ledNotification == null?true"; i++;}
/E162$/ {printf "%d,%s,%s\n", i, $0, "updateLightsLocked,turn off notificationLight"; i++;}
/E163$/ {printf "%d,%s,%s\n", i, $0, "updateNotificationShade: total=<*>, active=<*>"; i++;}
/E164$/ {printf "%d,%s,%s\n", i, $0, "userActivityNoUpdateLocked: eventTime=<*>, event=<*>, flags=<*>, uid=<*>"; i++;}
/E165$/ {printf "%d,%s,%s\n", i, $0, "visible is <*>"; i++;}
/E166$/ {printf "%d,%s,%s\n", i, $0, "visible is <*> gt <*>"; i++;}' 