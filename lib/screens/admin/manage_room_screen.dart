import 'package:flutter/material.dart';
import '../../models/room_model.dart';
import '../../services/room_service.dart';
import '../../services/admin_room_service.dart';

class ManageRoomScreen extends StatefulWidget {
  const ManageRoomScreen({super.key});

  @override
  State<ManageRoomScreen> createState() => _ManageRoomScreenState();
}

class _ManageRoomScreenState extends State<ManageRoomScreen> {
  List<RoomModel> rooms = [];
  bool isLoading = true;

  Future<void> getRooms() async {
    try {
      final response = await RoomService().getAllRooms();

      rooms = (response.data as List)
          .map((e) => RoomModel.fromJson(e))
          .toList();

    } catch (e) {
      debugPrint(e.toString());
    } finally {
      setState(() {
        isLoading = false;
      });
    }
  }

  Future<void> updateStatus(int roomId, String status) async {
    try {
      await AdminRoomService().updateStatus(roomId, status);
      await getRooms();

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Status berhasil diupdate")),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(e.toString())),
      );
    }
  }

  @override
  void initState() {
    super.initState();
    getRooms();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Management Room"),
      ),

      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
              itemCount: rooms.length,
              itemBuilder: (context, index) {
                final room = rooms[index];

                return Card(
                  margin: const EdgeInsets.all(12),
                  child: ListTile(
                    title: Text(room.roomName),
                    subtitle: Text("Status: ${room.status}"),

                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [

                        if (room.status == "occupied")
                          ElevatedButton(
                            onPressed: () {
                              updateStatus(room.id, "available");
                            },
                            child: const Text("Set Available"),
                          ),

                        if (room.status == "available")
                          ElevatedButton(
                            onPressed: () {
                              updateStatus(room.id, "occupied");
                            },
                            child: const Text("Set Occupied"),
                          ),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}