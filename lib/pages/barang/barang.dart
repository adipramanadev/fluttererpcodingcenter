part of 'package:fluttererp/pages/pages.dart';

class BarangPage extends StatefulWidget {
  @override
  State<BarangPage> createState() => _BarangPageState();
}

class _BarangPageState extends State<BarangPage> {
  final Barangservices barangServices = Get.put(Barangservices());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Page Barang', style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.red,
      ),
      body: FutureBuilder<List<BarangModel>>(
        future: barangServices.getAllBarang(),
        builder:
            (BuildContext context, AsyncSnapshot<List<BarangModel>> snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(child: CircularProgressIndicator());
              } else if (snapshot.hasError) {
                return Center(child: Text('Error: ${snapshot.error}'));
              } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
                return const Center(child: Text('No data available'));
              } else {
                final barangList = snapshot.data!;
                return ListView.builder(
                  itemCount: barangList.length,
                  itemBuilder: (context, index) {
                    final barang = barangList[index];
                    return ListTile(
                      leading: Container(
                        width: 50,
                        height: 50,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          color: Colors.grey[200],
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child:
                              barang.bARANGIMAGE != null &&
                                  barang.bARANGIMAGE!.isNotEmpty
                              ? Image.network(
                                  barang.bARANGIMAGE!,
                                  fit: BoxFit.cover,
                                  errorBuilder: (context, error, stackTrace) {
                                    return const Icon(
                                      Icons.image_not_supported,
                                      color: Colors.grey,
                                    );
                                  },
                                )
                              : const Icon(Icons.image, color: Colors.grey),
                        ),
                      ),

                      title: Text(barang.bARANGNAME ?? 'No Name'),
                      subtitle: Text(barang.bARANGDESC ?? 'No Description'),
                      trailing: Text(barang.bARANGPRICE ?? 'No Price'),
                    );
                  },
                );
              }
            },
      ),
    );
  }
}
