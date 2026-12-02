import 'dart:io';

import 'package:cmed_lib_flutter/page/pos_printer/posprinter_logic.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_rapid/flutter_rapid.dart';
import 'package:image/image.dart' as img;

import '../../common/widget/basic_app_bar.dart';



class PosPrinterView extends RapidView<PosPrinterLogic> {
  static String routeName = "/PosPrinterView";

  const PosPrinterView({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      ()=> Scaffold(
        backgroundColor: Colors.white,
        appBar: BasicAppBar("Select Printer".tr),
        body: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: Row(
                children: [
                  Text(controller.isScanning.value
                      ? 'Searching...'.tr
                      : 'Found Devices: @count'.trParams({'count': '${controller.scanResults.length}'})),
                  Spacer(),
                  if (controller.isScanning.value)
                  SizedBox(width:12, height: 12, child: CircularProgressIndicator()),

                  if (!controller.isScanning.value)
                  SizedBox(
                    height: 30,
                    child: ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Theme.of(context).primaryColor,
                      ),
                      onPressed: controller.scanDevice,
                      icon: const Icon(Icons.search),
                      label: Text("Search Printers".tr),
                    ),
                  ),
                ],
              ),
            ),
            ListView.builder(
              shrinkWrap: true,
              itemCount: controller.scanResults.length,
              itemBuilder: (context, index) {
                final device = controller.scanResults[index].device;
                final deviceInfo = controller.scanResults[index].toString();
                return Card(
                  child: ListTile(
                    title: Text(device.name),
                    subtitle: Text('${device.id.id}'),
                    trailing: const Icon(Icons.print),
                    onTap: () {
                      controller.printImageToPrinter(device, controller.selectedImageFilePath.value);
                    }
                  ),
                );
              },
            ),
            Expanded(
              child:Padding(
                padding: const EdgeInsets.all(24.0),
                child: controller.selectedImageFilePath.value.isEmpty? Container():Image.file(
                  File(controller.selectedImageFilePath.value),
                  fit: BoxFit.fitWidth,
                ),
              ),
            ),
            // Visibility(
            //   visible: kDebugMode,
            //   child: Expanded(
            //     child:Padding(
            //       padding: const EdgeInsets.all(24.0),
            //       child: (controller.resizedImageFilePath.value?.isEmpty??true)? Container():Image.memory(
            //         img.encodePng(controller.resizedImageFilePath.value!),
            //         fit: BoxFit.fitWidth,
            //       ),
            //     ),
            //   ),
            // ),
          ],
        ),
      ),
    );
  }

  @override
  void loadDependentLogics() {
    Get.put(PosPrinterLogic());
  }

  @override
  String getRouteName() {
    return routeName;
  }

  @override
  Map<String, Map<String, String>> getI18n() {
    return {
      'en_US': {
        'FLUTTER THERMAL PRINTER': 'FLUTTER THERMAL PRINTER',
        'Item': 'Item',
        'Price': 'Price',
        'Apple': 'Apple',
        'Banana': 'Banana',
        'Orange': 'Orange',
        'Total': 'Total',
        'Printer Type: @name': 'Printer Type: @name',
        'Unknown': 'Unknown',
        'Thank you for your purchase!': 'Thank you for your purchase!',
        'Select Printer': 'Select Printer',
        'Searching...': 'Searching...',
        'Found Devices: @count': 'Found Devices: @count',
        'Search Printers': 'Search Printers',
        'Please select device and image': 'Please select device and image',
        'Invalid Image File': 'Invalid Image File',
        'Invalid image file': 'Invalid image file',
        'Printed successfully': 'Printed successfully',
        'Print failed: @error': 'Print failed: @error',
        'Printer not connected': 'Printer not connected',
        'No writable characteristic found': 'No writable characteristic found',
      },
      'bn_BD': {
        'FLUTTER THERMAL PRINTER': 'ফ্লাটার থার্মাল প্রিন্টার',
        'Item': 'পণ্য',
        'Price': 'দাম',
        'Apple': 'আপেল',
        'Banana': 'কলা',
        'Orange': 'কমলা',
        'Total': 'মোট',
        'Printer Type: @name': 'প্রিন্টারের ধরন: @name',
        'Unknown': 'অজানা',
        'Thank you for your purchase!': 'আপনার ক্রয়ের জন্য ধন্যবাদ!',
        'Select Printer': 'প্রিন্টার নির্বাচন করুন',
        'Searching...': 'খোঁজা হচ্ছে...',
        'Found Devices: @count': 'পাওয়া ডিভাইস: @count',
        'Search Printers': 'প্রিন্টার খুঁজুন',
        'Please select device and image': 'অনুগ্রহ করে ডিভাইস ও ছবি নির্বাচন করুন',
        'Invalid Image File': 'অবৈধ ছবির ফাইল',
        'Invalid image file': 'অবৈধ ছবির ফাইল',
        'Printed successfully': 'সফলভাবে প্রিন্ট হয়েছে',
        'Print failed: @error': 'প্রিন্ট ব্যর্থ হয়েছে: @error',
        'Printer not connected': 'প্রিন্টার সংযুক্ত নেই',
        'No writable characteristic found': 'এই প্রিন্টারটি সমর্থিত নয়',
      },
      'kn_IN': {
        'FLUTTER THERMAL PRINTER': 'ಫ್ಲಟರ್ ಥರ್ಮಲ್ ಪ್ರಿಂಟರ್',
        'Item': 'ಐಟಂ',
        'Price': 'ಬೆಲೆ',
        'Apple': 'ಸೇಬು',
        'Banana': 'ಬಾಳೆಹಣ್ಣು',
        'Orange': 'ಕಿತ್ತಳೆ',
        'Total': 'ಒಟ್ಟು',
        'Printer Type: @name': 'ಪ್ರಿಂಟರ್ ಪ್ರಕಾರ: @name',
        'Unknown': 'ಅಜ್ಞಾತ',
        'Thank you for your purchase!': 'ನಿಮ್ಮ ಖರೀದಿಗೆ ಧನ್ಯವಾದಗಳು!',
        'Select Printer': 'ಪ್ರಿಂಟರ್ ಆಯ್ಕೆಮಾಡಿ',
        'Searching...': 'ಹುಡುಕಲಾಗುತ್ತಿದೆ...',
        'Found Devices: @count': 'ಕಂಡುಬಂದ ಸಾಧನಗಳು: @count',
        'Search Printers': 'ಪ್ರಿಂಟರ್‌ಗಳನ್ನು ಹುಡುಕಿ',
        'Please select device and image': 'ದಯವಿಟ್ಟು ಸಾಧನ ಮತ್ತು ಚಿತ್ರವನ್ನು ಆಯ್ಕೆಮಾಡಿ',
        'Invalid Image File': 'ಅಮಾನ್ಯ ಚಿತ್ರ ಫೈಲ್',
        'Invalid image file': 'ಅಮಾನ್ಯ ಚಿತ್ರ ಫೈಲ್',
        'Printed successfully': 'ಯಶಸ್ವಿಯಾಗಿ ಮುದ್ರಿಸಲಾಗಿದೆ',
        'Print failed: @error': 'ಮುದ್ರಣ ವಿಫಲವಾಗಿದೆ: @error',
        'Printer not connected': 'ಪ್ರಿಂಟರ್ ಸಂಪರ್ಕಗೊಂಡಿಲ್ಲ',
        'No writable characteristic found': 'ಈ ಪ್ರಿಂಟರ್ ಬೆಂಬಲಿತವಾಗಿಲ್ಲ',
      },
      'hi_IN': {
        'FLUTTER THERMAL PRINTER': 'फ्लटर थर्मल प्रिंटर',
        'Item': 'वस्तु',
        'Price': 'मूल्य',
        'Apple': 'सेब',
        'Banana': 'केला',
        'Orange': 'संतरा',
        'Total': 'कुल',
        'Printer Type: @name': 'प्रिंटर का प्रकार: @name',
        'Unknown': 'अज्ञात',
        'Thank you for your purchase!': 'आपकी खरीदारी के लिए धन्यवाद!',
        'Select Printer': 'प्रिंटर चुनें',
        'Searching...': 'खोज रहे हैं...',
        'Found Devices: @count': 'मिले डिवाइस: @count',
        'Search Printers': 'प्रिंटर खोजें',
        'Please select device and image': 'कृपया डिवाइस और छवि चुनें',
        'Invalid Image File': 'अमान्य छवि फ़ाइल',
        'Invalid image file': 'अमान्य छवि फ़ाइल',
        'Printed successfully': 'सफलतापूर्वक प्रिंट हो गया',
        'Print failed: @error': 'प्रिंट विफल: @error',
        'Printer not connected': 'प्रिंटर कनेक्ट नहीं है',
        'No writable characteristic found': 'यह प्रिंटर समर्थित नहीं है',
      },
      'te_IN': {
        'FLUTTER THERMAL PRINTER': 'ఫ్లట్టర్ థర్మల్ ప్రింటర్',
        'Item': 'వస్తువు',
        'Price': 'ధర',
        'Apple': 'ఆపిల్',
        'Banana': 'అరటిపండు',
        'Orange': 'నారింజ',
        'Total': 'మొత్తం',
        'Printer Type: @name': 'ప్రింటర్ రకం: @name',
        'Unknown': 'తెలియనిది',
        'Thank you for your purchase!': 'మీ కొనుగోలుకు ధన్యవాదాలు!',
        'Select Printer': 'ప్రింటర్‌ను ఎంచుకోండి',
        'Searching...': 'వెతుకుతోంది...',
        'Found Devices: @count': 'కనుగొన్న పరికరాలు: @count',
        'Search Printers': 'ప్రింటర్లను వెతకండి',
        'Please select device and image': 'దయచేసి పరికరం మరియు చిత్రాన్ని ఎంచుకోండి',
        'Invalid Image File': 'చెల్లని చిత్రం ఫైల్',
        'Invalid image file': 'చెల్లని చిత్రం ఫైల్',
        'Printed successfully': 'విజయవంతంగా ప్రింట్ అయింది',
        'Print failed: @error': 'ప్రింట్ విఫలమైంది: @error',
        'Printer not connected': 'ప్రింటర్ కనెక్ట్ కాలేదు',
        'No writable characteristic found': 'ఈ ప్రింటర్‌కు మద్దతు లేదు',
      },
      'ta_IN': {
        'FLUTTER THERMAL PRINTER': 'ஃப்ளட்டர் தெர்மல் பிரிண்டர்',
        'Item': 'பொருள்',
        'Price': 'விலை',
        'Apple': 'ஆப்பிள்',
        'Banana': 'வாழைப்பழம்',
        'Orange': 'ஆரஞ்சு',
        'Total': 'மொத்தம்',
        'Printer Type: @name': 'அச்சுப்பொறி வகை: @name',
        'Unknown': 'தெரியாதது',
        'Thank you for your purchase!': 'உங்கள் வாங்குதலுக்கு நன்றி!',
        'Select Printer': 'அச்சுப்பொறியைத் தேர்ந்தெடுக்கவும்',
        'Searching...': 'தேடப்படுகிறது...',
        'Found Devices: @count': 'கண்டறிந்த சாதனங்கள்: @count',
        'Search Printers': 'அச்சுப்பொறிகளைத் தேடு',
        'Please select device and image': 'தயவுசெய்து சாதனத்தையும் படத்தையும் தேர்ந்தெடுக்கவும்',
        'Invalid Image File': 'தவறான பட கோப்பு',
        'Invalid image file': 'தவறான பட கோப்பு',
        'Printed successfully': 'வெற்றிகரமாக அச்சிடப்பட்டது',
        'Print failed: @error': 'அச்சிடுதல் தோல்வியடைந்தது: @error',
        'Printer not connected': 'அச்சுப்பொறி இணைக்கப்படவில்லை',
        'No writable characteristic found': 'இந்த அச்சுப்பொறி ஆதரிக்கப்படவில்லை',
      },
      'or_IN': {
        'FLUTTER THERMAL PRINTER': 'ଫ୍ଲଟର୍ ଥର୍ମାଲ୍ ପ୍ରିଣ୍ଟର୍',
        'Item': 'ଜିନିଷ',
        'Price': 'ମୂଲ୍ୟ',
        'Apple': 'ସେଓ',
        'Banana': 'କଦଳୀ',
        'Orange': 'କମଳା',
        'Total': 'ମୋଟ',
        'Printer Type: @name': 'ପ୍ରିଣ୍ଟର୍ ପ୍ରକାର: @name',
        'Unknown': 'ଅଜ୍ଞାତ',
        'Thank you for your purchase!': 'ଆପଣଙ୍କ କ୍ରୟ ପାଇଁ ଧନ୍ୟବାଦ!',
        'Select Printer': 'ପ୍ରିଣ୍ଟର୍ ବାଛନ୍ତୁ',
        'Searching...': 'ଖୋଜୁଛି...',
        'Found Devices: @count': 'ମିଳିଥିବା ଡିଭାଇସ୍: @count',
        'Search Printers': 'ପ୍ରିଣ୍ଟର୍ ଖୋଜନ୍ତୁ',
        'Please select device and image': 'ଦୟାକରି ଡିଭାଇସ୍ ଏବଂ ଛବି ବାଛନ୍ତୁ',
        'Invalid Image File': 'ଅବୈଧ ଛବି ଫାଇଲ୍',
        'Invalid image file': 'ଅବୈଧ ଛବି ଫାଇଲ୍',
        'Printed successfully': 'ସଫଳତାର ସହ ପ୍ରିଣ୍ଟ ହୋଇଛି',
        'Print failed: @error': 'ପ୍ରିଣ୍ଟ ବିଫଳ ହେଲା: @error',
        'Printer not connected': 'ପ୍ରିଣ୍ଟର୍ ସଂଯୁକ୍ତ ନାହିଁ',
        'No writable characteristic found': 'ଏହି ପ୍ରିଣ୍ଟର୍ ସମର୍ଥିତ ନୁହେଁ',
      },
      'ur_PK': {
        'FLUTTER THERMAL PRINTER': 'فلٹر تھرمل پرنٹر',
        'Item': 'آئٹم',
        'Price': 'قیمت',
        'Apple': 'سیب',
        'Banana': 'کیلا',
        'Orange': 'سنگترہ',
        'Total': 'کل',
        'Printer Type: @name': 'پرنٹر کی قسم: @name',
        'Unknown': 'نامعلوم',
        'Thank you for your purchase!': 'آپ کی خریداری کا شکریہ!',
        'Select Printer': 'پرنٹر منتخب کریں',
        'Searching...': 'تلاش جاری ہے...',
        'Found Devices: @count': 'ملنے والے آلات: @count',
        'Search Printers': 'پرنٹرز تلاش کریں',
        'Please select device and image': 'براہ کرم ڈیوائس اور تصویر منتخب کریں',
        'Invalid Image File': 'غلط تصویری فائل',
        'Invalid image file': 'غلط تصویری فائل',
        'Printed successfully': 'کامیابی سے پرنٹ ہو گیا',
        'Print failed: @error': 'پرنٹ ناکام ہو گیا: @error',
        'Printer not connected': 'پرنٹر منسلک نہیں ہے',
        'No writable characteristic found': 'یہ پرنٹر معاون نہیں ہے',
      },
      'ar_SA': {
        'FLUTTER THERMAL PRINTER': 'طابعة فلاتر الحرارية',
        'Item': 'الصنف',
        'Price': 'السعر',
        'Apple': 'تفاح',
        'Banana': 'موز',
        'Orange': 'برتقال',
        'Total': 'الإجمالي',
        'Printer Type: @name': 'نوع الطابعة: @name',
        'Unknown': 'غير معروف',
        'Thank you for your purchase!': 'شكراً لشرائك!',
        'Select Printer': 'اختر الطابعة',
        'Searching...': 'جارٍ البحث...',
        'Found Devices: @count': 'الأجهزة التي تم العثور عليها: @count',
        'Search Printers': 'البحث عن طابعات',
        'Please select device and image': 'يرجى اختيار الجهاز والصورة',
        'Invalid Image File': 'ملف صورة غير صالح',
        'Invalid image file': 'ملف صورة غير صالح',
        'Printed successfully': 'تمت الطباعة بنجاح',
        'Print failed: @error': 'فشلت الطباعة: @error',
        'Printer not connected': 'الطابعة غير متصلة',
        'No writable characteristic found': 'هذه الطابعة غير مدعومة',
      },
      'es_ES': {
        'FLUTTER THERMAL PRINTER': 'IMPRESORA TÉRMICA FLUTTER',
        'Item': 'Artículo',
        'Price': 'Precio',
        'Apple': 'Manzana',
        'Banana': 'Plátano',
        'Orange': 'Naranja',
        'Total': 'Total',
        'Printer Type: @name': 'Tipo de impresora: @name',
        'Unknown': 'Desconocido',
        'Thank you for your purchase!': '¡Gracias por su compra!',
        'Select Printer': 'Seleccionar impresora',
        'Searching...': 'Buscando...',
        'Found Devices: @count': 'Dispositivos encontrados: @count',
        'Search Printers': 'Buscar impresoras',
        'Please select device and image': 'Selecciona un dispositivo y una imagen',
        'Invalid Image File': 'Archivo de imagen no válido',
        'Invalid image file': 'Archivo de imagen no válido',
        'Printed successfully': 'Impreso correctamente',
        'Print failed: @error': 'Error de impresión: @error',
        'Printer not connected': 'Impresora no conectada',
        'No writable characteristic found': 'Esta impresora no es compatible',
      },
    };
  }
}