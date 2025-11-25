// // import 'package:flutter/foundation.dart';

// import 'dart:io';

// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:firebase_storage/firebase_storage.dart';
// import 'package:flutter/foundation.dart';
// import 'package:flutter/material.dart';
// import 'package:image_picker/image_picker.dart';
// import 'package:femride/utils/styles.dart';
// import 'package:femride/widgets/ecobutton.dart';
// import 'package:femride/widgets/ecofiled.dart';
// import 'package:sizer/sizer.dart';
// import 'package:femride/views/home.dart';
// import 'package:uuid/uuid.dart';

// import '../../models/productmodel.dart';

// class MyUpdateProduct extends StatefulWidget {
//   static const String id = 'updateCompleteScreen';

//   final String? nameHint;
//   final String? detailHint;
//   final double? priceHint;
//   final double? discountHint;
//   final String? serialHint;
//   bool? fromSale;
//   bool? fromPopular;
//   final String? productId;
//   final String? category;

//   MyUpdateProduct({
//     Key? key,
//     required this.nameHint,
//     required this.detailHint,
//     required this.priceHint,
//     required this.discountHint,
//     required this.serialHint,
//     required this.fromSale,
//     required this.fromPopular,
//     required this.productId,
//     required this.category,
//   }) : super(key: key);

//   @override
//   State<MyUpdateProduct> createState() => _MyUpdateProductState();
// }

// class _MyUpdateProductState extends State<MyUpdateProduct> {
//   TextEditingController categoaryC = TextEditingController();
//   TextEditingController idC = TextEditingController();
//   TextEditingController productNameC = TextEditingController();
//   TextEditingController detailC = TextEditingController();
//   TextEditingController priceC = TextEditingController();
//   TextEditingController discountPriceC = TextEditingController();
//   TextEditingController serialCodeC = TextEditingController();

//   bool isOnSale = false;
//   bool isPopular = false;

//   bool isFavourite = false;

//   String? selectedValue;
//   final imagePicker = ImagePicker();
//   List<XFile> images = [];
//   List<String> imageUrls = [];

//   bool isSaving = false;
//   bool isUploading = false;

//   var uuid = Uuid();

//   //  CompleteUpdateScreen({ Key? key }) : super(key: key);
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: SingleChildScrollView(
//         child: Container(
//           child: Center(
//               child: Padding(
//             padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.h),
//             child: Column(
//               children: [
//                 Text(
//                   'My Update products',
//                   style: TextStyleBold.boldStyle(),
//                 ),
//                 Container(
//                   margin:
//                       const EdgeInsets.symmetric(horizontal: 17, vertical: 7),
//                   decoration: BoxDecoration(
//                     color: Colors.grey.withOpacity(0.5),
//                     borderRadius: BorderRadius.circular(10),
//                   ),
//                   child: DropdownButtonFormField(
//                       decoration: const InputDecoration(
//                         hintText: "choose a category to add product",
//                         border: InputBorder.none,
//                         contentPadding: EdgeInsets.all(14),
//                       ),
//                       validator: (value) {
//                         if (value == null) {
//                           return "change category if needed ";
//                         }
//                         return null;
//                       },
//                       value: widget.category,
//                       items: categories
//                           .map((e) => DropdownMenuItem<String>(
//                                 value: e,
//                                 child: Text(e),
//                               ))
//                           .toList(),
//                       onChanged: (value) {
//                         setState(() {
//                           selectedValue = value.toString();
//                           // Navigator.push(context, MaterialPageRoute(builder: ((context) => HomeScr())));
//                         });
//                       }),
//                 ),
//                 EcoTextField(
//                   textInputAction: TextInputAction.send,
//                   hintText: "product name to change..${widget.nameHint}",
//                   controller: productNameC,
//                   validate: (e) {
//                     if (e!.isEmpty) {
//                       return "name can't be empty";
//                     }
//                     return null;
//                   },
//                 ),
//                 EcoTextField(
//                   textInputAction: TextInputAction.send,
//                   maxLines: 5,
//                   hintText: "product detail to change..${widget.detailHint}",
//                   controller: detailC,
//                   validate: (e) {
//                     if (e!.isEmpty) {
//                       return "name can't be empty";
//                     }
//                     return null;
//                   },
//                 ),
//                 EcoTextField(
//                   textInputAction: TextInputAction.send,
//                   hintText: "product price to change..${widget.priceHint}",
//                   controller: priceC,
//                   validate: (e) {
//                     if (e!.isEmpty) {
//                       return "name can't be empty";
//                     }
//                     return null;
//                   },
//                 ),
//                 EcoTextField(
//                   textInputAction: TextInputAction.send,
//                   hintText:
//                       "product discount price to be updated..${widget.discountHint}",
//                   controller: discountPriceC,
//                   validate: (e) {
//                     if (e!.isEmpty) {
//                       return "name can't be empty";
//                     }
//                     return null;
//                   },
//                 ),
//                 EcoTextField(
//                   textInputAction: TextInputAction.send,
//                   hintText:
//                       "product discount price to be updated..${widget.serialHint}",
//                   controller: serialCodeC,
//                   validate: (e) {
//                     if (e!.isEmpty) {
//                       return "name can't be empty";
//                     }
//                     return null;
//                   },
//                 ),
//                 SwitchListTile(
//                     title: Text('Is On sale?'),
//                     value: isOnSale,
//                     onChanged: (v) {
//                       setState(() {
//                         isOnSale = !widget.fromSale!;
//                       });
//                     }),
//                 SwitchListTile(
//                     title: Text('Is On Popular?'),
//                     value: isPopular,
//                     onChanged: (v) {
//                       setState(() {
//                         isPopular = !widget.fromPopular!;
//                       });
//                     }),
//                 EcoButton(
//                   title: "Pick Image",
//                   onPressed: () {
//                     pickImage();
//                   },
//                   isLoginButton: true,
//                 ),
//                 // EcoButton(
//                 //   title: "Upload Image",
//                 //   isLoading: isUploading,
//                 //   onPressed: () {
//                 //     uploadImage();
//                 //   },
//                 //   isLoginButton: true,
//                 // ),
//                 Container(
//                   height: 35.h,
//                   decoration: BoxDecoration(
//                     color: Colors.grey.withOpacity(0.3),
//                     borderRadius: BorderRadius.circular(20),
//                   ),
//                   child: GridView.builder(
//                     gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
//                       crossAxisCount: 4,
//                     ),
//                     itemCount: images.length,
//                     itemBuilder: (context, index) {
//                       return Stack(
//                         children: [
//                           Container(
//                             margin: EdgeInsets.symmetric(
//                                 horizontal: 5, vertical: 2),
//                             padding: EdgeInsets.symmetric(
//                                 horizontal: 5, vertical: 2),
//                             decoration: BoxDecoration(
//                               borderRadius: BorderRadius.circular(20),
//                               border: Border.all(
//                                 width: 4,
//                               ),
//                             ),
//                             child: Image.network(
//                               File(images[index].path).path,
//                               height: 150,
//                               width: 150,
//                               fit: BoxFit.cover,
//                             ),
//                           ),
//                           IconButton(
//                             onPressed: () {
//                               setState(() {
//                                 images.removeAt(index);
//                               });
//                             },
//                             icon: Icon(
//                               Icons.highlight_remove_sharp,
//                             ),
//                           )
//                         ],
//                       );
//                     },
//                   ),
//                 ),
//                 EcoButton(
//                   isLoginButton: true,
//                   title: "Update",
//                   isLoading: isSaving,
//                   onPressed: () {
//                     update();
//                   },
//                 )
//               ],
//             ),
//           )),
//         ),
//       ),
//     );
//   }

//   // saving file to firestore

//   update() async {
//     setState(() {
//       isSaving = true;
//     });
//     await uploadImage();
//     await Products.updateProducts(
//         widget.productId!,
//         Products(
//             category: selectedValue,
//             id: widget.productId,
//             productName: productNameC.text,
//             detail: detailC.text,
//             price: double.parse(priceC.text),
//             discountPrice: double.parse(discountPriceC.text),
//             serialCode: serialCodeC.text,
//             imageUrls: imageUrls,
//             isonSale: isOnSale,
//             isPopular: isPopular,
//             isFavourite: isFavourite,
            
//             )).whenComplete(() {
//              setState(() {
        

//         isSaving = false;
//         clearFields();
//         ScaffoldMessenger.of(context).showSnackBar(
//           const SnackBar(
//             content: Text('Added Successfully'),
//           ),
//         );
//       });
//             });

//     print(productNameC.text);
//     print(detailC.text);

//     print(double.parse(priceC.text));

//     print(double.parse(discountPriceC.text));

//     print(imageUrls);

//     // await FirebaseFirestore.instance
//     //     .collection('products')
//     //     .add({"images": imageUrls}).whenComplete(() {
//     //   setState(() {
//     //     isSaving = false;
//     //     images.clear();
//     //     imageUrls.clear();
//     //   });
//     // });
//   }

//   // clearing text fileds

//   clearFields() {
//     setState(() {
//       selectedValue = "";
//       productNameC.text = "";
//       detailC.text = "";
//       priceC.text = "";
//       discountPriceC.text = "";
//     });
//   }

//   pickImage() async {
//     final List<XFile>? pickImage = await imagePicker.pickMultiImage();
//     if (pickImage != null) {
//       setState(() {
//         images.addAll(pickImage);
//       });
//     } else {
//       print('no image selected');
//     }
//   }

//   Future postImages(XFile? imageFile) async {
//     setState(() {
//       isSaving = true;
//     });
//     String? urls;
//     Reference ref =
//         // FirebaseStorage.instance.ref().child('images').child(imageFile!.path.split('/').last);
//         FirebaseStorage.instance.ref().child('images').child(imageFile!.name);
//     print(imageFile.name);

//     if (kIsWeb) {
//       await ref.putData(
//         await imageFile.readAsBytes(),
//         SettableMetadata(contentType: "image/jpeg"),
//       );
//       urls = await ref.getDownloadURL();
//       setState(() {
//         isSaving = false;
//       });

//       return urls;
//     }
//   }

//   Future<List<XFile>?> uploadImage() async {
//     for (var image in images) {
//       await postImages(image).then(
//         (downLoadUrl) => imageUrls.add(downLoadUrl),
//       );
//     }
//   }
// }
