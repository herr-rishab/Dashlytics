import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class SalesDataRecord extends FirestoreRecord {
  SalesDataRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "product_name" field.
  String? _productName;
  String get productName => _productName ?? '';
  bool hasProductName() => _productName != null;

  // "category" field.
  String? _category;
  String get category => _category ?? '';
  bool hasCategory() => _category != null;

  // "sale_id" field.
  int? _saleId;
  int get saleId => _saleId ?? 0;
  bool hasSaleId() => _saleId != null;

  // "quantity" field.
  int? _quantity;
  int get quantity => _quantity ?? 0;
  bool hasQuantity() => _quantity != null;

  // "date" field.
  DateTime? _date;
  DateTime? get date => _date;
  bool hasDate() => _date != null;

  // "customer_name" field.
  String? _customerName;
  String get customerName => _customerName ?? '';
  bool hasCustomerName() => _customerName != null;

  // "payment_method" field.
  String? _paymentMethod;
  String get paymentMethod => _paymentMethod ?? '';
  bool hasPaymentMethod() => _paymentMethod != null;

  // "location" field.
  String? _location;
  String get location => _location ?? '';
  bool hasLocation() => _location != null;

  // "unit_price" field.
  String? _unitPrice;
  String get unitPrice => _unitPrice ?? '';
  bool hasUnitPrice() => _unitPrice != null;

  // "total_amount" field.
  String? _totalAmount;
  String get totalAmount => _totalAmount ?? '';
  bool hasTotalAmount() => _totalAmount != null;

  void _initializeFields() {
    _productName = snapshotData['product_name'] as String?;
    _category = snapshotData['category'] as String?;
    _saleId = castToType<int>(snapshotData['sale_id']);
    _quantity = castToType<int>(snapshotData['quantity']);
    _date = snapshotData['date'] as DateTime?;
    _customerName = snapshotData['customer_name'] as String?;
    _paymentMethod = snapshotData['payment_method'] as String?;
    _location = snapshotData['location'] as String?;
    _unitPrice = snapshotData['unit_price'] as String?;
    _totalAmount = snapshotData['total_amount'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('salesData');

  static Stream<SalesDataRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => SalesDataRecord.fromSnapshot(s));

  static Future<SalesDataRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => SalesDataRecord.fromSnapshot(s));

  static SalesDataRecord fromSnapshot(DocumentSnapshot snapshot) =>
      SalesDataRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static SalesDataRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      SalesDataRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'SalesDataRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is SalesDataRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createSalesDataRecordData({
  String? productName,
  String? category,
  int? saleId,
  int? quantity,
  DateTime? date,
  String? customerName,
  String? paymentMethod,
  String? location,
  String? unitPrice,
  String? totalAmount,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'product_name': productName,
      'category': category,
      'sale_id': saleId,
      'quantity': quantity,
      'date': date,
      'customer_name': customerName,
      'payment_method': paymentMethod,
      'location': location,
      'unit_price': unitPrice,
      'total_amount': totalAmount,
    }.withoutNulls,
  );

  return firestoreData;
}

class SalesDataRecordDocumentEquality implements Equality<SalesDataRecord> {
  const SalesDataRecordDocumentEquality();

  @override
  bool equals(SalesDataRecord? e1, SalesDataRecord? e2) {
    return e1?.productName == e2?.productName &&
        e1?.category == e2?.category &&
        e1?.saleId == e2?.saleId &&
        e1?.quantity == e2?.quantity &&
        e1?.date == e2?.date &&
        e1?.customerName == e2?.customerName &&
        e1?.paymentMethod == e2?.paymentMethod &&
        e1?.location == e2?.location &&
        e1?.unitPrice == e2?.unitPrice &&
        e1?.totalAmount == e2?.totalAmount;
  }

  @override
  int hash(SalesDataRecord? e) => const ListEquality().hash([
        e?.productName,
        e?.category,
        e?.saleId,
        e?.quantity,
        e?.date,
        e?.customerName,
        e?.paymentMethod,
        e?.location,
        e?.unitPrice,
        e?.totalAmount
      ]);

  @override
  bool isValidKey(Object? o) => o is SalesDataRecord;
}
