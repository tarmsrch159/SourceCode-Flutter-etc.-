## HI-TECH APPAREL
    Flutter version 3.16.3

## Getting Started
    HI-TECH APPAREL Application.

## Condition Status
    - Action type
        TODO = 1
        DOING = 2
        Approve= 3

    - Staus
        Waiting Approve = 101
        Approve = 102
        Not Approve = 103

    - Condition [Start Time / End Time]
        Full Day
        Start Time = in1, End Time = out2
        Morning
        Start Time = in1, End Time = out1
        Afternoon
        Start Time = in2, End Time = out 2

    - Task Type
        All = 0
        Leave = 1
        
    - Profile 
        bu2 = BOD
        bu5 = Division
        bu6 = Department
        bu7 = Function
        bu8 = Sub Function
        
## Flutter Translation Provider
    - fvm flutter pub run slang
    - NavigationService.navigatorKey.currentContext!.t.leaveOnline
        EN,TH,LO,MM,CB,VN
        en,th,lo,mm,cb,vn
        มี 5 ภาษา
            - English languang [en]
            - Thai languang [th]
            - Vietnames languang [vn] Tiếng Việt
            - Lao languang [l0]
            - Cambodian -> Khmer languang [cb]
            - Myanmar [mm]
            - EN,TH,LO,MM,CB,VN
            - 

## Context Global
NavigationService.navigatorKey.currentContext!

## Height MediaQuery
    MediaQuery.of(context).size.height / 3

## Build application 
    - fvm flutter clean
    - fvm flutter pub get 
    - fvm flutter build appbundle --release
    - fvm flutter build ios --release
    - fvm flutter build apk
    - fvm flutter build apk --debug

## Build ios & android
- fvm flutter clean
- fvm flutter pub get
- fvm flutter build appbundle --release
- fvm flutter build ios --release
- fvm flutter build apk --release




