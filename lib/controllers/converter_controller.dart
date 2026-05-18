import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'dart:math' as math;
import '../models/category.dart';
import '../core/constants.dart';

class ConverterController extends ChangeNotifier {
  UnitType? _currentType;
  String _fromUnit = '';
  String _toUnit = '';
  double _inputValue = 0;
  double _result = 0;

  bool _isArabic = false;
  bool _isDarkMode = false;
  List<String> _recentCategoryIds = [];

  /// Official storage map holding real-time currency conversion rates relative to USD.
  Map<String, dynamic> _currencyRates = {};
  bool _isFetchingCurrency = false;
  SharedPreferences? _prefs;

  /// Toggles between Gold Buy/Sell transactions modifying specific market margins.
  bool _isGoldSell = false;

  /// Global real-time gold evaluation parameters fetched from GoldAPI.
  double _goldAskPriceUsd = 0.0;
  double _goldBidPriceUsd = 0.0;

  UnitType? get currentType => _currentType;
  String get fromUnit => _fromUnit;
  String get toUnit => _toUnit;
  double get result => _result;
  bool get isArabic => _isArabic;
  bool get isDarkMode => _isDarkMode;
  List<String> get recentCategoryIds => _recentCategoryIds;
  bool get isFetchingCurrency => _isFetchingCurrency;
  bool get isGoldSell => _isGoldSell;

  ConverterController() {
    _initPrefs();
  }

  /// Restores user-customized adjustments (language, themes, usage logs) from physical storage.
  Future<void> _initPrefs() async {
    _prefs = await SharedPreferences.getInstance();
    _isArabic = _prefs!.getBool('is_arabic') ?? false;
    _isDarkMode = _prefs!.getBool('is_dark_mode') ?? false;
    _recentCategoryIds = _prefs!.getStringList('recent_categories') ?? [];

    final savedTypeIndex = _prefs!.getInt('last_type');
    if (savedTypeIndex != null && savedTypeIndex < categories.length) {
      _currentType = categories[savedTypeIndex].type;
      _fromUnit = _prefs!.getString('last_from') ??
          categories[savedTypeIndex].units.first;
      _toUnit = _prefs!.getString('last_to') ??
          categories[savedTypeIndex].units.first;
    }
    notifyListeners();
  }

  /// Automatically synchronizes settings into Local Storage whenever changes occur.
  void _saveSettings() {
    if (_prefs == null) return;
    _prefs!.setBool('is_arabic', _isArabic);
    _prefs!.setBool('is_dark_mode', _isDarkMode);
    _prefs!.setStringList('recent_categories', _recentCategoryIds);

    if (_currentType == null) return;
    final typeIndex = categories.indexWhere((c) => c.type == _currentType);
    _prefs!.setInt('last_type', typeIndex);
    _prefs!.setString('last_from', _fromUnit);
    _prefs!.setString('last_to', _toUnit);
  }

  void toggleLanguage() {
    _isArabic = !_isArabic;
    _saveSettings();
    notifyListeners();
  }

  void toggleDarkMode() {
    _isDarkMode = !_isDarkMode;
    _saveSettings();
    notifyListeners();
  }

  void swapUnits() {
    final temp = _fromUnit;
    _fromUnit = _toUnit;
    _toUnit = temp;
    _saveSettings();
    _convert();
  }

  void setGoldTransactionType(bool isSell) {
    _isGoldSell = isSell;
    _convert();
    notifyListeners();
  }

  /// Configures active conversion target, shifts history slots, and runs internet background synchronization.
  void setCategory(UnitType type) {
    _currentType = type;
    final cat = categories.firstWhere((c) => c.type == type);

    _recentCategoryIds.remove(cat.id);
    _recentCategoryIds.insert(0, cat.id);
    if (_recentCategoryIds.length > 5) _recentCategoryIds.removeLast();

    _fromUnit = cat.units.first;
    _toUnit = cat.units.length > 1 ? cat.units[1] : cat.units.first;
    _inputValue = 0;
    _result = 0;
    _isGoldSell = false;

    if (type == UnitType.currency || type == UnitType.gold) {
      _fetchLiveRates();
    }

    _saveSettings();
    notifyListeners();
  }

  void setFromUnit(String unit) {
    _fromUnit = unit;
    _saveSettings();
    _convert();
  }

  void setToUnit(String unit) {
    _toUnit = unit;
    _saveSettings();
    _convert();
  }

  void setInputValue(double value) {
    _inputValue = value;
    _convert();
  }

  /// Core Network Handler: Synchronizes standalone currencies via free Exchange-API and gold parameters via GoldAPI.
  Future<void> _fetchLiveRates() async {
    _isFetchingCurrency = true;
    notifyListeners();

    // 1. Fetch live currencies independently via the fast, tokenless public Exchange Server.
    try {
      final url = Uri.parse('https://open.er-api.com/v6/latest/USD');
      final response = await http.get(url);
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        _currencyRates = data['rates'];
      }
    } catch (e) {
      debugPrint("Error fetching currencies from first API: $e");
    }

    // 2. Fetch specific global gold commodities exclusively through GoldAPI.
    if (_currentType == UnitType.gold) {
      const String goldApiKey =
          "goldapi-ec2fcbeb918bf22e6db71753457f71c7-io"; // Insert GoldAPI private token here

      try {
        final url = Uri.parse('https://www.goldapi.io/api/XAU/USD');
        final response = await http.get(
          url,
          headers: {
            "x-access-token": goldApiKey,
            "Content-Type": "application/json"
          },
        );

        if (response.statusCode == 200) {
          final data = json.decode(response.body);
          _goldAskPriceUsd = data['ask'].toDouble();
          _goldBidPriceUsd = data['bid'].toDouble();
        } else {
          debugPrint("GoldAPI Error: ${response.statusCode}");
        }
      } catch (e) {
        debugPrint("Error fetching gold from GoldAPI: $e");
      }
    }

    _isFetchingCurrency = false;
    _convert();
    notifyListeners();
  }

  /// Fallback handling mechanism to fetch single currency target. Returns 0 if unreachable.
  double _getRate(String currency) {
    if (_currencyRates.isNotEmpty && _currencyRates.containsKey(currency)) {
      return _currencyRates[currency].toDouble();
    }
    return currency == 'USD' ? 1.0 : 0.0;
  }

  /// Central distribution core handling computations conditionally depending on active metrics.
  void _convert() {
    if (_currentType == null || _fromUnit.isEmpty || _toUnit.isEmpty) return;
    try {
      if (_currentType == UnitType.currency) {
        _result = _convertCurrency(_inputValue, _fromUnit, _toUnit);
      } else if (_currentType == UnitType.gold) {
        _result = _convertGold(_inputValue, _fromUnit, _toUnit);
      } else {
        _result = _manualConversion();
      }
      notifyListeners();
    } catch (e) {
      _result = 0;
      notifyListeners();
    }
  }

  /// Processes cross currency scaling calculations using USD as the base link factor.
  double _convertCurrency(double value, String from, String to) {
    final double fromRate = _getRate(from);
    final double toRate = _getRate(to);

    if (fromRate == 0.0 || toRate == 0.0) return 0.0;

    return (value / fromRate) * toRate;
  }

  /// Computes accurate gold gram values per karat using standard troy ounce parameters integrated with live currency scales.
  double _convertGold(double value, String from, String to) {
    double currentOuncePrice =
        _isGoldSell ? _goldBidPriceUsd : _goldAskPriceUsd;

    if (currentOuncePrice == 0.0) return 0.0;

    // Mathematical standard calculation parameters for 24K, 21K, and 18K gold.
    double gram24PriceUsd = currentOuncePrice / 31.1034768;
    double gram21PriceUsd = gram24PriceUsd * (21 / 24);
    double gram18PriceUsd = gram24PriceUsd * (18 / 24);

    double valueInUsd = 0;

    switch (from) {
      case 'gram24':
        valueInUsd = value * gram24PriceUsd;
        break;
      case 'gram21':
        valueInUsd = value * gram21PriceUsd;
        break;
      case 'gram18':
        valueInUsd = value * gram18PriceUsd;
        break;
      case 'ounce':
        valueInUsd = value * currentOuncePrice;
        break;
      default:
        double fromRate = _getRate(from);
        if (fromRate == 0.0) return 0.0;
        valueInUsd = value / fromRate;
    }

    switch (to) {
      case 'gram24':
        return valueInUsd / gram24PriceUsd;
      case 'gram21':
        return valueInUsd / gram21PriceUsd;
      case 'gram18':
        return valueInUsd / gram18PriceUsd;
      case 'ounce':
        return valueInUsd / currentOuncePrice;
      default:
        double toRate = _getRate(to);
        return valueInUsd * toRate;
    }
  }

  /// Manual Local Computations router handling structural scientific metric equations.
  double _manualConversion() {
    switch (_currentType) {
      case UnitType.length:
        return _convertLength(_inputValue, _fromUnit, _toUnit);
      case UnitType.mass:
        return _convertMass(_inputValue, _fromUnit, _toUnit);
      case UnitType.temperature:
        return _convertTemperature(_inputValue, _fromUnit, _toUnit);
      case UnitType.speed:
        return _convertSpeed(_inputValue, _fromUnit, _toUnit);
      case UnitType.force:
        return _convertForce(_inputValue, _fromUnit, _toUnit);
      case UnitType.pressure:
        return _convertPressure(_inputValue, _fromUnit, _toUnit);
      case UnitType.density:
        return _convertDensity(_inputValue, _fromUnit, _toUnit);
      case UnitType.area:
        return _convertArea(_inputValue, _fromUnit, _toUnit);
      case UnitType.volume:
        return _convertVolume(_inputValue, _fromUnit, _toUnit);
      case UnitType.time:
        return _convertTime(_inputValue, _fromUnit, _toUnit);
      case UnitType.energy:
        return _convertEnergy(_inputValue, _fromUnit, _toUnit);
      case UnitType.torque:
        return _convertTorque(_inputValue, _fromUnit, _toUnit);
      case UnitType.digital:
        return _convertDigital(_inputValue, _fromUnit, _toUnit);
      case UnitType.fuel:
        return _convertFuel(_inputValue, _fromUnit, _toUnit);
      case UnitType.power:
        return _convertPower(_inputValue, _fromUnit, _toUnit);
      case UnitType.substance:
        return _convertSubstance(_inputValue, _fromUnit, _toUnit);
      case UnitType.angle:
        return _convertAngle(_inputValue, _fromUnit, _toUnit);
      case UnitType.numeralSystem:
        return _convertNumeralSystem(_inputValue, _fromUnit, _toUnit);
      default:
        return 0;
    }
  }

  double _convertLength(double value, String from, String to) {
    const Map<String, double> toMeter = {
      'meters': 1,
      'kilometers': 1000,
      'miles': 1609.344,
      'feet': 0.3048,
      'inches': 0.0254,
      'centimeters': 0.01,
      'millimeters': 0.001,
      'yards': 0.9144,
    };
    const Map<String, double> fromMeter = {
      'meters': 1,
      'kilometers': 0.001,
      'miles': 1 / 1609.344,
      'feet': 1 / 0.3048,
      'inches': 1 / 0.0254,
      'centimeters': 100,
      'millimeters': 1000,
      'yards': 1 / 0.9144,
    };
    double inMeters = value * (toMeter[from] ?? 1);
    return inMeters * (fromMeter[to] ?? 1);
  }

  double _convertMass(double value, String from, String to) {
    const Map<String, double> toKg = {
      'kilograms': 1,
      'grams': 0.001,
      'milligrams': 1e-6,
      'pounds': 0.453592,
      'ounces': 0.0283495,
      'metricTons': 1000,
    };
    const Map<String, double> fromKg = {
      'kilograms': 1,
      'grams': 1000,
      'milligrams': 1e6,
      'pounds': 1 / 0.453592,
      'ounces': 1 / 0.0283495,
      'metricTons': 0.001,
    };
    double inKg = value * (toKg[from] ?? 1);
    return inKg * (fromKg[to] ?? 1);
  }

  double _convertTemperature(double value, String from, String to) {
    double inCelsius;
    switch (from) {
      case 'celsius':
        inCelsius = value;
        break;
      case 'fahrenheit':
        inCelsius = (value - 32) * 5 / 9;
        break;
      case 'kelvin':
        inCelsius = value - 273.15;
        break;
      default:
        return 0;
    }
    switch (to) {
      case 'celsius':
        return inCelsius;
      case 'fahrenheit':
        return (inCelsius * 9 / 5) + 32;
      case 'kelvin':
        return inCelsius + 273.15;
      default:
        return 0;
    }
  }

  double _convertSpeed(double value, String from, String to) {
    const Map<String, double> toMps = {
      'metersPerSecond': 1,
      'kilometersPerHour': 1 / 3.6,
      'milesPerHour': 0.44704,
      'knots': 0.514444,
    };
    const Map<String, double> fromMps = {
      'metersPerSecond': 1,
      'kilometersPerHour': 3.6,
      'milesPerHour': 1 / 0.44704,
      'knots': 1 / 0.514444,
    };
    double inMps = value * (toMps[from] ?? 1);
    return inMps * (fromMps[to] ?? 1);
  }

  double _convertForce(double value, String from, String to) {
    const Map<String, double> toNewton = {
      'newtons': 1,
      'kilogramForce': 9.80665,
      'poundForce': 4.44822,
    };
    const Map<String, double> fromNewton = {
      'newtons': 1,
      'kilogramForce': 1 / 9.80665,
      'poundForce': 1 / 4.44822,
    };
    double inN = value * (toNewton[from] ?? 1);
    return inN * (fromNewton[to] ?? 1);
  }

  double _convertPressure(double value, String from, String to) {
    const Map<String, double> toPascal = {
      'pascals': 1,
      'bars': 100000,
      'atmospheres': 101325,
      'psi': 6894.76,
    };
    const Map<String, double> fromPascal = {
      'pascals': 1,
      'bars': 1e-5,
      'atmospheres': 1 / 101325,
      'psi': 1 / 6894.76,
    };
    double inPa = value * (toPascal[from] ?? 1);
    return inPa * (fromPascal[to] ?? 1);
  }

  double _convertDensity(double value, String from, String to) {
    const Map<String, double> toKgpm3 = {
      'kilogramsPerCubicMeter': 1,
      'gramsPerLiter': 1,
      'poundsPerCubicFoot': 16.0185,
    };
    const Map<String, double> fromKgpm3 = {
      'kilogramsPerCubicMeter': 1,
      'gramsPerLiter': 1,
      'poundsPerCubicFoot': 1 / 16.0185,
    };
    double inBase = value * (toKgpm3[from] ?? 1);
    return inBase * (fromKgpm3[to] ?? 1);
  }

  double _convertArea(double value, String from, String to) {
    const Map<String, double> toSqM = {
      'squareMeters': 1,
      'squareKilometers': 1e6,
      'squareMiles': 2.58999e6,
      'squareFeet': 0.092903,
      'acres': 4046.86,
      'hectares': 10000,
    };
    const Map<String, double> fromSqM = {
      'squareMeters': 1,
      'squareKilometers': 1e-6,
      'squareMiles': 1 / 2.58999e6,
      'squareFeet': 1 / 0.092903,
      'acres': 1 / 4046.86,
      'hectares': 0.0001,
    };
    double inSqM = value * (toSqM[from] ?? 1);
    return inSqM * (fromSqM[to] ?? 1);
  }

  double _convertVolume(double value, String from, String to) {
    const Map<String, double> toCubicM = {
      'cubicMeters': 1,
      'liters': 0.001,
      'milliliters': 1e-6,
      'gallons': 0.00378541,
      'cubicFeet': 0.0283168,
    };
    const Map<String, double> fromCubicM = {
      'cubicMeters': 1,
      'liters': 1000,
      'milliliters': 1e6,
      'gallons': 1 / 0.00378541,
      'cubicFeet': 1 / 0.0283168,
    };
    double inCubicM = value * (toCubicM[from] ?? 1);
    return inCubicM * (fromCubicM[to] ?? 1);
  }

  double _convertTime(double value, String from, String to) {
    const Map<String, double> toSeconds = {
      'seconds': 1,
      'minutes': 60,
      'hours': 3600,
      'days': 86400,
      'weeks': 604800,
      'years': 31536000,
    };
    const Map<String, double> fromSeconds = {
      'seconds': 1,
      'minutes': 1 / 60,
      'hours': 1 / 3600,
      'days': 1 / 86400,
      'weeks': 1 / 604800,
      'years': 1 / 31536000,
    };
    double inSec = value * (toSeconds[from] ?? 1);
    return inSec * (fromSeconds[to] ?? 1);
  }

  double _convertEnergy(double value, String from, String to) {
    const Map<String, double> toJoules = {
      'joules': 1,
      'calories': 4.184,
      'kilowattHours': 3.6e6,
      'electronVolts': 1.60218e-19,
    };
    const Map<String, double> fromJoules = {
      'joules': 1,
      'calories': 1 / 4.184,
      'kilowattHours': 1 / 3.6e6,
      'electronVolts': 1 / 1.60218e-19,
    };
    double inJ = value * (toJoules[from] ?? 1);
    return inJ * (fromJoules[to] ?? 1);
  }

  double _convertTorque(double value, String from, String to) {
    const Map<String, double> toNm = {
      'newtonMeter': 1,
      'poundForceFeet': 1.35582,
      'kilogramForceMeters': 9.80665,
    };
    const Map<String, double> fromNm = {
      'newtonMeter': 1,
      'poundForceFeet': 1 / 1.35582,
      'kilogramForceMeters': 1 / 9.80665,
    };
    double inNm = value * (toNm[from] ?? 1);
    return inNm * (fromNm[to] ?? 1);
  }

  double _convertDigital(double value, String from, String to) {
    const Map<String, double> toBytes = {
      'bytes': 1,
      'kilobytes': 1024,
      'megabytes': 1048576,
      'gigabytes': 1073741824,
      'terabytes': 1099511627776,
    };
    const Map<String, double> fromBytes = {
      'bytes': 1,
      'kilobytes': 1 / 1024,
      'megabytes': 1 / 1048576,
      'gigabytes': 1 / 1073741824,
      'terabytes': 1 / 1099511627776,
    };
    double inBytes = value * (toBytes[from] ?? 1);
    return inBytes * (fromBytes[to] ?? 1);
  }

  /// Implements specific inverse calculation techniques used to compute alternative efficiency frameworks.
  double _convertFuel(double value, String from, String to) {
    if (from == to) return value;
    double inLPer100Km;
    switch (from) {
      case 'litersPer100Kilometers':
        inLPer100Km = value;
        break;
      case 'milesPerGallon':
        inLPer100Km = 235.214583 / value;
        break;
      case 'kilometersPerLiter':
        inLPer100Km = 100 / value;
        break;
      default:
        return value;
    }
    switch (to) {
      case 'litersPer100Kilometers':
        return inLPer100Km;
      case 'milesPerGallon':
        return 235.214583 / inLPer100Km;
      case 'kilometersPerLiter':
        return 100 / inLPer100Km;
      default:
        return inLPer100Km;
    }
  }

  double _convertPower(double value, String from, String to) {
    const Map<String, double> toWatt = {
      'watt': 1,
      'kilowatts': 1000,
      'horsepowerMetric': 735.499,
      'horsepowerMechanical': 745.7,
    };
    const Map<String, double> fromWatt = {
      'watt': 1,
      'kilowatts': 0.001,
      'horsepowerMetric': 1 / 735.499,
      'horsepowerMechanical': 1 / 745.7,
    };
    double inW = value * (toWatt[from] ?? 1);
    return inW * (fromWatt[to] ?? 1);
  }

  double _convertSubstance(double value, String from, String to) {
    const Map<String, double> toMoles = {
      'moles': 1,
      'millimoles': 0.001,
      'kilomoles': 1000,
    };
    const Map<String, double> fromMoles = {
      'moles': 1,
      'millimoles': 1000,
      'kilomoles': 0.001,
    };
    double inMol = value * (toMoles[from] ?? 1);
    return inMol * (fromMoles[to] ?? 1);
  }

  double _convertAngle(double value, String from, String to) {
    final Map<String, double> toDeg = {
      'degrees': 1,
      'radians': 180 / math.pi,
      'turns': 360,
      'gradians': 0.9,
    };
    final Map<String, double> fromDeg = {
      'degrees': 1,
      'radians': math.pi / 180,
      'turns': 1 / 360,
      'gradians': 1 / 0.9,
    };
    double inDeg = value * (toDeg[from] ?? 1);
    return inDeg * (fromDeg[to] ?? 1);
  }

  /// Converts numeral representations using safety logic parses avoiding sudden exceptions.
  double _convertNumeralSystem(double value, String from, String to) {
    if (from == to) return value;
    int intValue = value.toInt();
    String valueStr = intValue.toString();
    int base10Value = 0;

    try {
      switch (from) {
        case 'decimal':
          base10Value = intValue;
          break;
        case 'binary':
          base10Value = int.parse(valueStr, radix: 2);
          break;
        case 'octal':
          base10Value = int.parse(valueStr, radix: 8);
          break;
        default:
          return 0;
      }
      switch (to) {
        case 'decimal':
          return base10Value.toDouble();
        case 'binary':
          return double.parse(base10Value.toRadixString(2));
        case 'octal':
          return double.parse(base10Value.toRadixString(8));
        default:
          return 0;
      }
    } catch (e) {
      return 0;
    }
  }
}
