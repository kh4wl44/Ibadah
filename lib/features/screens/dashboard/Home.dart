import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:table_calendar/table_calendar.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<StatefulWidget> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  DateTime _selectedDay = DateTime.now();
  @override
  Widget build(BuildContext context) {
    String today = DateFormat('EEEE - yyyy/MM/dd', 'ar').format(DateTime.now());
    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        title: Text(
          today,
          style: GoogleFonts.almarai(
            //decoration: InputDecoration(icon: Icon(Icons.insert_emoticon)),
            fontWeight: FontWeight.bold,
            fontSize: 22,
            color: Colors.white,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.lightGreen,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
            bottomLeft: Radius.circular(15),
            bottomRight: Radius.circular(15),
          ),
        ),

      ),

      body: Padding(
        padding: const EdgeInsets.all(20.0),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            TableCalendar(
              firstDay: DateTime.now().subtract(const Duration(days: 365)),
              lastDay: DateTime.now().add(const Duration(days: 365)),
              focusedDay: _selectedDay,
              calendarFormat: CalendarFormat.week,
              headerVisible: false,
              selectedDayPredicate: (day) => isSameDay(day, _selectedDay),
              onDaySelected: (selectedDay, focusedDay) {
                setState(() {
                  _selectedDay = selectedDay;
                });
              },
              headerStyle: HeaderStyle(
                formatButtonVisible: false,
                titleCentered: true,
                titleTextStyle: GoogleFonts.almarai(fontSize: 20),
              ),
              daysOfWeekStyle: DaysOfWeekStyle(
                weekdayStyle: GoogleFonts.almarai(),
                weekendStyle: GoogleFonts.almarai(),
              ),
            ),

            // 🔍 Search bar
           /** Container(
              decoration: BoxDecoration(
                color: Colors.grey[200],
                borderRadius: BorderRadius.circular(30),
              ),
              child: TextField(
                textAlign: TextAlign.right,
                style: GoogleFonts.almarai(fontSize: 20),
                decoration: const InputDecoration(
                  hintText: "ابحث",
                  hintStyle: TextStyle(color: Colors.grey),
                  prefixIcon: Icon(Icons.search, color: Colors.grey),
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.symmetric(horizontal: 20),
                ),
              ),
            ), **/

            const SizedBox(height: 20),

            // ⭐ Three cards
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [

                // Card 1
                Expanded(
                  child: Card(
                    color: Colors.yellow.shade100,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: SizedBox(
                      height: 120,
                    child: Center(
                      child: Text(
                        textAlign: TextAlign.center,
                        "صلوات الفرائض",
                        style: GoogleFonts.almarai(
                          color: Colors.black45,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    ),
                  ),
                ),

                const SizedBox(width: 10),

                // Card 2
                Expanded(
                  child: Card(
                    color: Colors.yellow.shade100,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: SizedBox(
                      height: 120,
                      child: Center(
                        child: Text(
                          textAlign: TextAlign.center,
                          "صلوات النوافل",
                          style: GoogleFonts.almarai(
                            color: Colors.black45,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),),
                  ),
                ),

                const SizedBox(width: 10),

              ],
            ),
          ],
        ),
      ),
    );
  }
}
