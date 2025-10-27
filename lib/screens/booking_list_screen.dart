import 'dart:ui';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/painting.dart';
import 'package:flutter/rendering.dart';
import 'package:intl/intl.dart';

import 'package:provider/provider.dart';
import 'package:staff_app_new/common/common.dart';
import 'package:table_calendar/table_calendar.dart';

import '../providers/booking_provider.dart';
import '../widgets/booking_card.dart';
import 'bokking_details.dart';

class BookingListScreen extends StatefulWidget {
  const BookingListScreen({super.key});

  @override
  State<BookingListScreen> createState() => _BookingListScreenState();
}

class _BookingListScreenState extends State<BookingListScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<BookingProvider>(context, listen: false).loadBookings();
    });
  }

  @override
  Widget build(BuildContext context) {
    final bp = Provider.of<BookingProvider>(context);
    return Scaffold(
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: () => bp.loadBookings(),
          child: Column(children: [
            Container(
              decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(24),
                      topRight: Radius.circular(24))),
              height: 153,
              child: Padding(
                padding: const EdgeInsets.only(
                    left: 16, right: 16, top: 43, bottom: 12),
                child: Column(
                  children: [
                    Row(children: [
                      Expanded(
                        child: Consumer<BookingProvider>(
                          builder: (context, bp, _) {
                            final dateToShow =
                                bp.selectedDate ?? DateTime.now();
                            final formattedDate =
                                DateFormat('yyyy/MM/dd').format(dateToShow);
                            return Text(
                              formattedDate,
                              style: const TextStyle(
                                fontFamily: 'Noto Sans JP',
                                fontWeight: FontWeight.w700,
                                fontSize: 16,
                                color: Color(0xff001434),
                              ),
                            );
                          },
                        ),
                      ),
                      Row(
                        children: [
                          Container(
                            width: 92,
                            height: 28,
                            decoration: BoxDecoration(
                                border:
                                    Border.all(color: const Color(0xff002157)),
                                borderRadius: BorderRadius.circular(100)),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Image.asset(
                                  spoon,
                                  width: 12,
                                  height: 12,
                                ),
                                const SizedBox(
                                  width: 4,
                                ),
                                const Text(
                                  '食数確認',
                                  style: TextStyle(
                                      fontSize: 12,
                                      fontFamily: 'Hiragino Sans',
                                      fontWeight: FontWeight.w500,
                                      color: Color(0xff002157)),
                                )
                              ],
                            ),
                          ),
                          const SizedBox(
                            width: 14,
                          ),
                          GestureDetector(
                            onTap: () {
                              return _showDatePickerBottomSheet(context);
                            },
                            child: SizedBox(
                              width: 24,
                              height: 24,
                              child: Image.asset(
                                calendar,
                                fit: BoxFit.contain,
                              ),
                            ),
                          ),
                        ],
                      )
                    ]),
                    const SizedBox(
                      height: 12,
                    ),
                    TextField(
                      decoration: InputDecoration(
                          border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(100)),
                          prefixIcon: const Icon(
                            Icons.search_rounded,
                            color: Color(0xff9DA0A5),
                          ),
                          hintText: '客室名または名前で検索',
                          hintStyle: const TextStyle(
                              fontFamily: 'Hiragino Sans',
                              fontSize: 15,
                              fontWeight: FontWeight.w400,
                              color: Color(0xff9DA0A5))),
                      onChanged: bp.setSearch,
                    ),
                  ],
                ),
              ),
            ),
            if (bp.loading)
              const Expanded(child: Center(child: CircularProgressIndicator())),
            if (bp.error != null)
              Expanded(child: Center(child: Text('Error: ${bp.error}'))),
            if (!bp.loading && bp.filtered.isEmpty)
              const Expanded(child: Center(child: Text('No bookings'))),
            if (!bp.loading && bp.filtered.isNotEmpty)
              Expanded(
                child: Container(
                  color: const Color(0xffF4F6F8),
                  child: Padding(
                    padding: const EdgeInsets.only(top: 16),
                    child: ListView.separated(
                      physics: const ClampingScrollPhysics(),
                      itemCount: bp.filtered.length,
                      itemBuilder: (ctx, i) {
                        final booking = bp.filtered[i];
                        print('booking value$booking');
                        return GestureDetector(
                            onTap: () {
                              Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) =>
                                         BookingDetailsBookedPage(booking: booking,),
                                  ));
                            },
                            child: BookingCard(booking: booking));
                      },
                      separatorBuilder: (context, index) =>
                          const SizedBox(height: 8),
                    ),
                  ),
                ),
              )
          ]),
        ),
      ),
    );
  }
}

void _showDatePickerBottomSheet(BuildContext context) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.white,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
    ),
    builder: (context) {
      return Consumer<BookingProvider>(
        builder: (context, bp, _) {
          final selectedDate = bp.selectedDate ?? DateTime.now();

          return SafeArea(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const SizedBox(height: 8),
                Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: Colors.grey[400],
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                const SizedBox(height: 12),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      GestureDetector(
                        onTap: () {
                          bp.setSelectedDate(DateTime.now());
                          bp.loadBookings(date: DateTime.now());
                        },
                        child: Container(
                          width: 62,
                          height: 30,
                          decoration: BoxDecoration(
                              color: Color(0xffE6EAF2),
                              borderRadius: BorderRadius.circular(100)),
                          child: const Center(
                            child: Text('今日',
                                style: TextStyle(
                                  color: Color(0xff002157),
                                  fontWeight: FontWeight.w500,
                                  fontFamily: 'Hiragino Sans',
                                )),
                          ),
                        ),
                      ),
                      const Text('日付選択',
                          style: TextStyle(
                              color: Color(0xff001434),
                              fontWeight: FontWeight.w600,
                              fontFamily: 'Hiragino Sans',
                              fontSize: 15)),
                      IconButton(
                        icon: const Icon(Icons.close, color: Color(0xff001434)),
                        onPressed: () => Navigator.pop(context),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 8),
                TableCalendar(
                  locale: 'ja_JP',
                  firstDay: DateTime.utc(2020, 1, 1),
                  lastDay: DateTime.utc(2030, 12, 31),
                  focusedDay: selectedDate,
                  selectedDayPredicate: (day) => isSameDay(selectedDate, day),
                  onDaySelected: (selectedDay, _) {
                    bp.setSelectedDate(selectedDay);
                    bp.loadBookings(date: selectedDay);
                    Navigator.pop(context);
                  },
                ),
                const SizedBox(height: 16),
              ],
            ),
          );
        },
      );
    },
  );
}
