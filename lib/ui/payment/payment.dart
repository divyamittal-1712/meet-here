import 'package:base_flutter/constants/colors.dart';
import 'package:base_flutter/ui/common/app_btn.dart';
import 'package:base_flutter/ui/common/text_view.dart';
import 'package:flutter/material.dart';

class PaymentScreen extends StatefulWidget {
  const PaymentScreen({super.key});

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  bool isSuccess=true;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
          backgroundColor: Colors.white,
          centerTitle: true,
          elevation: 0,
          leading: Padding(
            padding: const EdgeInsets.only(left: 16),
            child: GestureDetector(
              onTap: () => Navigator.pop(context),
              child: const CircleAvatar(
                backgroundColor: Color(0xFFF1F1F8),
                radius: 16,
                child: Icon(Icons.arrow_back_ios, size: 16, color: Colors.black),
              ),
            ),
          ),
          title: TextView(text: "MEETHERE+ ",size: 16,weight: FontWeight.w500,),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(
            child: SizedBox(
              height: 168,
              child: isSuccess? Image.asset("assets/images/payment_successful.png",fit: BoxFit.cover,):Image.asset("assets/images/payment_unsuccessful.png",fit: BoxFit.cover,),

            ),
            
          ),
          SizedBox(height: 15,),
          TextView(text: isSuccess? "Payment Successful!":"Something went wrong!",size: 26,color: isSuccess? AppColors.greenColor:AppColors.redColor,weight: FontWeight.bold,),
          SizedBox(height: 10,),
          TextView(text: isSuccess? "Your premium subscription has been activated\nsuccessfully. Welcome to MeetHere+!":"Your premium subscription has been not\ncompleted due to some issue.",size: 12,color: AppColors.gray83,textAlign: TextAlign.center,),
          SizedBox(height: 20,),
          Container(
            height:190,
            width: 331,
            decoration: BoxDecoration(
              color: AppColors.listTileColor,
              borderRadius:   BorderRadius.circular(16),
            ),
            child: Padding(padding: const EdgeInsets.symmetric(horizontal: 16,vertical: 16),child: Column(children: [
              Row(
                children: [
                  TextView(text: "Order ID",weight: FontWeight.w700,size: 14,),
                  SizedBox(width: 10,),
                  TextView(text:"#M32423F",color: AppColors.primaryColor,size: 14,weight: FontWeight.w400,)
                ],
              ),
              SizedBox(height:10),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  TextView(text: "Plan",weight: FontWeight.w400,size: 14,),TextView(text: "1 month premium",weight: FontWeight.w400,size: 14,)
                ],
              ),
              SizedBox(height:15),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  TextView(text: "Amount Paid",weight: FontWeight.w400,size: 14,),TextView(text: isSuccess? "\$35.49":"Pending",weight: FontWeight.w700,size: 14,color: AppColors.primaryColor,)
                ],
              ),
              SizedBox(height:10),
              Divider(color: AppColors.whiteE9,),
              SizedBox(height:10),
              isSuccess? Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  TextView(text: "Valid until",weight: FontWeight.w700,size: 14,),TextView(text: "Jan 12, 2025",weight: FontWeight.w700,size: 14,)
                ],
              ):TextView(text: "If the amount is debited from your payment method\nit will be refunded in 24 hours.",size: 12,weight: FontWeight.w500,color: AppColors.gray80,),
            ],
            ),
    
            ),
          ),
          SizedBox(height: 170,),
          AppButton(
            text: isSuccess? "CONTINUE CONNECTING":"TRY AGAIN",
            height: 56,
            width: 370,
            onPressed: () {
              // Add your verification logic here

            }
          ),
        ],
      ),
    );
  }
}
