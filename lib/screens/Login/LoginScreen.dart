import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import 'package:sms_autofill/sms_autofill.dart';
import '../../controller/profile_controller.dart';
import '../../model/verify_otpModel.dart';
import '../../service/api/httpServices.dart';
import '../../widgets/AppColors.dart';
import '../../widgets/CustomButton.dart';
import '../../widgets/CustomText.dart';
import '../../widgets/CustomTextFormField.dart';
import '../../widgets/Strings.dart';
import '../../widgets/utils.dart';
import '../Profile/create_profile.dart';
import 'VerificationSuccessPopup.dart';
import 'package:mechanic/screens/Notification/notification_module.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> with SingleTickerProviderStateMixin{
  HttpServices httpServices = HttpServices();
  TextEditingController mobileController = TextEditingController();
  TextEditingController otpController = TextEditingController();
  Utils utils=Utils();
  bool isSecond=false,isLoading=false,isVerified=false;
  FocusNode focusNodeOtp=FocusNode();
  var clientId='',checkMobile='';
  final box = GetStorage();
  final SmsAutoFill _autoFill = SmsAutoFill();
  AnimationController? _animationController;
  int levelClock = 1 * 60;


  @override
  void initState() {

    super.initState();
    _getHint();
    // _controller.getCurrentLocation();
    _animationController = AnimationController(
        vsync: this, duration: Duration(seconds: levelClock));

  }

  @override
  void didChangeDependencies() {
    _animationController!.addStatusListener((status) {
      if(status==AnimationStatus.completed){
        setState(() {
        });
      }
    });
    super.didChangeDependencies();
  }

  @override
  void dispose() {
    SmsAutoFill().unregisterListener();
    _animationController!.dispose();
    otpController.clear();
    super.dispose();
  }

  _getHint() async {
    final String? fcmToken = await NotificationModule.getFCMToken();
    debugPrint("FCM TOKEN--$fcmToken");
    box.write("fcmToken",fcmToken);
    await _autoFill.hint.then((v) {
      if (v != null) {
        checkMobile = v.replaceAll("+91", "");
        setState(() {
          mobileController.text = v.replaceAll("+91", "");
        });
      } else {
        // Handle the case where v is null
        print("Auto-fill hint is null");
      }
    });
  }

  _listenSmsCode() async {
    _animationController!.forward();
    if(checkMobile==mobileController.text){
      getOtp();
    }
  }
  Future<void> getOtp() async {
    final res = await httpServices.otpApi(
      clientId: clientId,
    );
    if(res!=null && res.statusCode==200){
      setState(() {
        otpController.text=res.data!.otp.toString();
      });
      print("object---${otpController.text}");
    }else{
      otpController.clear();
      Utils.showToast("${res?.message}");
    }
  }
  @override
  Widget build(BuildContext context) {
    return Container(
      color: CupertinoColors.white,
      child: Scaffold(
        backgroundColor: CupertinoColors.white,
        appBar: AppBar(
          backgroundColor: CupertinoColors.white,
          automaticallyImplyLeading: false,
          leading: IconButton(onPressed: () {
            if(isSecond){
              setState(() {
                isSecond=!isSecond;
              });
            }
            },
          icon: const Icon(Icons.arrow_back_ios_new_rounded)),
          shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.only(
                  bottomRight: Radius.circular(0),
                  bottomLeft: Radius.circular(150)
              )
          ),
        ),
        body: SingleChildScrollView(
          child: AnimatedCrossFade(
            duration: const Duration(milliseconds: 100),
            firstChild: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 50),
                  const CustomText(text: Strings.loginText,
                    fontSize: 25,
                    fontWeight: FontWeight.w800,),
                  const SizedBox(height: 50),
                  CustomTextFormField(onClick: () {},
                    onTap: false,
                    readOnly: false,
                    labelText: "Mobile Number",
                    hintText: "Enter you number",

                    onChanged: (value){
                      if(value.length==10){
                        setState(() {
                          isSecond=true;
                        });
                        sendOtp();
                      }
                    },
                    inputType: TextInputType.phone,
                    inputFormatter: <TextInputFormatter>[
                      FilteringTextInputFormatter.digitsOnly, // Allow only digits
                      LengthLimitingTextInputFormatter(10),   // Limit length to 10 digits
                    ],
                    textEditingController: mobileController,),
                  const SizedBox(height: 15),
                  CustomButton(cornerRadius: 15,
                    height: 50,
                    paddingTop: 25,
                    textStyle: const TextStyle(
                      color: AppColors.whiteColor,
                    ),
                    backgroundColor: Theme.of(context).primaryColor,
                    onPressed: () {
                      sendOtp();
                    },
                    isLoading: isLoading,
                    title: Strings.sentOtp.toUpperCase(),
                  ),
                  const SizedBox(height: 15),
                ],
              ),
            ),
            secondChild: Container(
              padding: const EdgeInsets.symmetric(horizontal: 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 50),
                  const CustomText(text: "     Enter OTP",
                    fontSize: 25,
                    fontWeight: FontWeight.w800,),
                  const SizedBox(height: 25),
                  ListTile(
                    title: CustomText(text: "     Enter the Otp Received on +91-${mobileController.text.toString()}",
                      fontSize: 30,
                      align: TextAlign.center,
                      fontWeight: FontWeight.w500,),
                    trailing: InkWell(
                        onTap: (){
                          setState(() {
                            isLoading=false;
                            isSecond=false;
                            levelClock = 1 * 60;
                          });
                        },
                        child: const Icon(Icons.edit,size: 20,)),
                  ),
                  const SizedBox(height: 25),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: PinCodeTextField(
                  // focusNode: focusNode,
                  controller: otpController,
                  length: 6,
                  onCompleted: (code) => {
                    setState(() {
                      otpController.text = code;
                    })
                    // if (userOtp.length == 6)
                    //   {
                    //     //callVerifyAPI()
                    //     setState(() {
                    //       isOtpFilledEnabled=true;
                    //     })
                    //   }
                  },
                  onChanged: (code) {
                    if (code!.length == 6) {
                      FocusScope.of(context).requestFocus(FocusNode());
                      otpController.text = code;
                    }
                    // userOtp = val;
                    // if (val.length < 6) {
                    //   setState(() {
                    //     status.value = false;
                    //   });
                    // } else {
                    //   setState(() {
                    //     status.value = true;
                    //   });
                    // }
                    // if (userOtp.length == 6) {
                    //   // callVerifyAPI();
                    //   setState(() {
                    //     isOtpFilledEnabled=true;
                    //   });
                    // }
                  },
                  cursorColor: Colors.black,
                  // textStyle: TextStyle(
                  //   color: (status.value)
                  //       ? MyColors.colorBlack
                  //       : MyColors.colorWhite,
                  //   fontSize: 20.px,
                  //   fontFamily: FontFamilies.montserrat,
                  //   fontWeight: FontWeight.w500,
                  // ),
                  // backgroundColor: Colors.grey.withOpacity(0.2),
                  enableActiveFill: true,
                  enablePinAutofill: true,
                  keyboardType: TextInputType.number,
                  autoFocus: false,
                  scrollPadding: EdgeInsets.zero,
                  pinTheme: PinTheme(
                      shape: PinCodeFieldShape.box,
                      borderRadius: BorderRadius.circular(8),
                      borderWidth: 0.2,
                      fieldHeight: 41,
                      fieldWidth: 41,
                      selectedFillColor: Colors.white,
                      disabledColor: Colors.grey.shade300.withOpacity(0.1),
                      inactiveFillColor: Colors.grey.shade200,
                      selectedColor: Colors.grey.withOpacity(0.3),
                      activeFillColor: Colors.white,
                      activeColor: Colors.grey.withOpacity(0.2),
                      inactiveColor: Colors.grey.withOpacity(0.1),
                      fieldOuterPadding: const EdgeInsets.all(2)),
                  appContext: context,
                ),
              ),
                  const SizedBox(height: 10),
                  CustomButton(cornerRadius: 15,
                    height: 50,
                    paddingTop: 25,
                    textStyle: const TextStyle(
                      color: AppColors.whiteColor,
                    ),
                    backgroundColor: Theme.of(context).primaryColor,
                    onPressed: () {

                      if(otpController.text.length==6){
                        verifyApi();
                      }else{
                        // showDialog(
                        //   context: context,
                        //   builder: (context) => VerificationSuccessPopup(data:'',number:mobileController.text.trim()),
                        // );
                      }
                    },
                    isLoading: isLoading,
                    title: Strings.verify.toUpperCase(),
                  ),
                  const SizedBox(height: 15),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 15),
                    child: Row(
                      mainAxisSize: MainAxisSize.max,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const CustomText(
                          text: "Haven't Received OTP? ",
                          fontSize: 10,
                          fontWeight: FontWeight.w400,
                        ),
                        InkWell(
                          borderRadius: BorderRadius.circular(20),
                          onTap: !_animationController!.isCompleted?null:(){
                           sendOtp();
                          },
                          child:CustomText(
                            text: ' Resend ',
                            fontSize: 10,
                            color: !_animationController!.isCompleted?Colors.grey:AppColors.primary,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Visibility(
                          visible: _animationController!.status==AnimationStatus.forward,
                          child: Countdown(
                            animation: StepTween(
                              begin: levelClock, // THIS IS A USER ENTERED NUMBER
                              end: 0,
                            ).animate(_animationController!),
                          ),
                        ),
                      ],

                    ),
                  ),
                ],
              ),
              // ],
              // ),
            ),
             crossFadeState: isSecond?CrossFadeState.showSecond:CrossFadeState.showFirst,
          ),
        ),
      ),
    );
  }

  void loginApi() async {
    // Future.delayed(Duration(seconds: 3), () {
    //   setState(() {
    //     otpController.text="578456";
    //   });
    // }).then((v){
    //
    //   // Get.to(()=> VerificationSuccessPopup(number: mobileController.text));
    //
    // });
    final res = await httpServices.loginApi(
      mobile: mobileController.text.trim(),
    );
    if(res!=null && res.success==true){
      setState(() {
        isSecond=true;
        isLoading=false;
        clientId=res.data!.sId!;
        focusNodeOtp.requestFocus();
      });
      _listenSmsCode();
      Utils.showToast("OTP sent successfully.");
    }else{
      print("objeckktOnelse");
      Utils.showToast("${res?.message}");
      setState(() {
        isLoading=false;
      });
    }

  }
  void verifyApi() async {
    setState(() {
      isLoading=true;
    });

    final res = await httpServices.verifyOtpApi(
      clientId: clientId,
      otp: otpController.text.trim(),
    );

    if(res!=null && res.success==true){
      print("verify-OnRes--${res.success}-/--${res.data?.toJson()}");
      var controller=Get.put(ProfileController());

      setState(() {
        isVerified=true;
        box.write("token", res.data?.accessToken);
        box.write("userId", res.data?.user?.id);
        box.write("phone", res.data?.user?.mobileNo);
        box.write("name", res.data?.user?.fullName??"");
        box.write("email", res.data?.user?.email ?? "");
        box.write("dob", res.data?.user?.dob??"");
        box.write("wallet", res.data?.user?.wallet??"");
        box.write("isVerified",isVerified);
        isLoading=false;
         controller.getProfile();


      });
      showDialog(
        context: context,
        builder: (context) => VerificationSuccessPopup(data:res.data?.user ?? User.fromJson(
            {"":""}),number:mobileController.text.trim()),
      );
      // if(res.data?.user?.fullName != null){
      //   Navigator.push(context, MaterialPageRoute(builder: (context)=> const MyHomePage(index: 0,)));
      //
      // }else{
      //   Navigator.push(context, MaterialPageRoute(builder: (context)=> EditProfile(mobileController.text.trim())));
      //
      // }
      Utils.showToast("${res.message}");
    }else{
      setState(() {
        isLoading=false;
      });
    }
    Utils.showToast("${res?.message}");
    otpController.clear();
  }


  void sendOtp() {
    setState(() {
      levelClock = 1 * 60;
      isLoading=true;
    });
    _animationController!.reset();
    _animationController!.forward();

    loginApi();
  }
}

class Countdown extends AnimatedWidget {
  Countdown({super.key, required this.animation})
      : super(listenable: animation);
  Animation<int> animation;

  @override
  build(BuildContext context) {
    Duration clockTimer = Duration(seconds: animation.value);
    String timerText =
        '(${clockTimer.inMinutes.remainder(60).toString()}:${clockTimer.inSeconds.remainder(60).toString().padLeft(2, '0')})';
    return Text(
      timerText,
      style: TextStyle(
        fontSize: 18,
        color: Theme.of(context).primaryColor,
      ),
    );
  }
}
