import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../common/common.dart';
import '../models/booking_model/booking_model.dart';

class BookingCard extends StatelessWidget {
  final BookingModel booking;
  const BookingCard({super.key, required this.booking});

  @override
  Widget build(BuildContext context) {
    final dateFormat = DateFormat('yyyy/MM/dd');
    final checkIn = booking.date;
    final checkOut = booking.date.add(const Duration(days: 3));
    Color badgeColor;
    String badgeLabel;
    switch (booking.status.toLowerCase()) {
      case 'checked in':
        badgeColor = const Color(0xffD10713);
        badgeLabel = 'チェックイン済み';
        break;
      case 'pending':
        badgeColor = const Color(0xffE58D12);
        badgeLabel = '予約済み';
        break;

      case 'staying':
        badgeColor = const Color(0xff0045B3);
        badgeLabel = '滞在中';
        break;
      case 'checked out':
        badgeColor = const Color(0xff5D5F62);
        badgeLabel = 'チェックアウト済み';
        break;

      default:
        badgeColor = Colors.grey;
        badgeLabel = booking.status;
    }

    return Padding(
      padding: const EdgeInsets.only(left: 16, right: 16),
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: 104),
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(2),
          ),
          child:
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 6,
                    height: 104,
                    decoration: BoxDecoration(
                      color: badgeColor,
                      borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(12),
                        bottomLeft: Radius.circular(12),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 14,vertical: 12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          booking.guestName,
                          style: const TextStyle(
                              color: Color(0xff5D5F62),
                              fontSize: 15,
                              fontWeight: FontWeight.w500,
                              fontFamily: 'Hiragino Sans'),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          booking.roomNo,
                          style: const TextStyle(
                              fontSize: 23,
                              fontWeight: FontWeight.w700,
                              color: Color(0xff1B2331),
                              fontFamily: 'Hiragino Sans'),
                        ),
                        const SizedBox(height: 4),
                        Row(
                          children: [
                            Image.asset(
                              calendar,
                              width: 14,
                              height: 14,
                            ),
                            const SizedBox(width: 3.5),
                            Text(
                              '${dateFormat.format(checkIn)} - ${dateFormat.format(checkOut)}',
                              style: const TextStyle(
                                  fontSize: 12,
                                  color: Color(0xff5D5F62),
                                  fontWeight: FontWeight.w400),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              Padding(
                padding: const EdgeInsets.only(top: 12,right: 12),
                child: Container(

                  decoration: BoxDecoration(
                    color: badgeColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(120),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Container(
                          width: 8,
                          height: 8,
                          decoration: BoxDecoration(
                              color: badgeColor,
                              borderRadius: BorderRadius.circular(100)),
                        ),
                        SizedBox(
                          width: 0.5,
                        ),
                        Text(
                          badgeLabel,
                          style: TextStyle(
                            color: badgeColor,
                            fontWeight: FontWeight.w600,
                            fontSize: 13,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),


          // Padding(
          //   padding: const EdgeInsets.only(right: 12),
          //   child: Row(
          //     crossAxisAlignment: CrossAxisAlignment.start,
          //     mainAxisAlignment: MainAxisAlignment.spaceBetween,
          //     children: [
          //       Row(
          //         children: [
          //           Container(
          //             width: 6,
          //             height: 104,
          //             decoration: BoxDecoration(
          //               color: badgeColor,
          //               borderRadius: const BorderRadius.only(
          //                 topLeft: Radius.circular(12),
          //                 bottomLeft: Radius.circular(12),
          //               ),
          //             ),
          //           ),
          //           const SizedBox(
          //             width: 12,
          //           ),
          //           Column(
          //             crossAxisAlignment: CrossAxisAlignment.start,
          //             children: [
          //               Text(
          //                 booking.guestName,
          //                 style: const TextStyle(
          //                     color: Color(0xff5D5F62),
          //                     fontSize: 15,
          //                     fontWeight: FontWeight.w500,
          //                     fontFamily: 'Hiragino Sans'),
          //               ),
          //               const SizedBox(height: 4),
          //               Text(
          //                 booking.roomNo,
          //                 style: const TextStyle(
          //                     fontSize: 23,
          //                     fontWeight: FontWeight.w700,
          //                     color: Color(0xff1B2331),
          //                     fontFamily: 'Hiragino Sans'),
          //               ),
          //               const SizedBox(height: 4),
          //               Row(
          //                 children: [
          //                   Image.asset(
          //                     calendar,
          //                     width: 14,
          //                     height: 14,
          //                   ),
          //                   const SizedBox(width: 3.5),
          //                   Text(
          //                     '${dateFormat.format(checkIn)} - ${dateFormat.format(checkOut)}',
          //                     style: const TextStyle(
          //                         fontSize: 12,
          //                         color: Color(0xff5D5F62),
          //                         fontWeight: FontWeight.w400),
          //                   ),
          //                 ],
          //               ),
          //             ],
          //           ),
          //         ],
          //       ),
          //       Container(
          //         padding:
          //             const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          //         decoration: BoxDecoration(
          //           color: badgeColor.withOpacity(0.1),
          //           borderRadius: BorderRadius.circular(120),
          //         ),
          //         child: Padding(
          //           padding: const EdgeInsets.all(8.0),
          //           child: Row(
          //             crossAxisAlignment: CrossAxisAlignment.center,
          //             children: [
          //               Container(
          //                 width: 8,
          //                 height: 8,
          //                 decoration: BoxDecoration(
          //                     color: badgeColor,
          //                     borderRadius: BorderRadius.circular(100)),
          //               ),
          //               SizedBox(
          //                 width: 0.5,
          //               ),
          //               Text(
          //                 badgeLabel,
          //                 style: TextStyle(
          //                   color: badgeColor,
          //                   fontWeight: FontWeight.w600,
          //                   fontSize: 13,
          //                 ),
          //               ),
          //             ],
          //           ),
          //         ),
          //       ),
          //     ],
          //   ),
          // ),
        ),
      ),
    );
  }
}
