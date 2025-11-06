import 'package:endless_task/controllers/appointment_controller.dart';
import 'package:endless_task/screens/appointment_detail_screen.dart';
import 'package:endless_task/utils/app_colors.dart';
import 'package:endless_task/utils/app_fonts.dart';
import 'package:endless_task/utils/app_images.dart';
import 'package:endless_task/widgets/appointment_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class AppointmentScreen extends StatelessWidget {
  AppointmentScreen({super.key});

  AppointmentController appointmentController = Get.put(
    AppointmentController(),
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        height: 1.sh,
        width: 1.sw,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [AppColors.primaryColor, AppColors.whiteColor],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 15.w),
          child: Column(
            children: [
              70.verticalSpace,
              Row(
                children: [
                  Image.asset(
                    AppImages.backIcon,
                    height: 33.h,
                    fit: BoxFit.fill,
                  ),
                  10.horizontalSpace,
                  Text(
                    "Appointments",
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 23.sp,
                      fontWeight: FontWeight.w800,
                      fontFamily: AppFonts.jakartaBold,
                    ),
                  ),
                ],
              ),
              30.verticalSpace,
              Container(
                height: 60.h,
                width: 1.sw,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(14.sp),
                  color: Colors.white,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Obx(
                      () => InkWell(
                        onTap: () {
                          appointmentController.appointmentType.value =
                              "upcoming";
                        },
                        child: Container(
                          height: 60.h,
                          width: 0.455.sw,
                          decoration: BoxDecoration(
                            color:
                                appointmentController.appointmentType.value ==
                                        "upcoming"
                                    ? AppColors.blueColor
                                    : Colors.white,
                            borderRadius: BorderRadius.circular(14.sp),
                          ),
                          alignment: Alignment.center,
                          child: Text(
                            "Upcoming",
                            style: TextStyle(
                              color:
                                  appointmentController.appointmentType.value ==
                                          "upcoming"
                                      ? Colors.white
                                      : Colors.black,
                              fontSize: 18.sp,
                              fontWeight: FontWeight.w600,
                              fontFamily: AppFonts.jakartaMedium,
                            ),
                          ),
                        ),
                      ),
                    ),
                    Obx(
                      () => InkWell(
                        onTap: () {
                          appointmentController.appointmentType.value = "past";
                        },
                        child: Container(
                          height: 60.h,
                          width: 0.455.sw,
                          decoration: BoxDecoration(
                            color:
                                appointmentController.appointmentType.value ==
                                        "past"
                                    ? AppColors.blueColor
                                    : Colors.white,
                            borderRadius: BorderRadius.circular(14.sp),
                          ),
                          alignment: Alignment.center,
                          child: Text(
                            "Past",
                            style: TextStyle(
                              color:
                                  appointmentController.appointmentType.value ==
                                          "past"
                                      ? Colors.white
                                      : Colors.black,
                              fontSize: 18.sp,
                              fontWeight: FontWeight.w600,
                              fontFamily: AppFonts.jakartaMedium,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Obx(
                ()=> appointmentController.appointmentType.value=="upcoming"?
                Expanded(
                  child: ListView.builder(
                    padding: EdgeInsets.only(top: 20.h,bottom: 20.h),
                    itemCount: appointmentController.doctorList.length,
                    itemBuilder: (context, index) {
                      return AppointmentWidget(
                        onTap: (){Get.to(AppointmentDetailScreen(appointmentModel: appointmentController.doctorList[index]));},
                        appointmentModel: appointmentController.doctorList[index],
                      );
                    },
                  ),
                ): Expanded(
                  child: ListView.builder(
                    padding: EdgeInsets.only(top: 20.h,bottom: 20.h),
                    itemCount: appointmentController.doctorList.length,
                    itemBuilder: (context, index) {
                      return AppointmentWidget(
                        isCompleted: true,
                        onTap: (){Get.to(AppointmentDetailScreen(appointmentModel: appointmentController.doctorList[index]));},
                        appointmentModel: appointmentController.doctorList[index],
                      );
                    },
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
