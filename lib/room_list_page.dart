import 'package:flutter/material.dart';
import 'room_type.dart';

class RoomListPage extends StatefulWidget {
  final RoomPreference preferred;
  final int guests;
  final String checkIn;

  const RoomListPage({
    super.key,
    required this.preferred,
    required this.guests,
    required this.checkIn,
  });

  @override
  State<RoomListPage> createState() => _RoomListPageState();
}

class _RoomListPageState extends State<RoomListPage> {
  late List<RoomType> _rooms;

  @override
  void initState() {
    super.initState();
    _rooms = buildRooms(widget.preferred);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Choose Your Room'),
      ),
      body: ListView(
        padding: EdgeInsets.zero,
        children: [
          ListTile(
            leading: Icon(
              Icons.event_available,
              color: Theme.of(context).colorScheme.primary,
              ),
            title: Text('Check-in ${widget.checkIn}'),
            subtitle: Text('${widget.guests} guests'),
          ),
          const Divider(height: 1),

          ExpansionPanelList.radio(
            initialOpenPanelValue: widget.preferred,
            elevation: 0,
            expandedHeaderPadding: EdgeInsets.zero,
            children: _rooms.map((room) {
              return ExpansionPanelRadio(
                value: room.preference,
                canTapOnHeader: true,
                headerBuilder: (context, isExpanded) {
                  return ListTile(
                    leading: Icon(room.icon),
                    title: Text(room.name),
                  );
                },
                body: Padding(
                  padding: const EdgeInsets.fromLTRB(56, 0, 16, 16),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Text(room.description),
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}