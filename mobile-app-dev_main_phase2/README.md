### Hi Touch APPAREL

    Flutter version 3.16.3

### Getting Started

    Hi Touch APPAREL Application.

### Condition Status

    > Action type
        TODO = 1
        DOING = 2
        Approve= 3

    > Staus
        Waiting Approve = 101
        Approve = 102
        Not Approve = 103

    > Condition [Start Time / End Time]
        Full Day
        Start Time = in1, End Time = out2
        Morning
        Start Time = in1, End Time = out1
        Afternoon
        Start Time = in2, End Time = out 2

    > Task Type
        All = 0
        Leave = 1
          .
        ├── ...
        ├── Staus
        ├──├── All = 0
        │  ├── LeaveOnline = 1
        │  ├── TravelAllowance =3
        │  ├── TimeAttendance=4
        └── ...

    > Profile
        bu2 = BOD
        bu5 = Division
        bu6 = Department
        bu7 = Function
        bu8 = Sub Function

    > Form
        .
        ├── ...
        ├── Staus
        │  ├── Draft = 100
        │  ├──  Waiting Approve = 101
        │  ├──  Approve =102    
        │  ├──  Not Approve=103
        │  ├──  Reject = 104
        │  └──  Cancel = 105
        └── ...
    > Notification
         .
        ├── ...
        ├── Staus
        │  ├── LeaveOnline = 1
        │  ├── TravelAllowance =3
        │  ├── TimeAttendance=4
        └── ...

### Api

     .
    ├── ...
    ├── Prod . ...
    ├── Test . ...
    ├── endpoint
    │   ├── ...
    │   └── ...
    └── ...

### Api E-Form

    .
    ├── ...
    ├── Prod . ...
    ├── Test . https://api.dev.eworkflow.hitech.uniga.app/api/v1
    ├── endpoint
    │   ├── /mobile/request/forms/travel-allowance
    │   ├── /mobile/get/forms/travel-allowance
    │   ├── /mobile/save/forms/travel-allowance
    │   ├── /mobile/submit/forms/travel-allowance
    │   ├── /mobile/request/forms/time-attendance
    │   ├── /mobile/get/forms/time-attendance
    │   ├── /mobile/save/forms/time-attendance
    │   ├── /mobile/submit/forms/time-attendance
    │   ├── /mobile/approve/form
    │   ├── /mobile/not-approve/form
    │   ├── /mobile/reject/form
    │   └── /mobile/get/approver
    └── ...

### Step up

    > fetch_api_cubit > cubit > eworkflow_threads > eworkflow_services ...
    > fetch_eform_api_cubit > cubit > eform_threads > eform_services ...

### Flutter Translation Provider

    > fvm flutter pub run slang
    > NavigationService.navigatorKey.currentContext!.t.leaveOnline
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

### Context Global

    > NavigationService.navigatorKey.currentContext!

## Height MediaQuery

    > MediaQuery.of(context).size.height / 3

## Build application ios & android

    ```
    > fvm flutter clean
    > fvm flutter pub get
    > fvm flutter build appbundle --release
    > fvm flutter build ios --release
    > fvm flutter build apk
    > fvm flutter build apk --debug
    ```

## Flutter Launcher Icons

    > flutter pub get
    > flutter pub run flutter_launcher_icons
