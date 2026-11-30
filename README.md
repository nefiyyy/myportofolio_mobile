## Tugas 7

1. Widget Tree adalah struktur hierarki yang menggambarkan susunan widget dalam aplikasi Flutter. Parent merupakan widget induk yang membungkus widget lain, sedangkan child merupakan widget yang berada di dalamnya. Hubungan ini membuat tampilan aplikasi tersusun secara teratur.

2. Widget yang digunakan dalam proyek ini perlu disesuaikan dengan kode program yang dibuat. Setiap widget memiliki fungsi berbeda, misalnya MaterialApp untuk konfigurasi aplikasi, Scaffold untuk struktur halaman, AppBar untuk bagian atas aplikasi, dan Text untuk menampilkan tulisan.

3. MaterialApp berfungsi mengatur konfigurasi utama aplikasi, seperti tema, navigasi, dan halaman utama. Widget ini digunakan sebagai root widget karena menjadi dasar bagi widget lainnya agar dapat menggunakan komponen Material Design.

4. StatelessWidget adalah widget yang tidak memiliki state internal yang berubah, sedangkan StatefulWidget memiliki state yang dapat berubah. StatelessWidget cocok untuk tampilan statis, sementara StatefulWidget digunakan untuk tampilan yang membutuhkan interaksi atau perubahan data.

5. BuildContext adalah objek yang menunjukkan posisi suatu widget dalam Widget Tree. BuildContext penting karena digunakan untuk mengakses informasi seperti tema, ukuran layar, dan navigasi. Penggunaannya terdapat pada parameter metode build, yaitu build.

6. Hot Reload adalah fitur untuk menerapkan perubahan kode tanpa mengulang aplikasi dari awal dan tetap mempertahankan state. Hot Restart menjalankan ulang aplikasi dari awal sehingga state direset. Hot Restart diperlukan ketika perubahan membutuhkan inisialisasi ulang, sedangkan Full Restart diperlukan jika terdapat perubahan pada kode native Android atau iOS.

### Tugas 8
1. Navigator.push() digunakan untuk membuka halaman baru, Navigator.pushReplacement() mengganti halaman saat ini, sedangkan Navigator.pop() digunakan untuk kembali ke halaman sebelumnya. Formulir dibuka menggunakan Navigator.push(), sementara tombol Home menggunakan Navigator.pop() untuk kembali ke halaman utama.

2. Scaffold mengatur struktur halaman, AppBar menampilkan bagian atas halaman, dan Drawer menyediakan menu navigasi. Contohnya, warna utama portofolio digunakan secara konsisten pada AppBar dan tombol di setiap halaman.

3. Tata letak formulir dibuat agar mudah dibaca dan digunakan. Widget Padding dan SizedBox mengatur jarak antar input, sedangkan SingleChildScrollView memungkinkan halaman digulir ketika layar terbatas.

4. GlobalKey digunakan untuk mengelola dan memeriksa kondisi formulir, sedangkan validator dan validate() digunakan untuk memvalidasi input sebelum disimpan. Contohnya, nama yang hanya berisi spasi akan ditolak karena tidak dianggap sebagai nama yang valid. Validasi diperlukan karena papan ketik tidak dapat memastikan kebenaran data yang dimasukkan.

### Tugas 9
1. `@JsonSerializable(fieldRename: FieldRename.snake)` digunakan agar nama field pada Dart otomatis diubah menjadi format snake_case sesuai kebutuhan API. Sementara itu, `@JsonKey(includeToJson: false)` digunakan agar field tertentu tidak ikut dikirim dalam JSON. Pendekatan ini membuat struktur data lebih konsisten dan mengurangi kesalahan penulisan key. Contohnya, bug dapat terjadi ketika nama field `userName` dikirim, padahal backend mengharapkan `user_name`.

2. `Future` harus diinisialisasi di dalam `initState()` agar proses pengambilan data hanya dijalankan sekali ketika halaman pertama kali dibuat. Jika dibuat di dalam `build()`, Future dapat dibuat ulang setiap kali widget melakukan rebuild sehingga API dipanggil berulang kali. Sementara itu, `ApiClient` sebaiknya melempar `ApiException` ketika respons HTTP bukan 2xx agar kesalahan dapat diketahui dan ditangani dengan jelas, bukan menghasilkan `null` yang berpotensi menyebabkan error ketika data digunakan.

3. `SessionAuthentication` pada Django menggunakan session dan cookie untuk mengenali pengguna, sedangkan `TokenAuthentication` pada DRF menggunakan token yang dikirim melalui HTTP header. `myportfolio_mobile` menggunakan `TokenAuthentication` karena aplikasi mobile membutuhkan metode autentikasi melalui token. Sementara itu, `SessionAuthentication` tetap diaktifkan pada backend Django agar autentikasi berbasis session tetap dapat digunakan, misalnya melalui browser.

4. `build` menjalankan reusable workflow `flutter_package.yml@v2` dari VeryGoodOpenSource untuk memeriksa kualitas kode secara otomatis. Pemeriksaan yang dijalankan meliputi instalasi dependencies, formatting menggunakan `dart format`, analisis kode menggunakan `flutter analyze`, serta pengujian menggunakan `very_good test` yang juga mengumpulkan code coverage. Workflow ini juga menjalankan perintah `build_runner` melalui bagian `setup`. Pada konfigurasi ini, file `*.g.dart` dikecualikan dari perhitungan coverage dan batas minimum coverage diatur menjadi 0%.

   Selanjutnya, job `build_apk` dijalankan setelah job `build` berhasil. Job ini melakukan checkout repository, memasang Flutter stable, menginstal dependencies, menjalankan `build_runner`, kemudian membangun aplikasi menggunakan `flutter build apk --release`. Hasil APK diunggah sebagai artifact dengan nama `app-release-apk`.

   File `*.g.dart` dimasukkan ke dalam `.gitignore` karena merupakan file hasil generate yang dapat dibuat kembali menggunakan `build_runner`. Dengan demikian, file tersebut tidak perlu disimpan secara manual di repository. CI tetap dapat menggunakannya karena proses generate dijalankan kembali sebelum aplikasi dianalisis dan dibangun.

   dart format lib; git add .; git commit -m "docs: add Tugas 9 setup, CI badge, reflective answers, and AI disclosure"; git push; git log -1 --format=%H