import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:staff_app_new/models/booking_model/booking_model.dart';
import 'package:staff_app_new/widgets/primary_button.dart';

import '../common/common.dart';

class BookingDetailsBookedPage extends StatelessWidget {
  const BookingDetailsBookedPage({super.key, required this.booking});
  final BookingModel booking;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF9FAFB),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded,
              color: Color(0xff001434), size: 20),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '予約詳細',
              style: TextStyle(
                color: Color(0xff001434),
                fontSize: 23,
                fontWeight: FontWeight.w700,
                fontFamily: 'Noto Sans JP',
              ),
            ),
            SizedBox(
              height: 20,
            ),
            _buildInfoTile(
              image: building,
              label: '法人名',
              value: '株式会社ネクストソリューションズ',
            ),
            SizedBox(height: 20),
            _buildInfoTile(
              image: idCard,
              label: '宿泊者名',
              value: booking.guestName,
            ),
            SizedBox(height: 20),
            _buildInfoTile(
              image: bed,
              label: '客室',
              value: booking.roomNo,
            ),
            const SizedBox(height: 20),
            _buildInfoTile(
              image: user,
              label: '宿泊人数',
              value: '4名',
            ),
            const SizedBox(height: 20),
            _buildInfoTile(
              image: calendar,
              label: '宿泊期間',
              value: formattedDate(booking.date),
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                Image.asset(pencil,width: 16,height: 16,),
                SizedBox(width: 8,),
                const Text(
                  'メモ',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    fontFamily: 'Noto Sans JP',
                    color: Color(0xff001434),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Padding(
              padding: const EdgeInsets.only(left: 15),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: const Color(0xffE5E7EB)),
                ),
                child: const Text(
                  '例）ホテル管理者が顧客マスタ作成・編集時に、メモ欄に入力された情報がここに表示されます。',
                  style: TextStyle(
                    fontFamily: 'Hiragino Sans',
                    fontSize: 15,
                    color: Color(0xff001434),
                    height: 1.4,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 65),
            Center(
              child: SizedBox(
                width: double.infinity,
                height: 52,
                child: 
                PrimaryButton(label: 'チェックイン済みに変更する', onPressed: () {
                  Navigator.pop(context);
                }, enabled: true,),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoTile({
    required String image,
    required String label,
    required String value,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Image.asset(
          image,
          width: 16,
          height: 16,
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                  color: Color(0xff6B7280),
                  fontFamily: 'Hiragino Sans',
                ),
              ),
              const SizedBox(height: 2),
              Text(
                value,
                style: const TextStyle(
                  fontSize: 15,
                  color: Color(0xff001434),
                  fontWeight: FontWeight.w400,
                  fontFamily: 'Hiragino Sans',
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  String formattedDate(DateTime date) {
    return DateFormat('yyyy/MM/dd').format(date);
  }
}
