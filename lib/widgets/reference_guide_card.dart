import 'package:flutter/material.dart';
import '../models/category.dart';

class ReferenceGuideCard extends StatefulWidget {
  final UnitType type;
  final bool isArabic;

  const ReferenceGuideCard({
    super.key,
    required this.type,
    required this.isArabic,
  });

  @override
  State<ReferenceGuideCard> createState() => _ReferenceGuideCardState();
}

class _ReferenceGuideCardState extends State<ReferenceGuideCard> {
  bool _isExpanded = false;

  /// Compiles local guidelines arrays based on language and current unit category.
  List<String> _getReferenceLines() {
    switch (widget.type) {
      case UnitType.length:
        return widget.isArabic
            ? [
                'من كبير لصغير:',
                '• 1 ميل = 1.609 كيلومتر',
                '• 1 كيلومتر = 1000 متر',
                '• 1 يارد = 3 قدم',
                '• 1 متر = 1.093 يارد',
                '• 1 متر = 3.281 قدم',
                '• 1 قدم = 12 بوصة',
                '• 1 بوصة = 2.54 سنتيمتر',
                '• 1 سنتيمتر = 10 مليمتر',
                'من صغير لكبير:',
                '• 1 مليمتر = 0.1 سنتيمتر',
                '• 1 سنتيمتر = 0.393 بوصة',
                '• 1 بوصة = 0.083 قدم',
                '• 1 قدم = 0.304 متر',
                '• 1 متر = 0.001 كيلومتر'
              ]
            : [
                'From Large to Small:',
                '• 1 Mile = 1.609 Kilometers',
                '• 1 Kilometer = 1000 Meters',
                '• 1 Yard = 3 Feet',
                '• 1 Meter = 1.093 Yards',
                '• 1 Meter = 3.281 Feet',
                '• 1 Foot = 12 Inches',
                '• 1 Inch = 2.54 Centimeters',
                '• 1 Centimeter = 10 Millimeters',
                'From Small to Large:',
                '• 1 Millimeter = 0.1 Centimeter',
                '• 1 Centimeter = 0.393 Inch',
                '• 1 Inch = 0.083 Foot',
                '• 1 Foot = 0.304 Meter',
                '• 1 Meter = 0.001 Kilometer'
              ];
      case UnitType.mass:
        return widget.isArabic
            ? [
                'من كبير لصغير:',
                '• 1 طن متري = 1000 كيلوجرام',
                '• 1 كيلوجرام = 2.204 باوند',
                '• 1 كيلوجرام = 1000 جرام',
                '• 1 باوند = 16 أونصة',
                '• 1 جرام = 1000 مليجرام',
                'من صغير لكبير:',
                '• 1 مليجرام = 0.001 جرام',
                '• 1 جرام = 0.001 كيلوجرام',
                '• 1 أونصة = 0.062 باوند',
                '• 1 باوند = 0.453 كيلوجرام',
                '• 1 كيلوجرام = 0.001 طن متري'
              ]
            : [
                'From Large to Small:',
                '• 1 Metric Ton = 1000 Kilograms',
                '• 1 Kilogram = 2.204 Pounds',
                '• 1 Kilogram = 1000 Grams',
                '• 1 Pound = 16 Ounces',
                '• 1 Gram = 1000 Milligrams',
                'From Small to Large:',
                '• 1 Milligram = 0.001 Gram',
                '• 1 Gram = 0.001 Kilogram',
                '• 1 Ounce = 0.062 Pound',
                '• 1 Pound = 0.453 Kilogram',
                '• 1 Kilogram = 0.001 Metric Ton'
              ];
      case UnitType.temperature:
        return widget.isArabic
            ? [
                'معادلات التحويل الأساسية:',
                '• من سيليسيوس إلى فهرنهايت = (القيمة × 9/5) + 32',
                '• من سيليسيوس إلى كلفن = القيمة + 273.15',
                '• من فهرنهايت إلى سيليسيوس = (القيمة - 32) × 5/9',
                '• من فهرنهايت إلى كلفن = ((القيمة - 32) × 5/9) + 273.15',
                '• من كلفن إلى سيليسيوس = القيمة - 273.15',
                '• من كلفن إلى فهرنهايت = ((القيمة - 273.15) × 9/5) + 32'
              ]
            : [
                'Conversion Equations:',
                '• From Celsius to Fahrenheit = (Value × 9/5) + 32',
                '• From Celsius to Kelvin = Value + 273.15',
                '• From Fahrenheit to Celsius = (Value - 32) × 5/9',
                '• From Fahrenheit to Kelvin = ((Value - 32) × 5/9) + 273.15',
                '• From Kelvin to Celsius = Value - 273.15',
                '• From Kelvin to Fahrenheit = ((Value - 273.15) × 9/5) + 32'
              ];
      case UnitType.speed:
        return widget.isArabic
            ? [
                'من كبير لصغير:',
                '• 1 عقدة = 1.852 كم/ساعة',
                '• 1 ميل/ساعة = 1.609 كم/ساعة',
                '• 1 متر/ثانية = 3.6 كم/ساعة',
                'من صغير لكبير:',
                '• 1 كم/ساعة = 0.277 متر/ثانية',
                '• 1 كم/ساعة = 0.621 ميل/ساعة',
                '• 1 كم/ساعة = 0.539 عقدة'
              ]
            : [
                'From Large to Small:',
                '• 1 Knot = 1.852 km/h',
                '• 1 mph = 1.609 km/h',
                '• 1 m/s = 3.6 km/h',
                'From Small to Large:',
                '• 1 km/h = 0.277 m/s',
                '• 1 km/h = 0.621 mph',
                '• 1 km/h = 0.539 Knot'
              ];
      case UnitType.force:
        return widget.isArabic
            ? [
                'من كبير لصغير:',
                '• 1 كجم قوة = 9.806 نيوتن',
                '• 1 كجم قوة = 2.204 باوند قوة',
                '• 1 باوند قوة = 4.448 نيوتن',
                'من صغير لكبير:',
                '• 1 نيوتن = 0.224 باوند قوة',
                '• 1 نيوتن = 0.101 كجم قوة',
                '• 1 باوند قوة = 0.453 كجم قوة'
              ]
            : [
                'From Large to Small:',
                '• 1 kg force = 9.806 Newtons',
                '• 1 kg force = 2.204 pound force',
                '• 1 pound force = 4.448 Newtons',
                'From Small to Large:',
                '• 1 Newton = 0.224 pound force',
                '• 1 Newton = 0.101 kg force',
                '• 1 pound force = 0.453 kg force'
              ];
      case UnitType.pressure:
        return widget.isArabic
            ? [
                'من كبير لصغير:',
                '• 1 ضغط جوي = 1.013 بار',
                '• 1 ضغط جوي = 14.695 رطل/بوصة مربعة',
                '• 1 ضغط جوي = 101325 باسكال',
                '• 1 بار = 14.503 رطل/بوصة مربعة',
                '• 1 بار = 100000 باسكال',
                '• 1 رطل/بوصة مربعة = 6894.75 باسكال',
                'من صغير لكبير:',
                '• 1 باسكال = 0.00014 رطل/بوصة مربعة',
                '• 1 باسكال = 0.00001 بار',
                '• 1 باسكال = 0.000009 ضغط جوي'
              ]
            : [
                'From Large to Small:',
                '• 1 Atmosphere = 1.013 Bars',
                '• 1 Atmosphere = 14.695 PSI',
                '• 1 Atmosphere = 101325 Pascals',
                '• 1 Bar = 14.503 PSI',
                '• 1 Bar = 100000 Pascals',
                '• 1 PSI = 6894.75 Pascals',
                'From Small to Large:',
                '• 1 Pascal = 0.00014 PSI',
                '• 1 Pascal = 0.00001 Bar',
                '• 1 Pascal = 0.000009 Atmosphere'
              ];
      case UnitType.density:
        return widget.isArabic
            ? [
                'من كبير لصغير:',
                '• 1 باوند/قدم مكعب = 16.018 كجم/متر مكعب',
                '• 1 باوند/قدم مكعب = 16.018 جرام/لتر',
                '• 1 كجم/متر مكعب = 1 جرام/لتر',
                'من صغير لكبير:',
                '• 1 جرام/لتر = 1 كجم/متر مكعب',
                '• 1 كجم/متر مكعب = 0.062 باوند/قدم مكعب'
              ]
            : [
                'From Large to Small:',
                '• 1 lb/ft³ = 16.018 kg/m³',
                '• 1 lb/ft³ = 16.018 g/L',
                '• 1 kg/m³ = 1 g/L',
                'From Small to Large:',
                '• 1 g/L = 1 kg/m³',
                '• 1 kg/m³ = 0.062 lb/ft³'
              ];
      case UnitType.area:
        return widget.isArabic
            ? [
                'من كبير لصغير:',
                '• 1 ميل مربع = 2.589 كيلومتر مربع',
                '• 1 ميل مربع = 640 فدان',
                '• 1 كيلومتر مربع = 100 هكتار',
                '• 1 كيلومتر مربع = 247.1 فدان',
                '• 1 كيلومتر مربع = 1000000 متر مربع',
                '• 1 هكتار = 2.471 فدان',
                '• 1 هكتار = 10000 متر مربع',
                '• 1 فدان = 4046.85 متر مربع',
                '• 1 متر مربع = 10.763 قدم مربع',
                'من صغير لكبير:',
                '• 1 قدم مربع = 0.092 متر مربع',
                '• 1 متر مربع = 0.00024 فدان',
                '• 1 متر مربع = 0.0001 هكتار',
                '• 1 متر مربع = 0.000001 كيلومتر مربع'
              ]
            : [
                'From Large to Small:',
                '• 1 Square Mile = 2.589 Square Kilometers',
                '• 1 Square Mile = 640 Acres',
                '• 1 Square Kilometer = 100 Hectares',
                '• 1 Square Kilometer = 247.1 Acres',
                '• 1 Square Kilometer = 1000000 Square Meters',
                '• 1 Hectare = 2.471 Acres',
                '• 1 Hectare = 10000 Square Meters',
                '• 1 Acre = 4046.85 Square Meters',
                '• 1 Square Meter = 10.763 Square Feet',
                'From Small to Large:',
                '• 1 Square Foot = 0.092 Square Meter',
                '• 1 Square Meter = 0.00024 Acre',
                '• 1 Square Meter = 0.0001 Hectare',
                '• 1 Square Meter = 0.000001 Square Kilometer'
              ];
      case UnitType.volume:
        return widget.isArabic
            ? [
                'من كبير لصغير:',
                '• 1 متر مكعب = 35.314 قدم مكعب',
                '• 1 متر مكعب = 264.17 جالون',
                '• 1 متر مكعب = 1000 لتر',
                '• 1 قدم مكعب = 7.481 جالون',
                '• 1 قدم مكعب = 28.316 لتر',
                '• 1 جالون = 3.785 لتر',
                '• 1 لتر = 1000 مليلتر',
                'من صغير لكبير:',
                '• 1 مليلتر = 0.001 لتر',
                '• 1 لتر = 0.264 جالون',
                '• 1 لتر = 0.035 قدم مكعب',
                '• 1 لتر = 0.001 متر مكعب'
              ]
            : [
                'From Large to Small:',
                '• 1 Cubic Meter = 35.314 Cubic Feet',
                '• 1 Cubic Meter = 264.17 Gallons',
                '• 1 Cubic Meter = 1000 Liters',
                '• 1 Cubic Foot = 7.481 Gallons',
                '• 1 Cubic Foot = 28.316 Liters',
                '• 1 Gallon = 3.785 Liters',
                '• 1 Liter = 1000 Milliliters',
                'From Small to Large:',
                '• 1 Milliliter = 0.001 Liter',
                '• 1 Liter = 0.264 Gallon',
                '• 1 Liter = 0.035 Cubic Foot',
                '• 1 Liter = 0.001 Cubic Meter'
              ];
      case UnitType.time:
        return widget.isArabic
            ? [
                'من كبير لصغير:',
                '• 1 سنة = 52 أسبوع',
                '• 1 سنة = 365 يوم',
                '• 1 أسبوع = 7 أيام',
                '• 1 يوم = 24 ساعة',
                '• 1 ساعة = 60 دقيقة',
                '• 1 دقيقة = 60 ثانية',
                'من صغير لكبير:',
                '• 1 ثانية = 0.016 دقيقة',
                '• 1 دقيقة = 0.016 ساعة',
                '• 1 ساعة = 0.041 يوم',
                '• 1 يوم = 0.142 أسبوع',
                '• 1 يوم = 0.0027 سنة'
              ]
            : [
                'From Large to Small:',
                '• 1 Year = 52 Weeks',
                '• 1 Year = 365 Days',
                '• 1 Week = 7 Days',
                '• 1 Day = 24 Hours',
                '• 1 Hour = 60 Minutes',
                '• 1 Minute = 60 Seconds',
                'From Small to Large:',
                '• 1 Second = 0.016 Minute',
                '• 1 Minute = 0.016 Hour',
                '• 1 Hour = 0.041 Day',
                '• 1 Day = 0.142 Week',
                '• 1 Day = 0.0027 Year'
              ];
      case UnitType.energy:
        return widget.isArabic
            ? [
                'من كبير لصغير:',
                '• 1 كيلوواط ساعي = 3600000 جول',
                '• 1 كيلوواط ساعي = 860420 سعر حراري',
                '• 1 سعر حراري = 4.184 جول',
                '• 1 جول = 6.241 ضرب 10 اس 18 إلكترون فولت',
                'من صغير لكبير:',
                '• 1 إلكترون فولت = 1.602 ضرب 10 اس سالب 19 جول',
                '• 1 جول = 0.239 سعر حراري',
                '• 1 جول = 2.777 ضرب 10 اس سالب 7 كيلوواط ساعي'
              ]
            : [
                'From Large to Small:',
                '• 1 Kilowatt Hour = 3600000 Joules',
                '• 1 Kilowatt Hour = 860420 Calories',
                '• 1 Calorie = 4.184 Joules',
                '• 1 Joule = 6.241 e18 Electron Volts',
                'From Small to Large:',
                '• 1 Electron Volt = 1.602 e-19 Joules',
                '• 1 Joule = 0.239 Calorie',
                '• 1 Joule = 2.777 e-7 Kilowatt Hours'
              ];
      case UnitType.torque:
        return widget.isArabic
            ? [
                'من كبير لصغير:',
                '• 1 كجم قوة متر = 9.806 نيوتن متر',
                '• 1 كجم قوة متر = 7.233 رطل قدم',
                '• 1 نيوتن متر = 0.737 رطل قدم',
                'من صغير لكبير:',
                '• 1 رطل قدم = 1.355 نيوتن متر',
                '• 1 رطل قدم = 0.138 كجم قوة متر',
                '• 1 نيوتن متر = 0.101 كجم قوة متر'
              ]
            : [
                'From Large to Small:',
                '• 1 kg force meter = 9.806 Newton Meters',
                '• 1 kg force meter = 7.233 Pound Force Feet',
                '• 1 Newton Meter = 0.737 Pound Force Feet',
                'From Small to Large:',
                '• 1 Pound Force Feet = 1.355 Newton Meters',
                '• 1 Pound Force Feet = 0.138 kg force meter',
                '• 1 Newton Meter = 0.101 kg force meter'
              ];
      case UnitType.digital:
        return widget.isArabic
            ? [
                'من كبير لصغير:',
                '• 1 تيرابايت = 1024 جيجابايت',
                '• 1 جيجابايت = 1024 ميجابايت',
                '• 1 ميجابايت = 1024 كيلوبايت',
                '• 1 كيلوبايت = 1024 بايت',
                'من صغير لكبير:',
                '• 1 بايت = 0.00097 كيلوبايت',
                '• 1 كيلوبايت = 0.00097 ميجابايت',
                '• 1 ميجابايت = 0.00097 جيجابايت',
                '• 1 جيجابايت = 0.00097 تيرابايت'
              ]
            : [
                'From Large to Small:',
                '• 1 Terabyte = 1024 Gigabytes',
                '• 1 Gigabyte = 1024 Megabytes',
                '• 1 Megabyte = 1024 Kilobytes',
                '• 1 Kilobyte = 1024 Bytes',
                'From Small to Large:',
                '• 1 Byte = 0.00097 Kilobyte',
                '• 1 Kilobyte = 0.00097 Megabyte',
                '• 1 Megabyte = 0.00097 Gigabyte',
                '• 1 Gigabyte = 0.00097 Terabyte'
              ];
      case UnitType.fuel:
        return widget.isArabic
            ? [
                'طبيعة حسابات استهلاك الوقود:',
                '• التحويل بين ميل/جالون و كم/لتر تحويل طردي (مباشر)',
                '• 1 كم/لتر = 2.352 ميل/جالون',
                '• 1 ميل/جالون = 0.425 كم/لتر',
                '• التحويل إلى لتر/100كم يعتمد على معادلة عكسية:',
                '• لتر/100كم = 235.21 / ميل/جالون',
                '• لتر/100كم = 100 / كم/لتر'
              ]
            : [
                'Nature of Fuel Consumption:',
                '• Conversion between mpg and km/L is direct proportions',
                '• 1 km/L = 2.352 mpg',
                '• 1 mpg = 0.425 km/L',
                '• Conversion to L/100km uses inverse formula:',
                '• L/100km = 235.21 / mpg',
                '• L/100km = 100 / km/L'
              ];
      case UnitType.power:
        return widget.isArabic
            ? [
                'من كبير لصغير:',
                '• 1 كيلوواط = 1000 واط',
                '• 1 كيلوواط = 1.341 حصان ميكانيكي',
                '• 1 كيلوواط = 1.359 حصان متري',
                '• 1 حصان ميكانيكي = 1.013 حصان متري',
                '• 1 حصان ميكانيكي = 745.7 واط',
                '• 1 حصان متري = 735.5 واط',
                'من صغير لكبير:',
                '• 1 واط = 0.001 كيلوواط',
                '• 1 واط = 0.00134 حصان ميكانيكي',
                '• 1 حصان متري = 0.986 حصان ميكانيكي',
                '• 1 حصان ميكانيكي = 0.745 كيلوواط'
              ]
            : [
                'From Large to Small:',
                '• 1 Kilowatt = 1000 Watts',
                '• 1 Kilowatt = 1.341 Mechanical Horsepower',
                '• 1 Kilowatt = 1.359 Metric Horsepower',
                '• 1 Mechanical Horsepower = 1.013 Metric Horsepower',
                '• 1 Mechanical Horsepower = 745.7 Watts',
                '• 1 Metric Horsepower = 735.5 Watts',
                'From Small to Large:',
                '• 1 Watt = 0.001 Kilowatt',
                '• 1 Watt = 0.00134 Mechanical Horsepower',
                '• 1 Metric Horsepower = 0.986 Mechanical Horsepower',
                '• 1 Mechanical Horsepower = 0.745 Kilowatt'
              ];
      case UnitType.substance:
        return widget.isArabic
            ? [
                'من كبير لصغير:',
                '• 1 كيلومول = 1000 مول',
                '• 1 مول = 1000 مليمول',
                'من صغير لكبير:',
                '• 1 مليمول = 0.001 مول',
                '• 1 مول = 0.001 كيلومول'
              ]
            : [
                'From Large to Small:',
                '• 1 Kilomole = 1000 Moles',
                '• 1 Mole = 1000 Millimoles',
                'From Small to Large:',
                '• 1 Millimole = 0.001 Mole',
                '• 1 Mole = 0.001 Kilomole'
              ];
      case UnitType.angle:
        return widget.isArabic
            ? [
                'من كبير لصغير:',
                '• 1 دورة = 360 درجة',
                '• 1 دورة = 400 غراد',
                '• 1 دورة = 6.283 راديان (2 طاء)',
                '• 1 راديان = 57.295 درجة',
                '• 1 راديان = 63.661 غراد',
                '• 1 غراد = 0.9 درجة',
                'من صغير لكبير:',
                '• 1 درجة = 1.111 غراد',
                '• 1 درجة = 0.017 راديان',
                '• 1 درجة = 0.0027 دورة'
              ]
            : [
                'From Large to Small:',
                '• 1 Turn = 360 Degrees',
                '• 1 Turn = 400 Gradians',
                '• 1 Turn = 6.283 Radians (2 Pi)',
                '• 1 Radian = 57.295 Degrees',
                '• 1 Radian = 63.661 Gradians',
                '• 1 Gradian = 0.9 Degrees',
                'From Small to Large:',
                '• 1 Degree = 1.111 Gradians',
                '• 1 Degree = 0.017 Radian',
                '• 1 Degree = 0.0027 Turn'
              ];
      case UnitType.numeralSystem:
        return widget.isArabic
            ? [
                'آلية تحويل أنظمة الحساب الرقمي:',
                '• العشري (Decimal): يعتمد الأساس 10 (الأرقام من 0 إلى 9).',
                '• الثنائي (Binary): يعتمد الأساس 2 (الأرقام 0 و 1 فقط).',
                '• الثماني (Octal): يعتمد الأساس 8 (الأرقام من 0 إلى 7).',
                '• للتحويل اليدوي المرجعي:',
                '• من عشري إلى ثنائي أو ثماني: نقسم العدد متتالياً على 2 أو 8 ونأخذ باقي القسمة من الأسفل للأعلى.',
                '• من ثنائي أو ثماني إلى عشري: نضرب كل خانة في قيمة الأس المقابل للأساس (2 أو 8) حسب ترتيبها.'
              ]
            : [
                'Mechanism of Numeral Systems Conversion:',
                '• Decimal: Base 10 (numbers 0 to 9).',
                '• Binary: Base 2 (numbers 0 and 1).',
                '• Octal: Base 8 (numbers 0 to 7).',
                '• For manual verification:',
                '• From Decimal to Binary/Octal: Successive division by 2 or 8, writing remainders from bottom to top.',
                '• From Binary/Octal to Decimal: Multiply each digit by its positional weight (powers of 2 or 8).'
              ];
      case UnitType.currency:
        return widget.isArabic
            ? [
                'طبيعة حسابات أسعار الصرف للعملات:',
                '• يتم الاعتماد على الأسعار الحية المباشرة من السيرفر الأول المجاني والسريع.',
                '• الأسعار لحظية بالكامل وتحدث تلقائياً فور توفر اتصال بالإنترنت.',
                '• يُستخدم الدولار الأمريكي (USD) كقاعدة وسيطة للتحويل الدقيق بين العملات العالمية.'
              ]
            : [
                'Nature of Currency Exchange Rates:',
                '• Relies on instant, live rates fetched directly from the fast, free core server.',
                '• Rates are completely real-time and update automatically with internet connection.',
                '• The US Dollar (USD) serves as the base intermediary for precise global conversions.'
              ];
      case UnitType.gold:
        return widget.isArabic
            ? [
                'طبيعة حسابات البورصة العالمية للذهب:',
                '• يتم جلب الأسعار لايف وحصرياً من البورصة العالمية عبر GoldAPI.',
                '• الحسابات تفصل بدقة بين سعر الشراء (Ask) وسعر البيع (Bid).',
                '• 1 أونصة عالمية (أوقية تروي) تعادل بالتمام 31.1034768 جرام من عيار 24.',
                '• يتم تسعير الأعيرة والجرامات والعملات بالتكامل اللحظي بناءً على السعر العالمي للأونصة بالدولار.'
              ]
            : [
                'Nature of Global Gold Board Calculations:',
                '• Live rates are exclusively retrieved from the global market via GoldAPI.',
                '• Calculations accurately separate the Buying price (Ask) and Selling price (Bid).',
                '• 1 Global Troy Ounce equals exactly 31.1034768 Grams of 24K gold.',
                '• Karats, grams, and currencies are dynamically evaluated based on the live USD global ounce rate.'
              ];
      default:
        return widget.isArabic
            ? ['تعتمد الحسابات على الثوابت القياسية.']
            : ['Calculations depend on standard constants.'];
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      color: isDark ? Colors.grey[850] : Colors.white,
      child: Column(
        children: [
          InkWell(
            onTap: () {
              setState(() {
                _isExpanded = !_isExpanded;
              });
            },
            borderRadius: BorderRadius.circular(12),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                children: [
                  Icon(
                    Icons.calculate_outlined,
                    color: isDark ? Colors.purpleAccent : Colors.deepPurple,
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      widget.isArabic
                          ? 'كيف نقوم بالتحويل؟ (دليل المراجعة)'
                          : 'How do we convert? (Reference Guide)',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                        color: isDark ? Colors.white : Colors.black87,
                      ),
                    ),
                  ),
                  Icon(
                    _isExpanded
                        ? Icons.keyboard_arrow_down
                        : (widget.isArabic
                            ? Icons.keyboard_arrow_left
                            : Icons.keyboard_arrow_right),
                    color: isDark ? Colors.purpleAccent : Colors.deepPurple,
                  ),
                ],
              ),
            ),
          ),
          AnimatedCrossFade(
            firstChild: const SizedBox.shrink(),
            secondChild: Padding(
              padding: const EdgeInsets.fromLTRB(16.0, 0, 16.0, 16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: _getReferenceLines().map((line) {
                  final isHeader = line.startsWith('من ') ||
                      line.startsWith('From ') ||
                      line.startsWith('آلية ') ||
                      line.startsWith('طبيعة ') ||
                      line.startsWith('معادلات ') ||
                      line.startsWith('Mechanism ') ||
                      line.startsWith('Nature ') ||
                      line.startsWith('Conversion ');
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 4.0),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (!isHeader)
                          Icon(
                            //  Renders direction arrows dynamically depending on active language direction parameters.
                            widget.isArabic
                                ? Icons.subdirectory_arrow_left
                                : Icons.subdirectory_arrow_right,
                            color: isDark
                                ? Colors.purpleAccent
                                : Colors.deepPurple,
                            size: 16,
                          ),
                        if (!isHeader) const SizedBox(width: 6),
                        Expanded(
                          child: Text(
                            line,
                            style: TextStyle(
                              fontSize: isHeader ? 15 : 14,
                              height: 1.3,
                              fontWeight:
                                  isHeader ? FontWeight.bold : FontWeight.w500,
                              color: isHeader
                                  ? (isDark
                                      ? Colors.purpleAccent
                                      : Colors.deepPurple)
                                  : (isDark ? Colors.white : Colors.black87),
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                }).toList(),
              ),
            ),
            crossFadeState: _isExpanded
                ? CrossFadeState.showSecond
                : CrossFadeState.showFirst,
            duration: const Duration(milliseconds: 200),
          ),
        ],
      ),
    );
  }
}
