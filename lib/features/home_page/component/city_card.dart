import 'package:flutter/material.dart';
import 'package:travel_app/core/component/navigator.dart';
import 'package:travel_app/core/constant/color.dart';
import 'package:travel_app/core/constant/screen_size.dart';
import 'package:travel_app/features/country_detiles/country_detiles.dart';
import 'package:travel_app/features/home_page/model/governorates_model.dart';

class CityCard extends StatelessWidget {
  GovernorateModel governorates;
   CityCard({super.key , required this.governorates});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap:(){
        navigatTo(context: context, page: CountryDetiles(id: governorates.id!,));
      },

      child: Container(
        width: screenWidth(context)*0.45,
        child: Card(
          elevation: 0.5,
          clipBehavior: Clip.hardEdge,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                clipBehavior: Clip.hardEdge,
                height: screenHeight(context) * 0.25,
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.vertical(top: Radius.circular(5))
                ),
                child: Stack(
                  children: [
                    Image.network(
                      governorates.imageUrl??'',
                      fit: BoxFit.cover,
                      height: screenHeight(context)*0.25,
                      width: double.infinity,
                    ),
                    Positioned.fill(
                      child: Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.bottomCenter,
                            end: Alignment.topCenter,
                            colors: [
                              Colors.black.withOpacity(0.5),
                              Colors.transparent,
                            ],
                          ),
                        ),
                      ),
                    ),
                    // اسم المحافظة

                  ],
                ),
              ),
              SizedBox(height: 5,),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 5.0),
                  child: Text("${governorates.name}",style: Theme.of(context).textTheme.titleSmall?.copyWith(color: mainColor),overflow: TextOverflow.ellipsis,),
                ),
              ),

            ],
          ),
        ),
      ),
    );
  }
}
