import 'package:flutter/material.dart';

import '../models/task_item.dart';
import '../services/task_api_service.dart';

class ApiTaskPage extends StatefulWidget {
  const ApiTaskPage({super.key});

  @override
  State<ApiTaskPage> createState() => _ApiTaskPageState();
}

class _ApiTaskPageState extends State<ApiTaskPage> {
  late Future<List<TaskItem>> futureTasks;

  // Kunci ini dipakai supaya tombol refresh di AppBar bisa
  // memicu RefreshIndicator yang sama dengan tarik-ke-bawah.
  final GlobalKey<RefreshIndicatorState> _refreshKey =
      GlobalKey<RefreshIndicatorState>();

  @override
  void initState() {
    super.initState();
    futureTasks = TaskApiService().fetchTasks();
  }

  // Dipakai tombol "Coba Lagi" saat data gagal dimuat.
  void reloadData() {
    setState(() {
      futureTasks = TaskApiService().fetchTasks();
    });
  }

  // Dipakai RefreshIndicator (tarik ke bawah atau tombol di AppBar).
  Future<void> _refreshData() async {
    final newFuture = TaskApiService().fetchTasks();

    setState(() {
      futureTasks = newFuture;
    });

    try {
      await newFuture;

      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Data berhasil diperbarui')),
      );
    } catch (_) {
      // Error tidak perlu ditangani di sini,
      // sudah ditampilkan oleh FutureBuilder.
    }
  }

  // Membungkus widget di tengah layar dengan ListView supaya
  // RefreshIndicator tetap bisa ditarik di kondisi loading/error/kosong.
  Widget _scrollableCenter(Widget child) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return ListView(
          physics: const AlwaysScrollableScrollPhysics(),
          children: [
            SizedBox(
              height: constraints.maxHeight,
              child: Center(child: child),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Data dari API'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            tooltip: 'Refresh data',
            onPressed: () => _refreshKey.currentState?.show(),
          ),
        ],
      ),
      body: RefreshIndicator(
        key: _refreshKey,
        onRefresh: _refreshData,
        child: FutureBuilder<List<TaskItem>>(
          future: futureTasks,
          builder: (context, snapshot) {
            // Loading penuh hanya saat belum ada data sama sekali.
            // Saat refresh, data lama tetap tampil dan indikator
            // refresh yang jalan.
            if (snapshot.connectionState == ConnectionState.waiting &&
                !snapshot.hasData) {
              return _scrollableCenter(const CircularProgressIndicator());
            }

            if (snapshot.hasError) {
              return _scrollableCenter(
                Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text('Data gagal dimuat.'),
                    const SizedBox(height: 8),
                    ElevatedButton(
                      onPressed: reloadData,
                      child: const Text('Coba Lagi'),
                    ),
                  ],
                ),
              );
            }

            final tasks = snapshot.data ?? [];

            if (tasks.isEmpty) {
              return _scrollableCenter(
                const Text('Belum ada data tersedia.'),
              );
            }

            return ListView.builder(
              physics: const AlwaysScrollableScrollPhysics(),
              itemCount: tasks.length,
              itemBuilder: (context, index) {
                final task = tasks[index];

                return ListTile(
                  title: Text(task.title),
                  subtitle: Text(task.description),
                );
              },
            );
          },
        ),
      ),
    );
  }
}