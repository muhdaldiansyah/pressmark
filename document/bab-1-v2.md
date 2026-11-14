---
template: document
lang: id
title: "Bab I: Memahami Dunia Alamiah dan Dunia Buatan"
subtitle: Bagaimana tujuan, organisasi, dan lingkungan bersama-sama menjelaskan sebuah sistem
date: 2026-11-12
version: "2.0"
toc: true
numbered: false
summary:
  Jenis naskah: Naskah pembelajaran kritis
  Berdasarkan: "Bab I _The Sciences of the Artificial_, Herbert A. Simon"
---

Bayangkan sebuah jam yang bekerja baik di ruang tamu, tetapi terlambat ketika dibawa ke kapal. Mesin yang sama, kegunaan yang sama, hasil yang berbeda. Apa sebenarnya yang harus kita pahami agar dapat menjelaskan perbedaan itu?

Pertanyaan tersebut akan menemani kita sepanjang bab ini. Dari sana kita akan sampai pada persoalan yang lebih besar: mengapa benda buatan memerlukan penjelasan mengenai tujuan; bagaimana kita dapat mempelajari banyak mesin tanpa mengetahui seluruh bahannya; mengapa simulasi dapat memberi pengetahuan baru; dan apa yang boleh kita simpulkan ketika sebuah komputer menunjukkan perilaku cerdas.

# Pendahuluan

## Cara menggunakan naskah ini

Bacalah bagian utama secara berurutan. Pada setiap **Jeda berpikir**, tulis jawaban pendek sebelum melanjutkan. Latihan **T1–T10** meminta penerapan pada persoalan yang belum dijawab langsung oleh uraian. Seluruh pembahasannya berada setelah Bagian 10 agar kamu mempunyai kesempatan menyusun penalaran sendiri.

Tujuan belajarnya ialah mampu menjelaskan **mengapa suatu konsep diperlukan, kesimpulan apa yang didukungnya, dan keadaan apa yang membuat kesimpulan itu tidak berlaku**. Kelancaran membaca belum menunjukkan bahwa ketiga kemampuan tersebut sudah terbentuk.

## Sumber dan batas atribusi

Naskah ini disusun dari tiga bahan yang diberikan:

- **[S]** *science-artificial.pdf*, salinan berbahasa Indonesia berjudul *The Sciences of the Artificial*, 357 halaman PDF. Bab I terdapat pada halaman tercetak 1–43, yaitu halaman PDF 5–47. Halaman PDF 48 kosong; Bab II dimulai pada halaman PDF 49.
- **[B]** *bab-1(1).pdf*, versi pembelajaran sebelumnya, 19 halaman.
- **[D]** *Pasted text(1).txt*, kritik berjudul “Devil’s Advocate - Kritik terhadap Bab I versi baru”.

Rujukan `[S, hlm. ...]` selalu menunjuk **nomor halaman tercetak dalam salinan yang diberikan**, bukan nomor halaman edisi Inggris tertentu. Peta padanan halaman PDF tersedia di Lampiran A. Salinan [S] juga memuat penjelasan gambar yang ditandai sebagai tambahan; tambahan tersebut tidak diperlakukan sebagai kutipan verbatim Simon.

Uraian konsep Simon diparafrasakan dan diberi rujukan. Percobaan, angka, notasi, diagram, latihan, dan perangkat evaluasi yang dikembangkan di sini merupakan **rekonstruksi pembelajaran**. Semuanya digunakan untuk memeriksa argumen, bukan disajikan sebagai data penelitian atau sebagai tulisan asli Simon. Naskah ini bukan terjemahan lengkap Bab I.

## Jalur pembahasan

| Bagian | Pertanyaan yang akan diselesaikan |
|------|------------------------------------------------|
| 1 | Mengapa benda yang sama dapat berhasil dan gagal? |
| 2 | Apa yang ditambahkan tujuan manusia pada penjelasan alam? |
| 3 | Bagaimana membedakan tujuan, fungsi, perilaku, dan keberhasilan? |
| 4 | Bagaimana fungsi menjadi dasar untuk menjelaskan dan merancang kelas sistem? |
| 5 | Bagaimana kinerja dipertahankan ketika lingkungan berubah, dan di mana batasnya? |
| 6 | Bagaimana simulasi menghasilkan pengetahuan meskipun model tidak memuat semuanya? |
| 7 | Mengapa komputer sekaligus merupakan objek matematis dan empiris? |
| 8 | Apa yang sebenarnya diklaim oleh hipotesis sistem simbol fisik? |
| 9 | Mengapa mengetahui keputusan terbaik berbeda dari mampu menemukannya? |
| 10 | Dapatkah kerangka ini dipakai untuk menganalisis kegagalan yang belum kita kenal? |

: Jalur pembahasan

<!-- pagebreak -->

# 1. Mengapa benda yang sama dapat berhasil dan gagal?

## 1.1 Dugaan pertama: keberhasilan berasal dari isi benda

Kita membuka sebuah jam dan menemukan roda gigi, sumber tenaga, mekanisme pengatur, serta jarum. Kita lalu menjelaskan bahwa jam menunjukkan waktu karena bagian-bagian tersebut bekerja bersama.

Penjelasan itu memberi sesuatu yang penting: mekanisme yang memungkinkan jam bekerja. Akan tetapi, apakah pengetahuan tentang mekanisme sudah cukup untuk menentukan bahwa jam akan berhasil digunakan?

Untuk mengujinya, kita perlu mengubah sesuatu sambil mempertahankan hal lain. Ketiga percobaan berikut adalah eksperimen pikiran. Angkanya dibuat untuk memperjelas penalaran, bukan hasil pengukuran sebuah produk.

## 1.2 Percobaan pertama: ubah lingkungan

Jam A mempunyai mekanisme yang peka terhadap guncangan. Kita mengujinya selama durasi yang sama, dengan penyetelan awal dan prosedur pengukuran yang sama.

| Kondisi | Yang dipertahankan | Yang diubah | Hasil ilustratif |
|-----------|----------------------|-------------|--------------|
| A di meja stabil | Konstruksi, penyetelan awal, durasi, cara mengukur | Tempat pengoperasian | Melenceng 20 detik per hari |
| A di platform berguncang | Konstruksi, penyetelan awal, durasi, cara mengukur | Gangguan mekanis | Melenceng 120 detik per hari |

: Percobaan pertama: lingkungan diubah

::: tip
**Jeda berpikir:** jika konstruksinya sama, mengapa daftar komponen saja belum cukup menjelaskan perbedaan hasil?
:::

Konstruksi tidak berubah, tetapi proses di dalam jam berinteraksi dengan gangguan dari luar. Keadaan dinamis komponen tentu dapat berubah ketika terguncang. Jadi, kita tidak mengatakan bahwa semua keadaan internal identik; yang dipertahankan adalah konstruksi dan kondisi awal yang relevan.

Hasil ini menunjukkan keterbatasan dugaan pertama: untuk menjelaskan kinerja, kita perlu mengetahui **bagaimana mekanisme bekerja dalam kondisi tertentu**. Dalam eksperimen nyata, kesimpulan sebab-akibat juga memerlukan pengulangan dan pengendalian faktor lain, misalnya suhu atau kesalahan pengukuran.

## 1.3 Percobaan kedua: ubah mekanisme

Sekarang bandingkan Jam A dengan Jam B yang menggunakan mekanisme berbeda. Dalam pengujian di meja stabil, keduanya melenceng 20 detik per hari.

Kita tidak boleh menyimpulkan bahwa kedua jam identik. Keduanya mungkin berbeda dalam konsumsi energi, daya tahan, biaya, atau respons terhadap guncangan. Namun, untuk pertanyaan terbatas tentang ketepatan waktu dalam pengujian tersebut, keduanya memberikan hasil setara.

Kita mendapatkan hubungan kedua: **mekanisme berbeda dapat memenuhi fungsi yang sama pada aspek dan kondisi tertentu**.

Kesetaraan itu selalu perlu dilengkapi pertanyaan: setara dalam hal apa, untuk tugas apa, dan dalam rentang keadaan yang mana?

## 1.4 Percobaan ketiga: ubah standar keberhasilan

Ambil hasil Jam A di meja stabil: melenceng 20 detik per hari. Kita tidak mengubah mesin maupun hasil pengukurannya. Kita hanya mengubah keperluan pengguna.

| Keperluan ilustratif | Batas penyimpangan yang ditetapkan | Hasil yang sama | Penilaian |
|-----------------|-----------------|-------------|-------------|
| Pengingat kegiatan sehari-hari | Maksimal 60 detik per hari | 20 detik per hari | Memenuhi syarat |
| Eksperimen yang memerlukan ketepatan lebih tinggi | Maksimal 1 detik per hari | 20 detik per hari | Tidak memenuhi syarat |

: Percobaan ketiga: standar keberhasilan diubah

Kinerja yang terukur sama, tetapi penilaian keberhasilannya berubah. Kata “baik” ternyata menyembunyikan suatu standar.

Tujuan dalam percobaan ini mengubah **penilaian**, bukan secara ajaib mengubah gerakan jarum. Tujuan dapat memengaruhi perilaku apabila diwujudkan melalui perubahan rancangan, penyetelan, atau tindakan pengguna.

## 1.5 Tiga kebutuhan penjelasan

Kini kita mempunyai alasan untuk memperhatikan tiga hal:

1. **Apa yang ingin dicapai**, termasuk ukuran keberhasilannya.
2. **Apa yang mampu dilakukan sistem**, berdasarkan susunan dan sifatnya.
3. **Dalam keadaan apa kemampuan itu digunakan**.

Inilah hubungan yang dibahas Simon ketika mengaitkan tujuan, karakteristik artefak, dan lingkungan pengoperasiannya. Contoh jam matahari dan kronometer kapal dalam sumber memperlihatkan bahwa keberhasilan penggunaan selalu bersyarat. [S, hlm. 9–11]

Perhatikan batas kesimpulannya. Ketiga percobaan tadi belum memberi teori tentang setiap jenis jam. Kita baru mengetahui mengapa suatu teori yang memadai perlu memasukkan lebih dari daftar komponennya. Gagasan baru muncul karena penjelasan awal terbukti kurang, bukan karena kita sekadar membutuhkan istilah tambahan.

::: important
**Latihan T1 — Kinerja atau penilaian?**

Sebuah alat pengukur memiliki hasil yang sama pada dua pengujian. Pengguna pertama menyebutnya akurat, pengguna kedua menyebutnya gagal. Susun dua kemungkinan penjelasan yang berbeda. Sebutkan informasi yang diperlukan untuk membedakan keduanya, tanpa langsung menganggap salah satu pengguna keliru.
:::

# 2. Apa yang ditambahkan tujuan manusia pada penjelasan alam?

## 2.1 Apa yang sebenarnya dicari ilmu pengetahuan?

Bayangkan kita mengumpulkan seratus laporan tentang jam yang terlambat. Laporan tersebut merupakan data, tetapi jumlahnya sendiri belum menjelaskan mengapa keterlambatan terjadi.

Penjelasan ilmiah berusaha menemukan hubungan yang dapat dipakai melampaui satu kejadian: misalnya hubungan antara gangguan tertentu dan perubahan laju mekanisme. Kita memeriksa apakah hubungan itu tetap berlaku ketika diuji, apakah ada penjelasan lain, dan kapan batasnya tercapai.

Simon membuka babnya dengan gagasan bahwa ilmu pengetahuan menemukan pola di balik kerumitan. Ia menggunakan penalaran Simon Stevin mengenai rantai pada bidang miring sebagai contoh: representasi yang tepat dan beberapa prinsip dapat membuat suatu hubungan yang semula membingungkan menjadi dapat dipahami. [S, hlm. 1–4]

Dalam uraian tersebut, rantai dibayangkan melintasi dua bidang miring dan mempunyai bagian menggantung yang simetris. Dengan idealisasi yang sesuai, penalaran tentang keseimbangan dan ketidakmungkinan mesin yang terus menyediakan kerja dalam siklus tanpa masukan energi memungkinkan hubungan kedua sisi ditelusuri. Yang dipersoalkan bukan sekadar gerak yang bertahan dalam sistem ideal tanpa gesekan. Pelajarannya ialah bahwa representasi membantu karena menonjolkan hubungan yang relevan di bawah asumsi tertentu.

Kita juga perlu membedakan prinsip yang ringkas dari konsekuensi yang mudah dihitung. Aturan sederhana dapat menghasilkan interaksi yang sulit ditelusuri. Pembedaan ini akan menjadi pusat pembahasan simulasi.

## 2.2 Jika semua benda tunduk pada fisika, untuk apa membahas yang artifisial?

Jam mematuhi hukum fisika. Demikian pula pesawat, meja, komputer, dan sawah. Tidak satu pun memperoleh pengecualian hanya karena dibuat manusia.

Mungkin kita kemudian menyimpulkan: semua itu cukup dipelajari sebagai fenomena alam; tujuan pembuatnya tidak diperlukan.

Kesimpulan tersebut benar untuk sebagian pertanyaan, tetapi terlalu sempit untuk pertanyaan lain. Hukum fisika dapat membantu menjelaskan bagaimana roda bergerak. Hukum yang sama tidak dengan sendirinya memilih apakah kita perlu membuat jam dinding, jam selam, atau alat ukur laboratorium. Untuk memahami pilihan rancangan dan menilai keberhasilannya, kita perlu mengetahui kegunaan yang dikejar serta keadaan penggunaan yang diantisipasi.

Tujuan tidak menambah gaya fisik baru. Tujuan masuk melalui keputusan manusia tentang **fenomena fisik apa yang diorganisasikan dan untuk keperluan apa**. Inilah persoalan penghubung yang diajukan Simon: bagaimana mengkaji sistem yang sekaligus memuat keteraturan alam dan tujuan manusia. [S, hlm. 4–6]

## 2.3 Mengapa alamiah dan artifisial bukan dua kotak yang selalu bersih?

Batu di lereng gunung mudah dibedakan dari jam. Namun, contoh yang mudah dapat menyembunyikan persoalan yang penting.

| Kasus | Proses alam yang tetap bekerja | Peran manusia yang relevan |
|--------------|--------------------|--------------------|
| Hutan yang tumbuh tanpa pengelolaan | Pertumbuhan, persaingan, perubahan ekosistem | Tidak perlu diasumsikan ada perancang untuk menjelaskan susunannya |
| Lahan pertanian | Pertumbuhan tanaman, tanah, air, organisme | Pemilihan tanaman, penataan lahan, irigasi, pemeliharaan |
| Tanaman atau ternak hasil pembiakan | Pewarisan dan perkembangan biologis | Seleksi sifat selama banyak generasi |
| Batu alam yang dipakai sebagai penahan pintu | Massa, gesekan, bentuk batu | Pemilihan dan penempatan batu untuk suatu kegunaan |

: Alamiah dan artifisial dalam beberapa kasus

Tiga baris pertama mengikuti masalah yang diangkat Simon; baris terakhir merupakan contoh tambahan untuk membedakan asal benda dari penggunaannya. [S, hlm. 5–6]

Sebuah batu tidak menjadi hasil manufaktur hanya karena digunakan sebagai penahan pintu. Akan tetapi, susunan “batu ditempatkan di sini agar pintu tetap terbuka” dapat dianalisis sebagai penataan yang bertujuan. Jawaban kita bergantung pada unit yang sedang dibahas: benda, proses pembentukannya, atau sistem penggunaan yang melibatkannya.

Karena itu, jangan mengidentikkan “biologis” dengan “tanpa campur tangan manusia”, atau “buatan” dengan “melawan alam”. Jangan pula menyimpulkan bahwa setiap akibat dari kegiatan manusia pasti merupakan tujuan yang direncanakan. Ada hasil sampingan, kebiasaan, dan perubahan bertahap yang tidak pernah ditentukan oleh satu perancang.

## 2.4 Empat ciri yang diajukan Simon

Simon menggunakan *artificial* secara netral untuk sesuatu yang dibuat manusia. Empat ciri berikut merangkum batas pembahasannya. Ciri-ciri ini bukan daftar syarat yang menyatakan bahwa setiap artefak harus meniru alam atau mempunyai rancangan sempurna. [S, hlm. 7–9]

| Ciri dalam argumen Simon | Implikasi yang perlu dijaga |
|--------------------|--------------------|
| Disintesis manusia, tidak selalu melalui perencanaan matang | Riwayat pembentukan dapat bersifat bertahap dan tersebar |
| Dapat menyerupai sesuatu yang alamiah tanpa menyamai seluruh sifatnya | Kemiripan harus dinyatakan pada aspek tertentu |
| Dapat dicirikan melalui fungsi, tujuan, dan adaptasi | Deskripsi material saja tidak menjawab semua pertanyaan |
| Ketika dirancang, dibicarakan melalui apa yang seharusnya dicapai | Penilaian memerlukan kriteria, selain pengamatan keadaan aktual |

: Empat ciri dunia artifisial menurut Simon

Simon juga membedakan penggunaan kata *artificial* dan *synthetic* melalui contoh safir. Kaca yang menyerupai safir dan safir buatan yang secara kimia setara dengan safir alam menunjukkan dua jenis kesamaan yang berbeda. Contoh itu membantu kita bertanya “sama dalam aspek apa?”, bukan menetapkan kamus universal bagi seluruh penggunaan kedua istilah. [S, hlm. 7–8]

## 2.5 “Ada” dan “seharusnya” menjawab pertanyaan berbeda

“Jam ini melenceng 20 detik per hari dalam pengujian tertentu” adalah klaim tentang keadaan yang dapat diperiksa.

“Jam ini harus melenceng paling banyak 1 detik per hari” menetapkan tuntutan. Tuntutan itu belum membuktikan bahwa ada rancangan yang mampu memenuhinya, apalagi bahwa tuntutan tersebut merupakan pilihan paling layak bagi semua pengguna.

Ilmu pengetahuan membantu menilai kemungkinan, hubungan sebab-akibat, dan konsekuensi pilihan. Keputusan mengenai tujuan juga memerlukan pertimbangan kebutuhan, nilai, serta orang yang terkena dampaknya. Dalam naskah ini, pembedaan tersebut dipakai untuk memperjelas persoalan normatif yang dibuka Simon; bukan sebagai klaim bahwa Bab I telah menyelesaikan semua persoalan nilai. [S, hlm. 8–9]

::: important
**Latihan T2 — Dari manfaat ke tujuan?**

Sebuah bangunan menghasilkan bayangan yang dipakai warga untuk berteduh. Apakah manfaat tersebut membuktikan bahwa bangunan dirancang untuk menyediakan tempat berteduh? Bedakan fungsi dalam penggunaan sekarang, maksud pembuat, dan penjelasan mengenai bentuk bangunan.
:::

# 3. Bagaimana membedakan tujuan, fungsi, perilaku, dan keberhasilan?

## 3.1 Mengapa kata “berfungsi” sering menutupi beberapa hal?

Seseorang berkata, “Jam ini berfungsi.” Ia mungkin bermaksud jarumnya bergerak, waktunya cukup tepat, baterainya masih hidup, atau alatnya sesuai untuk kebutuhan tertentu. Keempat pernyataan itu berbeda.

Agar penalaran tidak bergeser diam-diam, kita membutuhkan kosakata yang lebih teliti. Pembedaan berikut adalah perangkat analitis naskah ini, bukan daftar definisi resmi yang disusun Simon dengan format yang sama.

| Istilah | Pertanyaan yang dijawab | Contoh jam |
|-----------|--------------------|--------------------|
| **Tujuan** | Hasil apa yang hendak dicapai, oleh siapa? | Pengguna mengetahui waktu untuk mengatur kegiatan |
| **Fungsi** | Kontribusi apa yang diberikan sistem bagi tujuan itu? | Menghasilkan penunjukan waktu yang dapat dibaca |
| **Kemampuan** | Apa yang dapat dilakukan dalam kondisi tertentu? | Menjaga penyimpangan di bawah batas tertentu pada rentang suhu tertentu |
| **Perilaku aktual** | Apa yang benar-benar terjadi selama pengoperasian? | Urutan perubahan posisi jarum terhadap waktu |
| **Kinerja terukur** | Seberapa baik perilaku itu pada ukuran yang dipilih? | Selisih penunjukan terhadap acuan setelah satu hari |
| **Keberhasilan** | Apakah kinerja memenuhi kriteria penggunaan? | Selisih berada dalam toleransi pengguna |

: Tujuan, fungsi, kemampuan, perilaku, kinerja, dan keberhasilan

Jam yang dimatikan tidak sedang menghasilkan perilaku penunjukan waktu yang berjalan. Itu belum otomatis menghapus kemampuan yang dapat diaktifkan kembali. Sebaliknya, jarum yang bergerak belum membuktikan penunjukannya cukup tepat.

Pembedaan serupa menjelaskan mengapa payung yang disimpan tetap dapat mempunyai kemampuan melindungi, meskipun kemampuan itu belum sedang digunakan. Kita tidak perlu membuat definisi fungsi bergantung pada apakah sedang hujan.

## 3.2 Menentukan sistem berarti menentukan batas pertanyaan

Jika kita mempelajari mekanisme jam, roda gigi dan sumber tenaga dapat ditempatkan di dalam batas sistem, sedangkan guncangan kapal berada di luar.

Jika kita mempelajari keseluruhan perangkat navigasi, jam, alat ukur lain, prosedur pengguna, dan cara membaca hasil dapat menjadi bagian internal dari sistem yang lebih besar.

Batas analisis dapat berubah mengikuti pertanyaan. Namun, setelah dipilih, batas itu harus dipertahankan secara konsisten selama suatu argumen. Kita tidak boleh menyebut sensor bagian internal pada premis, lalu memperlakukan kesalahan sensor sebagai masalah eksternal ketika menarik kesimpulan.

Simon menyebut substansi dan organisasi artefak sebagai **lingkungan dalam**, serta keadaan tempatnya bekerja sebagai **lingkungan luar**. Ia memandang artefak sebagai penghubung atau *interface* di antara keduanya. [S, hlm. 11–12]

Istilah *interface* di sini tidak hanya berarti layar, tombol, atau konektor. Ia menunjuk cara kemampuan suatu susunan internal bertemu dengan kondisi dunia sehingga tujuan dapat dicapai. Layar atau konektor bisa menjadi bagian dari hubungan itu, tetapi tidak menghabiskan maknanya.

## 3.3 Dua pertanyaan yang harus dipisahkan

Untuk memperjelas tiga percobaan jam, kita dapat memakai notasi konseptual berikut:

$$B = F(I,E), \qquad K = Q(B,G)$$

$I$ menyatakan konstruksi, keadaan awal, dan proses internal yang relevan; $E$ menyatakan masukan serta kondisi eksternal; $B$ menyatakan perilaku; $G$ menyatakan tujuan beserta kriteria; dan $K$ menyatakan penilaian kinerja terhadap kriteria itu. Ini skema penalaran, bukan persamaan prediktif dari Simon. Untuk sistem acak, $F$ dapat menggambarkan distribusi kemungkinan perilaku.

Pertanyaan pertama bersifat **kausal**: bagaimana interaksi internal dan eksternal menghasilkan perilaku? Pertanyaan kedua bersifat **evaluatif**: apakah perilaku tersebut memenuhi keperluan kita?

Apabila target tersimpan dalam perangkat pengendali, representasi target itu merupakan bagian dari keadaan internal dan dapat memengaruhi perilaku. Jika kita hanya mengganti standar evaluasi sesudah pengujian, perilaku yang telah terjadi tidak ikut berubah.

Dengan pembedaan ini, frasa “sistem gagal mencapai tujuan” tidak lagi menjadi penjelasan lengkap. Kita masih harus mencari mengapa: mekanisme tidak mampu, masukan berbeda, target berubah, pengukuran keliru, atau hubungan lain yang belum diperiksa.

## 3.4 Penjelasan fungsional: mengapa kadang kita bisa memprediksi tanpa membongkar semuanya?

Andaikan dua produsen menerima tuntutan yang sama: jam harus menunjukkan waktu dengan toleransi tertentu di lingkungan tertentu. Kita tidak tahu isi kedua produk. Jika ada alasan kuat bahwa kedua rancangan memenuhi spesifikasi itu, kita dapat memperkirakan perilaku yang relevan tanpa mengetahui setiap roda gigi atau rangkaiannya.

Penalarannya bersyarat:

1. Kita mengetahui tuntutan tugas dan lingkungan yang relevan.
2. Kita mempunyai dasar untuk menganggap sistem mampu menyesuaikan diri dengan tuntutan tersebut.
3. Karena itu, perilaku yang berhasil dapat dibatasi atau diperkirakan pada aspek yang diperlukan.

::: warning
**Tujuan saja tidak cukup.** Kalimat “organisasi ingin bekerja cepat” tidak membuktikan bahwa organisasi itu akan bekerja cepat. Kita memerlukan asumsi tentang kemampuan, informasi, sumber daya, dan proses adaptasinya.
:::

Simon mengilustrasikan penjelasan fungsional melalui kamuflase hewan dan perilaku perusahaan. Dalam contoh biologis, manfaat warna tertentu perlu dihubungkan dengan mekanisme seperti seleksi alam agar menjadi penjelasan tentang mengapa sifat itu terbentuk. Dalam contoh perusahaan, perkiraan perilaku bergantung pada asumsi mengenai tujuan dan penyesuaiannya. [S, hlm. 12–14]

Jangan menganggap setiap hewan putih mempunyai satu sebab yang sama, atau setiap perusahaan benar-benar memaksimalkan keuntungan secara sempurna. Yang sedang dibangun ialah bentuk penalaran, beserta syarat yang membuatnya berguna.

::: important
**Latihan T3 — Tujuan sebagai bukti?**

Sebuah organisasi menyatakan tujuannya adalah melayani pengguna secepat mungkin. Seorang analis langsung memprediksi bahwa waktu tunggu akan minimum. Temukan premis yang hilang. Usulkan satu pengamatan yang dapat menggagalkan prediksi analis itu meskipun pernyataan tujuan organisasi benar.
:::

# 4. Bagaimana fungsi menjadi dasar untuk menjelaskan dan merancang kelas sistem?

## 4.1 Persamaan fungsi belum cukup: kita memerlukan organisasi

Kita telah mengetahui bahwa mekanisme berbeda dapat menunjukkan waktu. Tetapi jika berhenti pada “bahan berbeda, fungsi sama”, kita kehilangan langkah terpenting dalam argumen Simon.

Pertanyaan berikutnya ialah: **dapatkah kita menentukan apa yang harus disediakan suatu sistem tanpa langsung memilih bahan dan seluruh detail pembuatannya?**

Bayangkan kita ingin menghitung benda yang melewati sebuah titik. Sebelum memutuskan apakah alatnya menggunakan roda, sakelar, atau program, tentukan apa yang harus terjadi agar alat itu layak disebut penghitung.

::: tip
**Jeda berpikir:** sebutkan sedikitnya tiga kemampuan yang harus ada. Hindari menyebut nama bahan atau komponen elektronik.
:::

## 4.2 Menurunkan rancangan fungsional sebuah penghitung

Jika dua jumlah yang berbeda selalu menghasilkan keadaan internal yang tidak dapat dibedakan, alat tidak dapat melaporkan kedua jumlah itu secara benar. Karena itu, alat membutuhkan cukup banyak keadaan yang dapat dibedakan.

Jika keadaan berubah sendiri tanpa masukan, jumlah yang disimpan tidak dapat dipercaya. Karena itu, alat perlu mempertahankan keadaan, dalam toleransi waktu dan gangguan yang ditentukan.

Jika suatu peristiwa tidak menghasilkan perubahan yang sesuai, alat tidak menghitung. Karena itu, ia memerlukan aturan perpindahan keadaan ketika menerima masukan yang sah.

| Kebutuhan fungsional | Alasan kebutuhan itu muncul |
|--------------------|------------------------------|
| Keadaan yang dapat dibedakan | Jumlah berbeda perlu direpresentasikan secara berbeda |
| Penyimpanan keadaan | Hasil sebelumnya perlu bertahan hingga ada perubahan yang sah |
| Transisi yang teratur | Satu masukan yang sah mengubah jumlah sesuai aturan |
| Penetapan keadaan awal | Makna hasil harus terkait dengan titik awal yang diketahui |
| Pembacaan hasil | Pengguna atau bagian sistem lain perlu memperoleh jumlahnya |
| Aturan ketika kapasitas habis | Sistem tidak boleh diam-diam menganggap dua jumlah berbeda identik |

: Kebutuhan fungsional sebuah penghitung

Tiga baris awal mengikuti inti contoh penghitung Simon; tiga baris terakhir memperjelas kontrak penggunaan dalam rekonstruksi ini. [S, hlm. 15–17]

Ketelitian bahasa penting. Untuk merepresentasikan angka 0 sampai 999 diperlukan 1.000 keadaan. Untuk merepresentasikan 0 sampai 1.000 secara inklusif diperlukan 1.001 keadaan. Sepuluh elemen biner menyediakan $2^{10} = 1.024$ kombinasi, sehingga cukup untuk kedua rentang tersebut apabila organisasi dan pembacaannya sesuai.

Kita belum menentukan perangkat keras. Meskipun demikian, kita sudah memperoleh syarat yang dapat diuji pada banyak implementasi.

## 4.3 Menghubungkan kejadian dunia dengan masukan penghitung

Penghitung mekanis dapat menerima gerakan tuas. Penghitung elektronik dapat menerima pulsa listrik. Bagaimana keduanya menghitung kejadian yang sama?

Diperlukan penghubung yang mengubah kejadian menjadi masukan yang dapat dipakai sistem. Simon menyebut peran **transduser**: sifat fisik masukan dari luar dapat diubah sehingga sesuai dengan kebutuhan internal. [S, hlm. 17]

Namun, kalimat “alat ini dapat menghitung apa saja” hanya masuk akal dengan syarat. Kita harus dapat mendeteksi kejadian yang dimaksud dan mengubahnya secara cukup andal menjadi masukan yang sah.

Misalnya, satu orang yang lewat dapat menghasilkan dua pulsa karena sensor bergetar. Penghitung yang menaikkan jumlah dua kali mungkin menjalankan aturan internalnya secara benar. Kesalahan terhadap tujuan “menghitung orang” terjadi pada pemetaan orang menjadi pulsa, bukan otomatis pada penjumlahan.

Sekarang kita dapat membedakan beberapa lokasi kegagalan:

| Gejala | Kemungkinan sumber kesalahan | Bukti pembeda |
|--------------|--------------------|--------------------|
| Jumlah terlalu besar | Satu kejadian menghasilkan beberapa pulsa | Catatan kejadian dibandingkan dengan pulsa masuk |
| Jumlah terlalu kecil | Pulsa terlalu cepat atau tidak terdeteksi | Laju kejadian, bentuk pulsa, dan batas penerimaan |
| Nilai mendadak kembali kecil | Kapasitas habis dan penghitung berputar ke awal | Keadaan tepat sebelum batas kapasitas |
| Jumlah sesuai pulsa, tetapi tidak sesuai orang | Definisi atau deteksi kejadian tidak cocok | Perbandingan label kejadian dengan keadaan nyata |

: Lokasi kegagalan sebuah penghitung

Ini bukan tambahan daftar istilah. Deskripsi fungsional memungkinkan kita mencari letak kegagalan secara lebih tepat daripada sekadar menyatakan bahwa alatnya buruk.

## 4.4 Dari penghitung menuju pengendali motor

Penghitung memperlihatkan keadaan dan transisi. Pengendali motor memperlihatkan bagaimana beberapa fungsi diorganisasikan untuk menghasilkan perilaku yang mengikuti lingkungan.

Simon membahas sebuah paten pengendali motor. Deskripsinya menekankan hubungan antara perangkat pembalik arah dan perangkat pelemah medan, termasuk pengaturan saat mulai berjalan. Tujuan teknisnya mencakup torsi awal yang tinggi dan pembalikan arah yang cepat. Uraian tersebut tidak harus lebih dahulu menyebut setiap bahan atau bentuk komponen. [S, hlm. 17–18]

Motor digunakan pada mesin ketam dengan meja yang bergerak bolak-balik. Tonjolan pada meja mengaktifkan mekanisme pengendali ketika posisi tertentu tercapai. Dengan demikian, posisi meja membantu menentukan kapan motor membalik arah. Jarak antartonjolan memengaruhi pola gerak yang dihasilkan. [S, hlm. 18–21]

Diagram berikut menyederhanakan hubungan itu. Diagram ini tidak menggantikan rangkaian listrik atau seluruh mekanisme paten.

::: note
**Siklus pengendalian motor pada mesin ketam**

**Posisi meja** → **Tonjolan mengaktifkan tuas** → **Pengendali mengubah perintah** → **Motor mengubah arah gerak** → kembali ke **Posisi meja**

- *Jarak antartonjolan* memengaruhi kapan tonjolan mengaktifkan tuas.
- *Beban dan kemampuan motor* memengaruhi bagaimana motor mengubah arah gerak.
:::

Motor yang sama dapat menghasilkan lintasan berbeda ketika susunan pemicu di luar diubah. Sebaliknya, organisasi pengendalian yang sebanding dapat diwujudkan dengan komponen fisik lain, asalkan kemampuan dan hubungan yang diperlukan tetap tersedia.

Kata **organisasi** kini mempunyai isi yang konkret: komponen mana menerima apa, kapan suatu perubahan memicu perubahan lain, dan bagaimana hasilnya memengaruhi masukan berikutnya. Mengganti nama komponen dengan kata “modul” belum menghasilkan penjelasan fungsional apabila hubungan tersebut tetap tidak diketahui.

## 4.5 Mengapa ini mendukung ilmu tentang yang artifisial?

Argumen Simon dapat direkonstruksi sebagai berikut. [S, hlm. 15–22]

1. Tujuan dalam suatu lingkungan menuntut hubungan tertentu antara masukan, keadaan, dan keluaran.
2. Hubungan itu kadang dapat dijelaskan lebih sederhana daripada seluruh detail fisik sistem.
3. Berbagai implementasi dapat mempertahankan hubungan yang sama pada tingkat abstraksi tertentu.
4. Karena itu, kita dapat mempelajari sifat sebuah **kelas organisasi fungsional**, bukan hanya riwayat satu benda.
5. Pengetahuan tersebut dapat dipakai untuk menjelaskan sistem yang ada dan menyusun kandidat sistem baru.

Contohnya, batas jumlah keadaan penghitung berlaku bagi roda mekanis maupun rangkaian biner. Batas itu mengikuti kebutuhan representasi, bukan warna atau merek alat. Namun, kemampuan menjaga keadaan di tengah panas, getaran, atau gangguan listrik tetap memerlukan pengetahuan tentang implementasinya.

Inilah posisi yang lebih tepat: generalisasi fungsional dapat mempunyai daya jelas sendiri, sambil tetap bergantung pada keterwujudan fisik dan syarat penggunaannya.

## 4.6 Sintesis belum selesai ketika keinginan sudah ditulis

“Buat penghitung yang tidak pernah salah” menyatakan keinginan. Itu belum menunjukkan keadaan, transisi, sensor, atau mekanisme koreksi yang dapat diwujudkan.

Dalam sintesis, kita menyusun kemampuan serta hubungan menjadi suatu keseluruhan yang diharapkan memenuhi tuntutan. Dalam analisis, kita menyelidiki sifat dan konsekuensi suatu susunan. Keduanya berulang kali saling memerlukan: rancangan diusulkan, dianalisis, diuji, lalu diperbaiki.

| Aktivitas | Pertanyaan utama dalam kasus penghitung |
|--------------|------------------------------------|
| Penyelidikan ilmiah | Hubungan apa yang menjelaskan perilaku dan kesalahannya? |
| Analisis | Apa konsekuensi dari kapasitas, aturan transisi, dan kondisi masukannya? |
| Sintesis | Kemampuan apa yang harus dihubungkan agar penghitungan dapat berlangsung? |
| Desain | Susunan mana yang dipilih untuk memenuhi tujuan dan batasan pengguna? |
| Rekayasa | Bagaimana susunan itu diwujudkan, diperiksa, dan dipertahankan dalam penggunaan? |

: Lima aktivitas dalam kasus penghitung

Tabel ini merupakan pembedaan praktis, bukan pemisahan profesi yang mutlak. Simon menghubungkan analisis, sintesis, rekayasa, dan pertanyaan tentang apa yang seharusnya diwujudkan; satu kegiatan nyata dapat memuat semuanya. [S, hlm. 8–9]

::: important
**Latihan T4 — Dua penghitung yang “sama”**

Dua alat selalu memberi hasil identik pada 100 pulsa yang dimasukkan perlahan. Salah satunya kemudian kehilangan hitungan pada ban berjalan yang cepat. Apakah hasil awal salah? Tentukan apa yang sebenarnya telah dibuktikan, syarat kesetaraan yang belum diuji, dan eksperimen pembeda yang paling langsung.
:::

# 5. Bagaimana kinerja dipertahankan ketika lingkungan berubah, dan di mana batasnya?

## 5.1 Mempertahankan apa?

Jam di kapal tidak perlu mempertahankan posisinya di ruang secara mutlak. Kapal bergerak, jam ikut bergerak. Yang diperlukan ialah hubungan antara penunjukan waktu dan waktu acuan tetap cukup tepat.

Dengan demikian, kita harus menentukan **variabel atau hubungan yang dipertahankan**. Mengatakan “sistem tetap stabil” tanpa menyebut apa yang stabil belum cukup.

Simon menggunakan homeostasis untuk membahas pemeliharaan hubungan yang relevan meskipun banyak parameter lingkungan berubah. Ia menyebut isolasi pasif, umpan balik negatif, adaptasi prediktif, serta kombinasinya. [S, hlm. 14–15]

Dalam konteks ini, suatu rancangan dapat sudah sesuai bagi rentang lingkungan tanpa belajar atau mengubah dirinya selama penggunaan. Bedakan **kesesuaian yang dimiliki**, **proses pengaturan saat beroperasi**, dan **proses terbentuknya kesesuaian** melalui desain, pembelajaran, atau evolusi. Ketiganya tidak identik.

## 5.2 Tiga cara mengurangi pengaruh gangguan

| Cara | Hubungan sebab-akibat | Syarat dan batas |
|-----------|--------------------|--------------------|
| Isolasi pasif | Susunan fisik mengurangi gangguan yang mencapai bagian penting | Efektivitasnya terbatas oleh jenis dan besarnya gangguan |
| Umpan balik negatif | Penyimpangan diukur, lalu tindakan koreksi menguranginya | Memerlukan pengukuran dan tindakan yang cukup tepat serta cepat |
| Penyesuaian prediktif | Perubahan diperkirakan, lalu tindakan dilakukan sebelum dampaknya penuh | Bergantung pada ketepatan perkiraan dan kemampuan bertindak |

: Tiga cara mengurangi pengaruh gangguan

Untuk jam, dudukan yang meredam gangguan menggambarkan isolasi; penyetelan berdasarkan pembandingan dengan acuan menggambarkan koreksi; penyesuaian berdasarkan perkiraan perubahan kondisi menggambarkan pendekatan prediktif. Contoh mekanismenya di sini bersifat konseptual, bukan uraian suatu produk tertentu.

Ketiganya menjelaskan bagaimana sebagian perilaku menjadi relatif tidak peka terhadap perubahan luar. Tidak satu pun memberi kekebalan terhadap semua perubahan.

## 5.3 Mengapa “lebih banyak umpan balik” tidak otomatis lebih baik?

Bayangkan koreksi jam baru diterapkan setelah penundaan yang panjang. Sistem mungkin mengoreksi penyimpangan yang sudah berubah, lalu melakukan koreksi berlebihan. Memiliki sensor dan aturan koreksi saja belum menjamin hasil yang diinginkan.

Ini pengembangan analitis dari pembahasan homeostasis: manfaat suatu mekanisme bergantung pada hubungan antara kekuatan koreksi, keterlambatan, gangguan, dan kapasitas tindakan. Nama mekanismenya tidak boleh menggantikan penjelasan cara kerjanya.

## 5.4 Ketika lingkungan lebih menuntut, isi sistem kembali terlihat

Kembali ke motor. Selama meja bergerak dengan tuntutan yang dapat dipenuhi motor, arah gerak tampak mengikuti posisi pemicu. Kini tuntut pembalikan yang lebih cepat.

Misalkan, dalam pengujian ilustratif dengan beban tetap, motor membutuhkan sedikitnya 0,3 detik untuk menyelesaikan pembalikan arah. Jika tuntutan baru mengharuskan pembalikan selesai dalam 0,1 detik, spesifikasi tersebut tidak dapat dipenuhi oleh kemampuan yang telah diukur itu.

Kita sebelumnya bisa mengabaikan detail tertentu karena motor cukup mampu. Kini inersia, daya, pengendalian, dan sifat fisik yang membatasi respons perlu diperiksa. Ini inti bagian “Batas-Batas Adaptasi” Simon: di bawah tuntutan berat, perilaku mengungkap pembatas dari lingkungan dalam. [S, hlm. 22–23]

Ada dua koreksi penting atas pembacaan yang terlalu kuat. Pertama, sifat internal tetap bekerja ketika sistem berhasil; sifat itu hanya tidak selalu perlu dijabarkan untuk prediksi tertentu. Kedua, kegagalan tidak otomatis memberitahu penyebab internal yang tepat. Kita masih memerlukan bukti pembeda.

## 5.5 Ada lebih dari satu tempat untuk memperbaiki kesesuaian

Jika motor tidak mampu mengikuti tuntutan, pilihan kita tidak selalu menggantinya. Bergantung pada tujuan yang sah, kita dapat:

- Mengubah kemampuan internal, misalnya memilih penggerak yang sesuai.
- Mengubah lingkungan tugas, misalnya mengurangi beban atau mengubah susunan pemicu.
- Mengubah tuntutan, jika kebutuhan pengguna memang memungkinkan waktu pembalikan lebih lama.

Ketiga tindakan memiliki konsekuensi berbeda. Melonggarkan target tanpa persetujuan kebutuhan pengguna bukan perbaikan yang setara dengan memenuhi target lama. Sebaliknya, memaksakan penggantian mesin bisa tidak perlu jika gangguan berasal dari pemasangan yang keliru.

::: important
**Latihan T5 — Mengapa koreksi malah memburuk?**

Sistem pengatur semakin sering melakukan koreksi, tetapi keluaran justru makin berosilasi. Buat dua hipotesis yang melibatkan hubungan antarbagian, bukan hanya kalimat “komponennya rusak”. Untuk masing-masing, sebutkan pengukuran atau perubahan terkendali yang dapat membedakannya.
:::

# 6. Bagaimana simulasi menghasilkan pengetahuan meskipun model tidak memuat semuanya?

## 6.1 Detail mana yang perlu dipertahankan?

Untuk mengetahui apakah penghitung menyediakan cukup banyak keadaan, kita mungkin hanya perlu mengetahui kapasitas representasinya. Untuk mengetahui apakah ia kehilangan pulsa cepat, kita memerlukan dinamika penerimaan masukannya. Untuk mengetahui apakah ia bertahan di ruang panas, sifat lain kembali menjadi relevan.

Tidak ada satu tingkat detail yang paling benar bagi semua pertanyaan.

| Pertanyaan tentang penghitung | Detail yang perlu dipertahankan | Detail yang mungkin dapat diabaikan |
|--------------------|--------------------|--------------------|
| Dapatkah alat membedakan jumlah 0–999? | Banyak keadaan dan pemetaan keadaan ke nilai | Warna kotak dan bentuk tombol |
| Apakah pulsa rapat akan terhitung? | Waktu respons, bentuk pulsa, pemisahan kejadian | Bentuk huruf tampilan, jika pembacaan bukan masalah |
| Apakah hasil dapat dibaca pengguna? | Tampilan, konteks penggunaan, cara membaca | Sebagian detail mekanisme penyimpanan |

: Tingkat detail mengikuti pertanyaan

“Dapat diabaikan” berarti tidak diperlukan untuk pertanyaan dan keadaan yang ditetapkan. Itu bukan pernyataan bahwa detail tersebut tidak pernah berpengaruh.

Kita sekarang dapat membedakan empat kegiatan:

- **Abstraksi:** memilih aspek dan hubungan yang dipertahankan.
- **Representasi:** menyatakan aspek itu melalui simbol, bahasa, tabel, diagram, atau bentuk fisik.
- **Pemodelan:** menetapkan hubungan dan asumsi yang memungkinkan penjelasan atau prediksi.
- **Simulasi:** menelusuri perilaku model atau sistem pengganti di bawah kondisi tertentu.

Pembedaan ini membantu membaca pembahasan Simon mengenai kemiripan perilaku, simulasi, dan tingkat abstraksi. [S, hlm. 23–31]

## 6.2 Kesamaan bahan bukan syarat kesamaan perilaku

Simon memberi contoh sistem mekanis dan rangkaian listrik yang, dalam model tertentu, mengikuti bentuk persamaan yang sama. Satu sistem dapat digunakan untuk menyelidiki aspek perilaku sistem lain karena hubungan dinamis yang relevan dipertahankan, meskipun bahannya berbeda. Ia juga membahas model kapal, terowongan angin, dan model hidraulik ekonomi. [S, hlm. 23–26]

Pada model hidraulik ekonomi, yang hendak disamakan ialah hubungan yang direpresentasikan oleh aliran, bukan identitas air dengan uang. Jika teori ekonomi yang diwakili tidak memadai, aliran yang tampak meyakinkan tidak memperbaiki kekurangan teori tersebut.

Simon bahkan menilai bahwa MONIAC mempunyai kegunaan pengajaran, tetapi tidak memberikan keunggulan pengetahuan yang berarti dibandingkan bentuk matematis sederhana teori yang diwakilinya. Jadi, model yang konkret dan menarik belum otomatis menambah pemahaman. [S, hlm. 25–26]

## 6.3 Persoalan pertama: bagaimana aturan yang diketahui memberi hasil yang belum diketahui?

**Keberatan:** kalau semua aturan sudah dimasukkan, simulasi hanya mengeluarkan sesuatu yang sudah kita ketahui.

Keberatan itu mencampur dua keadaan: konsekuensi **terkandung dalam aturan** dan konsekuensi **sudah diketahui oleh orang yang membaca aturan**.

Sebagai contoh kecil, bayangkan satu pelayan komputer menangani permintaan secara berurutan. Tiga permintaan tiba pada detik 0, 1, dan 2. Setiap permintaan memerlukan dua detik; pekerjaan tidak dihentikan di tengah jalan; permintaan yang datang lebih dahulu dilayani lebih dahulu.

::: tip
**Jeda berpikir:** tanpa melihat tabel, kapan masing-masing permintaan selesai? Apakah mengetahui bahwa semua pekerjaan hanya memerlukan dua detik berarti semua pengguna menunggu dua detik?
:::

<!-- pagebreak -->

| Permintaan | Tiba | Mulai dilayani | Selesai | Menunggu sebelum mulai | Total waktu sejak tiba |
|---|---:|---:|---:|---:|---:|
| A | 0 | 0 | 2 | 0 | 2 |
| B | 1 | 2 | 4 | 1 | 3 |
| C | 2 | 4 | 6 | 2 | 4 |

: Antrean tiga permintaan (detik)

Aturannya sederhana. Waktu yang dialami pengguna tetap bergantung pada interaksi antarpermintaan. Dalam contoh kecil ini kita dapat menghitungnya sendiri. Dengan ribuan permintaan, variasi durasi, dan aturan penjadwalan, konsekuensinya semakin sulit dilihat langsung.

Simulasi memberi **pengetahuan baru bagi penyelidik dengan menghitung konsekuensi premis**. Ia tidak perlu menciptakan hukum alam baru agar berguna. Inilah jawaban pertama Simon terhadap persoalan pengetahuan dari simulasi. [S, hlm. 26–28]

Namun, perhitungan yang benar hanya menetapkan apa yang mengikuti model. Ia belum menetapkan bahwa kedatangan, durasi, atau aturan dalam sistem nyata sama dengan asumsi tersebut.

## 6.4 Persoalan kedua: bagaimana model berguna ketika mekanisme internal belum sepenuhnya diketahui?

Keberatan kedua berbeda: kita belum memahami seluruh sistem aslinya, sehingga bagaimana mungkin tahu apa yang perlu dimasukkan ke model?

Kembali ke motor. Kita mungkin tidak memiliki pengetahuan mikroskopis lengkap tentang seluruh bahannya. Namun, untuk beban dan rentang perintah tertentu, kita dapat mengukur hubungan antara perintah pembalikan dan respons geraknya. Sebuah model mempertahankan hubungan yang relevan itu, lalu digunakan untuk menyelidiki pengaruh susunan pemicu pada meja.

Penalarannya bukan “detail tidak penting”. Bentuk yang lebih teliti ialah:

1. Tentukan aspek perilaku yang ingin dijelaskan.
2. Identifikasi sifat komponen dan hubungan yang diperkirakan menentukan aspek tersebut.
3. Dapatkan dasar empiris atau teoretis bagi sifat itu, meskipun pengetahuan mikroskopis belum lengkap.
4. Bentuk model yang mempertahankan hubungan tersebut.
5. Uji apakah penyederhanaan tetap memadai ketika kondisi yang relevan berubah.

Jika berhasil, kita memperoleh pengetahuan pada tingkat itu tanpa harus lebih dahulu menyelesaikan seluruh teori tingkat di bawahnya.

Simon menjelaskan kemungkinan ini melalui sifat sistem yang dapat dipelajari bertingkat. Pengetahuan mengenai perilaku makroskopis dapat berkembang sebelum seluruh mikroteori selesai. Pada sistem terorganisasi, beberapa sifat komponen dan pola hubungannya dapat cukup menentukan aspek yang sedang dipelajari. [S, hlm. 28–31]

::: note
**Ketidaktahuan sebagian dapat ditoleransi apabila bagian yang belum diketahui tidak diperlukan untuk klaim yang sedang diuji.** Kita tidak boleh mengasumsikan ketidakrelevanan itu semata-mata karena detailnya sulit diperoleh.
:::

## 6.5 Apa yang boleh disimpulkan dari kecocokan simulasi?

Andaikan dua model motor, M1 dan M2, sama-sama cocok dengan hasil pada gerakan lambat. M1 menganggap pembalikan seketika; M2 memasukkan keterlambatan kecil. Ketika gerak sangat lambat, perbedaannya mungkin tidak terlihat.

Hasil awal mendukung kecukupan keduanya untuk kondisi yang telah diuji. Ia belum menunjukkan model mana yang lebih tepat untuk pembalikan cepat. Pengujian pada tuntutan yang lebih tinggi dapat membedakan prediksi keduanya.

Ini memperlihatkan tiga batas:

- **Kesamaan keluaran tidak menentukan satu mekanisme internal secara unik.**
- **Kecocokan dalam satu rentang tidak menjamin kecocokan di luar rentang itu.**
- **Kesesuaian dengan data yang dipakai menyusun model lebih lemah daripada keberhasilan pada pengujian baru yang benar-benar membedakan alternatif.**

Batas tersebut merupakan pengembangan metodologis dari argumen abstraksi Simon, bukan daftar yang dikutip darinya.

## 6.6 Dua pemeriksaan yang berbeda

| Pemeriksaan | Pertanyaan | Contoh kegagalan |
|--------------|--------------------|--------------------|
| Pelaksanaan model | Apakah simulasi menjalankan aturan model dengan benar? | Urutan antrean salah karena kesalahan implementasi |
| Kesesuaian model | Apakah aturan dan penyederhanaannya memadai untuk persoalan nyata? | Simulasi benar, tetapi kedatangan nyata bergerombol sementara model menganggapnya merata |

: Pelaksanaan model dan kesesuaian model

Kedua pemeriksaan sering disebut verifikasi dan validasi. Istilah tersebut dipakai di sini sebagai alat kerja tambahan. Tidak cukup membuktikan bahwa kode tidak bermasalah apabila model mewakili lingkungan yang berbeda.

::: note
**Siklus model dan bukti**

- **Sistem nyata dalam kondisi tertentu** → **Pengamatan**
- **Model dan asumsi** → **Prediksi melalui simulasi**
- Pengamatan dan prediksi → **Perbandingan pada ukuran yang dipilih**
- Perbandingan → **Periksa model, data, dan pelaksanaan** → kembali ke model *dan* ke sistem nyata
:::

Tidak ada panah yang menyatakan “simulasi berjalan, maka dunia pasti demikian”. Pengetahuan mengenai dunia bertambah ketika konsekuensi model dihubungkan dengan bukti tentang dunia.

::: important
**Latihan T6 — Model yang cocok pada semua data lama**

Dua model menghasilkan prediksi identik pada seluruh data yang dipakai membangunnya, tetapi menggunakan mekanisme internal berbeda. Apa yang dapat disimpulkan? Usulkan cara memilih pengujian baru. Jelaskan mengapa tambahan data yang mengulang kondisi lama mungkin belum menyelesaikan persoalan.
:::

# 7. Mengapa komputer sekaligus merupakan objek matematis dan empiris?

## 7.1 Komputer memperluas kekuatan deskripsi fungsional

Pada penghitung, fungsi utama relatif terbatas. Pada komputer, organisasi pemrosesan dan program memungkinkan banyak tugas yang berbeda dilakukan dengan perangkat fisik yang sama.

Simon menyoroti komputer karena perilaku relevannya, ketika beroperasi sebagaimana mestinya, dapat sering dijelaskan pada tingkat organisasi fungsional. Ia juga mengakui bahwa kecepatan dapat memperlihatkan batas perangkat fisik. [S, hlm. 31–32]

Kesimpulannya bukan bahwa perangkat keras tidak penting. Kesimpulan yang berguna ialah bahwa untuk beberapa pertanyaan, kita dapat mengabstraksikan sebagian sifat perangkat keras sambil mempertahankan sifat yang menentukan perilaku yang sedang diteliti.

## 7.2 Dari komponen tidak andal menuju organisasi yang lebih andal

Simon membahas masalah yang dipelopori von Neumann: bagaimana sistem yang andal dapat dibangun dari komponen yang masing-masing tidak sepenuhnya andal? Ia menggunakan persoalan ini untuk menunjukkan bahwa teori dapat berpusat pada organisasi dan sifat abstrak komponen. [S, hlm. 32–34]

Contoh hitung berikut memperjelas gagasan tersebut; ini bukan penurunan lengkap teori von Neumann.

Tiga komponen mengerjakan keputusan biner yang sama. Masing-masing salah dengan probabilitas $p$, dan kesalahannya saling independen. Sebuah pemilih mayoritas yang dianggap sempurna mengambil hasil yang disepakati sedikitnya dua komponen.

Keluaran mayoritas salah jika tepat dua komponen salah atau ketiganya salah. Karena itu:

$$P(\text{mayoritas salah}) = 3p^2(1-p)+p^3$$

Untuk $p = 0{,}1$, hasilnya $0{,}028$, yaitu 2,8%, dibandingkan peluang kesalahan 10% pada satu komponen.

Perbaikan tersebut datang dari organisasi. Akan tetapi, coba ubah asumsi: ketiga komponen menerima masukan yang sama-sama keliru dan selalu membuat kesalahan yang sama. Pemungutan suara tidak lagi memberi keuntungan itu. Pemilih mayoritas juga dapat menjadi sumber kesalahan jika tidak sempurna.

Jadi, matematika memberi kesimpulan **di bawah asumsi tertentu**. Pemeriksaan empiris diperlukan untuk mengetahui apakah komponen dan pola kesalahan nyata memenuhi asumsi tersebut.

## 7.3 Mengapa mempelajari ciptaan sendiri masih memerlukan eksperimen?

Keberatannya terasa masuk akal: kita menulis programnya, sehingga seharusnya sudah mengetahui perilakunya.

Namun, contoh antrean telah menunjukkan bahwa mengetahui aturan tidak sama dengan mengetahui seluruh akibat interaksinya. Dalam sistem nyata, beban kerja pengguna juga dapat berbeda dari perkiraan pembuat.

Simon menggunakan perkembangan sistem *time-sharing* sebagai contoh. Dalam kisahnya, prediksi dan rancangan awal tidak cukup baik; sistem perlu dibangun, diamati, dan diperbaiki. Ia juga membahas penelitian empiris terhadap program permainan dan pembuktian teorema, ketika lingkungan tugas terlalu besar untuk memungkinkan prediksi kinerja yang memadai hanya dari uraian program. [S, hlm. 34–38]

Pembuktian dan eksperimen menjawab pertanyaan yang dapat saling melengkapi. Kita dapat membuktikan bahwa suatu algoritma menghasilkan jawaban tertentu jika syaratnya terpenuhi. Kita tetap perlu memeriksa apakah syarat itu berlaku dan apakah waktu, memori, atau perilaku penggunaan memenuhi kebutuhan.

Pernyataan Simon mengenai organisasi komputer yang lazim pada masanya dibaca sebagai konteks historis. Naskah ini tidak mengubah gambaran tersebut menjadi klaim bahwa semua komputer sepanjang masa harus mempunyai arsitektur atau tingkat paralelisme yang sama.

## 7.4 Dari komputer menuju model pemikiran

Jika perilaku tertentu bergantung terutama pada organisasi pemrosesan, komputer dapat dipakai untuk menyelidiki konsekuensi hipotesis mengenai organisasi pemikiran manusia. Model semacam itu tidak perlu menyalin seluruh bahan biologis untuk menghasilkan prediksi yang dapat diperiksa. [S, hlm. 38]

Namun, satu jawaban yang sama tidak membuktikan proses yang sama. Model yang hendak menjelaskan pemikiran perlu dibandingkan dengan bukti relevan, misalnya pola kesalahan, waktu penyelesaian, atau perubahan hasil ketika informasi dan tuntutan tugas berubah. Jenis pengujian ini adalah pengembangan metodologis di sini, bukan laporan bahwa Bab I sudah menjalankan semuanya.

::: important
**Latihan T7 — Tiga salinan untuk menghilangkan kesalahan**

Sebuah tim menggandakan program menjadi tiga salinan dan memakai suara mayoritas. Mereka mengklaim bahwa kesalahan pasti berkurang. Sebutkan tiga kondisi yang harus diperiksa. Jelaskan satu keadaan ketika ketiga salinan tetap memberikan jawaban salah yang sama.
:::

# 8. Apa yang sebenarnya diklaim oleh hipotesis sistem simbol fisik?

## 8.1 Mulai dari tanda yang belum berarti bagi sistem

Bayangkan layar menampilkan `A3`. Bagi petugas gudang, tanda itu mungkin menunjuk sebuah rak. Bagi program yang hanya menyalin karakter, `A3` mungkin tidak lebih dari pola yang dipindahkan.

Kita perlu membedakan beberapa hubungan:

| Hubungan | Apa yang perlu tersedia? |
|--------------------|------------------------------|
| Tanda sebagai pola fisik | Keadaan fisik yang dapat dibedakan dari keadaan lain |
| Struktur simbol | Susunan pola yang dapat disimpan dan dioperasikan |
| Penunjukan | Hubungan antara simbol dan objek, hubungan, atau tindakan yang direpresentasikan |
| Interpretasi instruksi | Kemampuan menjalankan proses yang ditunjuk oleh suatu struktur simbol |
| Penggunaan dalam tugas | Informasi masuk dan tindakan keluar yang menghubungkan pemrosesan dengan lingkungan |

: Dari tanda menuju penggunaan dalam tugas

Contoh rak merupakan pengembangan naskah ini. Dasar pembedaan tersebut terdapat pada uraian Simon tentang struktur simbol, proses, penunjukan, dan pelaksanaan program. [S, hlm. 39–41]

## 8.2 Apa yang membuatnya sebuah sistem simbol fisik?

Dalam uraian Simon, sistem mempunyai pola fisik yang berperan sebagai simbol, struktur yang tersusun dari simbol, dan proses untuk menciptakan, mengubah, menyalin, serta menghapusnya. Sebagian struktur merepresentasikan lingkungan; sebagian menunjuk proses yang dapat dijalankan. [S, hlm. 39–41]

Kata **fisik** penting karena operasi itu benar-benar berlangsung, membutuhkan realisasi material, waktu, dan sumber daya. Sebuah uraian logis di atas kertas tidak menjalankan dirinya sendiri tanpa proses fisik yang mewujudkannya.

Dalam tugas gudang, misalnya, identitas rak harus terhubung dengan keadaan gudang melalui pengamatan atau data yang andal. Hasil penalaran harus dapat digunakan untuk tindakan yang sesuai. Program yang benar-benar menjalankan aturan salah tetap dapat bertindak salah terhadap dunia.

Hubungan simbol dengan dunia dapat diperiksa melalui keberhasilan dan kegagalannya dalam tugas. Pemeriksaan tersebut belum sendirinya menyelesaikan semua persoalan filosofis mengenai makna, pengalaman sadar, atau pemahaman manusia. Jangan menyisipkan penyelesaian persoalan itu ke dalam definisi sistem simbol.

## 8.3 Mengapa kalkulator belum otomatis memiliki kecerdasan umum?

Kalkulator memproses representasi angka dan operasi. Kita dapat mengakui kemampuan tersebut tanpa menyimpulkan bahwa ia mampu menghadapi beragam lingkungan tugas, membentuk rencana, atau menyesuaikan tindakan pada masalah baru.

Ada jarak logis antara:

1. Memiliki beberapa operasi terhadap simbol.
2. Diatur sehingga dapat menyelesaikan suatu kelas tugas tertentu.
3. Memiliki sarana yang, dengan organisasi yang tepat, memungkinkan tindakan cerdas secara umum.

Hipotesis yang dibahas Simon berada pada tingkat klaim ketiga. Ia tidak mengatakan bahwa setiap perangkat yang menampilkan angka sudah cerdas secara umum. [S, hlm. 41–42]

## 8.4 Dua klaim yang harus diuji secara berbeda

Simon menyatakan hipotesis bahwa sistem simbol fisik memiliki sarana yang diperlukan dan memadai bagi tindakan cerdas secara umum. Pernyataan itu ia tempatkan sebagai hipotesis empiris. [S, hlm. 41–42]

| Bagian hipotesis | Arti klaim | Bukti yang relevan | Apa yang belum cukup? |
|-----------|--------------------|--------------------|---------------|
| **Kecukupan** | Organisasi sistem simbol yang sesuai dapat menghasilkan tindakan cerdas secara umum | Konstruksi sistem dengan kemampuan yang relevan, diuji pada tuntutan yang memadai | Keberhasilan satu kalkulasi atau satu tugas sempit |
| **Keharusan** | Sistem yang bertindak cerdas secara umum memerlukan kemampuan yang termasuk dalam sistem simbol fisik yang dimaksud | Bukti mengenai bagaimana sistem cerdas benar-benar bekerja; pencarian kemungkinan tandingan | Keberhasilan satu program simbolik |

: Kecukupan dan keharusan dalam hipotesis sistem simbol fisik

Kecukupan berbicara tentang apa yang dapat diwujudkan dengan sarana tertentu. Keharusan berbicara tentang apakah sarana itu tidak dapat ditiadakan. Keduanya tidak saling membuktikan.

Simon mengaitkan konstruksi program dengan bukti bagi kecukupan, serta data pemikiran manusia dengan dukungan bagi keharusan. Pembacaan yang hati-hati harus mempertahankan kata **dukungan**: bukti dari sistem yang telah diamati tidak menjadi pembuktian deduktif mengenai setiap kemungkinan kecerdasan. [S, hlm. 42]

## 8.5 Tiga lompatan kesimpulan yang perlu dihindari

::: warning
**“Keluaran sama, berarti proses sama.”** Kesimpulan ini melupakan bahwa implementasi berbeda dapat menghasilkan perilaku serupa. Diperlukan pengujian yang membedakan proses alternatif.

**“Memanipulasi simbol, berarti memahami semua yang direpresentasikan.”** Kemampuan memindahkan atau mengubah tanda belum menetapkan bagaimana tanda terhubung dengan lingkungan, seberapa baik penggunaannya, atau cakupan kemampuan sistem.

**“Berhasil pada tugas tertentu, berarti hipotesis kecerdasan umum sudah terbukti.”** Keberhasilan sempit dapat memberi bukti yang relevan, tetapi keluasan kesimpulan harus sebanding dengan keluasan pengujiannya.
:::

Posisi ini memungkinkan kita memahami keseriusan hipotesis Simon tanpa harus menerimanya sebagai fakta final atau menolaknya hanya dengan menunjuk keterbatasan sebuah kalkulator.

::: important
**Latihan T8 — Dari permainan menuju pikiran**

Sebuah program mengalahkan manusia dalam satu permainan. Seorang peneliti menyimpulkan bahwa program tersebut memiliki kecerdasan umum, menggunakan proses berpikir yang sama dengan manusia, dan membuktikan bahwa semua kecerdasan harus berbentuk sistem simbol. Nilai ketiga kesimpulan secara terpisah. Bukti tambahan seperti apa yang relevan bagi masing-masing?
:::

# 9. Mengapa mengetahui keputusan terbaik berbeda dari mampu menemukannya?

## 9.1 Kembalinya persoalan lingkungan dalam

Andaikan sebuah tugas sudah mempunyai tujuan yang jelas dan beberapa pilihan tindakan. Kita mungkin dapat mendefinisikan tindakan yang paling baik jika seluruh keadaan diketahui dan seluruh konsekuensi dapat dihitung.

Tetapi pelaku nyata perlu memperoleh informasi, menyimpan sebagian informasi itu, menelusuri pilihan, menghitung konsekuensi, dan selesai sebelum waktu habis. Definisi jawaban terbaik belum menyediakan proses untuk menemukannya.

Persoalan ini mengulang contoh motor dalam bentuk lain. Motor dapat mengetahui arah perintah melalui pengendalinya tetapi tidak mampu membalik cukup cepat. Pengambil keputusan dapat mempunyai kriteria yang jelas tetapi tidak mampu menelusuri semua pilihan pada waktu yang tersedia.

## 9.2 Apa yang diperoleh dan disembunyikan oleh idealisasi?

Simon menutup Bab I dengan pengantar kepada teori ekonomi yang mengidealkan rasionalitas. Perhatian dapat diarahkan pada keputusan yang optimal bagi tujuan dalam lingkungan tertentu, sementara keterbatasan pemrosesan internal mendapat perhatian berbeda-beda dalam teori yang berbeda. [S, hlm. 42–43]

Idealisasi dapat berguna: ia membantu menjelaskan apa yang dituntut lingkungan jika penyesuaian berhasil. Namun, ia dapat menyembunyikan masalah jika kemampuan menemukan keputusan tersebut justru merupakan pembatas utama.

| Pertanyaan | Hal yang diperiksa |
|------------------------------|--------------------|
| Apa keputusan yang baik menurut tujuan dan kondisi yang ditentukan? | Kualitas hasil atau pilihan |
| Proses apa yang dapat dijalankan pelaku untuk memperoleh keputusan? | Informasi, pencarian, perhitungan, waktu, dan sumber daya |

: Keputusan yang baik dan proses untuk menemukannya

Pembedaan ini membuka pembahasan rasionalitas substantif dan prosedural pada bab berikutnya. Bab I belum memberikan seluruh teori mengenai kedua hal itu; ia membangun alasan mengapa kita perlu mempelajari lingkungan dalam pemikiran.

## 9.3 Lebih dari satu tujuan

Dalam banyak rancangan, waktu, ketepatan, biaya, dan kemudahan penggunaan dapat saling membatasi. Pernyataan “pilih yang terbaik” masih belum lengkap sebelum kita mengetahui hubungan antarkriteria tersebut dan siapa yang berhak menetapkannya.

Ini pengembangan dari pembedaan tujuan dan kinerja dalam naskah ini. Kita tidak boleh menyimpulkan bahwa ada satu optimum yang disepakati hanya karena suatu tabel berisi angka.

::: important
**Latihan T9 — Jawaban terbaik yang datang terlambat**

Metode A menjamin menemukan solusi terbaik menurut satu ukuran, tetapi membutuhkan dua hari. Keputusan harus dibuat dalam sepuluh menit. Metode B menemukan solusi yang memenuhi seluruh syarat wajib dalam delapan menit. Apa yang perlu ditanyakan sebelum memilih? Jelaskan mengapa jawaban “A lebih rasional karena optimal” dan “B pasti lebih rasional karena cepat” sama-sama belum memadai.
:::

# 10. Dapatkah kerangka ini dipakai untuk menganalisis kegagalan yang belum kita kenal?

## 10.1 Kasus transfer: asisten AI untuk permintaan administrasi

Seluruh kasus di bagian ini hipotetis. Ini bukan laporan pengujian atau penilaian terhadap proyek tertentu.

Sebuah asisten AI diuji dengan 100 permintaan sintetis mengenai pencarian data inventori rumah sakit. Semua jawaban memenuhi kriteria pengujian. Ketika dipakai staf dalam lingkungan uji operasional, muncul keluhan: permintaan disalahartikan, barang yang dipilih tidak sesuai, dan jawaban kadang terlalu lambat.

Tim segera mengajukan kesimpulan: “Modelnya kurang pintar; kita perlu mengganti model.”

Kesimpulan itu mungkin akhirnya benar, tetapi belum mengikuti bukti yang tersedia. Kata “model” bisa menunjuk hanya satu bagian dari keseluruhan sistem. Kita belum mengetahui apakah perbedaan berasal dari kemampuan menafsirkan permintaan, representasi data, pemetaan istilah, kondisi penggunaan, atau standar keberhasilan.

::: important
**Latihan T10 — Tulis diagnosis sebelum membaca pembahasan.**

Susun jawaban sepanjang kira-kira 300–500 kata yang mencakup:

1. Tujuan dan kriteria keberhasilan yang perlu diperjelas.
2. Batas sistem serta unsur internal dan eksternal yang akan kamu periksa.
3. Sedikitnya tiga hipotesis penyebab yang benar-benar berbeda.
4. Bukti atau eksperimen yang dapat membedakan hipotesis tersebut.
5. Satu hal yang telah didukung hasil 100/100 dan dua hal yang belum didukungnya.
6. Kondisi yang akan membuatmu memilih perubahan model, perubahan integrasi, atau perubahan lingkungan tugas.

Hindari jawaban “periksa semuanya”. Pilih urutan pemeriksaan yang mempunyai alasan, lalu nyatakan informasi yang dapat mengubah keputusanmu.
:::

## 10.2 Apa yang berubah dalam cara kita melihat sebuah sistem?

Pada awal bab, kita mungkin menganggap bahwa penjelasan jam terletak di dalam jam. Sekarang kita dapat membedakan beberapa pertanyaan yang dahulu bercampur.

| Pertanyaan | Jenis jawaban yang diperlukan |
|------------------------------|------------------------------|
| Apa yang terjadi? | Pengamatan perilaku dan konteksnya |
| Bagaimana itu dapat terjadi? | Mekanisme dan hubungan sebab-akibat |
| Untuk apa sistem dipakai? | Tujuan, fungsi, dan pihak yang berkepentingan |
| Mengapa hasil dianggap berhasil? | Ukuran dan kriteria yang dinyatakan |
| Mengapa isi yang berbeda dapat memberi hasil serupa? | Organisasi fungsional dan syarat kesetaraan |
| Mengapa kita boleh mengabaikan sebagian detail? | Alasan bahwa detail itu tidak menentukan aspek yang diteliti dalam rentang tersebut |
| Bagaimana mengetahui konsekuensi yang rumit? | Analisis dan simulasi, kemudian hubungan dengan bukti |
| Kapan kesimpulan berhenti berlaku? | Batas kemampuan, batas model, dan perubahan lingkungan |

: Pertanyaan yang kini dapat dibedakan

Hubungan antarpertanyaan itu merupakan kekuatan utama kerangka Simon. Tujuan memberi arah evaluasi; lingkungan memberi tuntutan; organisasi internal menyediakan kemampuan; interaksi menghasilkan perilaku. Deskripsi fungsional memungkinkan abstraksi, dan abstraksi memungkinkan banyak realisasi serta model. Batas kemampuan dan hasil pengujian menentukan kapan abstraksi harus diperinci kembali.

Kita tidak memperoleh izin untuk mengabaikan materi, sejarah, atau mekanisme. Kita memperoleh cara untuk menentukan **kapan masing-masing diperlukan bagi pertanyaan yang sedang dijawab**.

## 10.3 Batas kerangka Bab I

Kerangka tujuan, lingkungan dalam, dan lingkungan luar bukan mesin yang otomatis mengeluarkan diagnosis. Kita tetap membutuhkan data dan pengetahuan bidang untuk menemukan mekanisme yang benar.

Kerangka ini juga tidak sendirinya menentukan tujuan mana yang layak, menyelesaikan konflik antarorang, mengidentifikasi proses internal secara unik dari keluaran, atau membuktikan hakikat kecerdasan. Jika dipakai untuk menjelaskan segala hal sesudah kejadian tanpa menghasilkan prediksi atau pengujian pembeda, kerangka tersebut kehilangan banyak kegunaannya.

Sebelum beralih ke pembahasan latihan, coba jelaskan kembali satu sistem yang kamu kenal. Nyatakan apa yang ingin dicapai, bagaimana kemampuan internal bertemu dengan lingkungan, dan pengamatan apa yang dapat menunjukkan bahwa penjelasanmu keliru. Kemampuan melakukan itu lebih bermakna daripada kemampuan mengulang kata *interface*.

<!-- pagebreak -->

# Pembahasan latihan: membandingkan alasan, bukan menghafal jawaban

Pembahasan berikut bukan satu-satunya susunan jawaban yang sah. Jawaban yang kuat menghubungkan klaim dengan asumsi dan bukti. Jika jawabanmu berbeda, periksa apakah perbedaannya berasal dari fakta yang diasumsikan, batas sistem, atau kriteria yang digunakan.

## T1. Kinerja atau penilaian?

Kemungkinan pertama ialah kedua pengguna memakai **toleransi berbeda** terhadap hasil yang sama. Kita perlu mengetahui keperluan dan batas penyimpangan masing-masing. Kemungkinan kedua ialah ukuran yang dicatat tidak menangkap **aspek yang dipersoalkan pengguna**, misalnya hasil rata-rata sama tetapi kestabilan pembacaan berbeda. Kita perlu memeriksa data yang lebih lengkap dan definisi “hasil yang sama”.

Kedua kemungkinan itu membedakan perubahan kriteria dari ketidaklengkapan deskripsi kinerja. Menyebut pengguna kedua terlalu menuntut belum menjawab apakah tuntutannya memang diperlukan bagi tugasnya.

## T2. Dari manfaat ke tujuan?

Bayangan dapat berfungsi sebagai tempat berteduh dalam penggunaan sekarang. Itu belum membuktikan maksud perancang atau sebab historis bentuk bangunan. Bangunan mungkin dirancang untuk kebutuhan lain, lalu manfaat bayangannya ditemukan kemudian.

Untuk klaim tentang maksud diperlukan bukti yang relevan, misalnya catatan rancangan atau penjelasan pembuat. Untuk klaim tentang sebab bentuk, perlu ditelusuri faktor yang benar-benar memengaruhi keputusan atau proses pembentukannya. Manfaat aktual dapat benar meskipun penjelasan mengenai asal-usulnya salah.

## T3. Tujuan sebagai bukti?

Premis yang hilang mencakup apakah organisasi mempunyai informasi yang memadai, kapasitas pelayanan, aturan kerja yang mendukung, serta kemampuan memilih dan menerapkan tindakan yang diperlukan. Mungkin pula tujuan cepat bersaing dengan tujuan lain yang tidak disebutkan.

Pengamatan bahwa laju permintaan melampaui kapasitas pelayanan dapat menggagalkan prediksi waktu tunggu minimum meskipun keinginan melayani cepat sungguh-sungguh. Pengamatan tersebut belum otomatis menjelaskan seluruh keterlambatan; ia menunjukkan bahwa pernyataan tujuan tidak cukup sebagai dasar prediksi.

## T4. Dua penghitung yang “sama”

Hasil awal dapat sepenuhnya benar. Ia mendukung kesetaraan hasil pada jumlah, laju, bentuk pulsa, dan kondisi yang diuji. Ia belum membuktikan kesetaraan pada seluruh laju masukan.

Uji pembeda yang langsung ialah menaikkan laju pulsa secara bertahap sambil mempertahankan jumlah, bentuk pulsa, penyetelan awal, dan cara membaca hasil. Bandingkan jumlah masukan acuan dengan hasil masing-masing alat. Jika bentuk pulsa ikut berubah, kita belum memisahkan pengaruh laju dari kualitas sinyal.

Pelajarannya ialah menyatakan ranah kesetaraan dengan tepat. Hilangnya kesetaraan pada kondisi baru tidak membuat pengamatan lama palsu, tetapi menggagalkan generalisasi yang terlalu luas.

## T5. Mengapa koreksi malah memburuk?

Hipotesis pertama: terdapat **penundaan** antara pengukuran dan tindakan sehingga koreksi menanggapi keadaan lama. Catat waktu pengukuran, pengiriman perintah, dan perubahan keluaran; kemudian ubah penundaan secara terkendali jika memungkinkan.

Hipotesis kedua: **koreksi terlalu kuat** sehingga keluaran melewati target dan memicu koreksi berlawanan. Pertahankan kondisi gangguan dan penundaan, lalu bandingkan respons pada kekuatan koreksi berbeda.

Kesalahan sensor atau batas kapasitas juga dapat berperan. Jawaban yang kuat tidak memilih penyebab hanya karena terdengar masuk akal; ia mencari perubahan prediksi yang dapat diamati.

## T6. Dua model yang cocok

Kecocokan mendukung kemampuan mereproduksi aspek data lama yang diperiksa. Ia belum menentukan mekanisme mana yang benar dan belum menetapkan ketepatan pada kondisi baru.

Cari kondisi ketika kedua model memberikan prediksi berbeda dan ketika pengukuran mampu membedakannya. Pada contoh motor, kecepatan perubahan perintah atau beban dapat menjadi calon variabel, tetapi harus dipilih berdasarkan perbedaan model yang sebenarnya.

Jika kedua model memprediksi hal yang sama pada semua kondisi yang dapat diuji saat ini, bukti tersebut memang belum dapat memilih salah satunya. Mengakui ketidakpastian ini lebih kuat daripada memilih model dengan visualisasi paling menarik.

## T7. Tiga salinan program

Periksa setidaknya apakah kesalahan salinan cukup independen, apakah masukan dan spesifikasi tugas benar, serta apakah penggabung suara bekerja sebagaimana diasumsikan.

Tiga salinan dari program dengan cacat logika yang sama dapat menghasilkan jawaban salah identik pada masukan yang memicu cacat itu. Ketiganya juga bisa memproses data yang sama-sama keliru. Menambah salinan tidak dengan sendirinya mengubah jenis atau ketergantungan kesalahannya.

Rumus pada Bagian 7 bukan janji bahwa setiap bentuk redundansi memperbaiki sistem. Ia menunjukkan secara tepat asumsi mana yang menghasilkan perbaikan dalam contoh tersebut.

## T8. Program permainan

| Kesimpulan peneliti | Penilaian | Bukti tambahan yang relevan |
|--------------|--------------------|--------------------|
| Memiliki kecerdasan umum | Keberhasilan yang diketahui masih khusus pada satu permainan | Cakupan tugas dan penyesuaian yang jauh lebih luas, dengan kriteria “umum” yang jelas |
| Berpikir dengan proses yang sama dengan manusia | Keluaran atau hasil permainan tidak menentukan proses secara unik | Prediksi proses yang membedakan model, pola kesalahan, waktu, dan respons terhadap perubahan tugas |
| Semua kecerdasan harus berbentuk sistem simbol | Satu keberhasilan tidak membuktikan keharusan universal | Penyelidikan mekanisme sistem cerdas dan kemungkinan tandingan terhadap klaim keharusan |

: Menilai tiga kesimpulan peneliti

Bukti tambahan tersebut memperjelas arah penelitian, bukan menjamin bahwa satu rangkaian pengujian terbatas akan menyelesaikan seluruh hipotesis. Keberhasilan program tetap merupakan temuan yang bernilai pada cakupan yang benar-benar diuji.

## T9. Jawaban terbaik yang datang terlambat

Perlu diketahui apakah tenggat sepuluh menit merupakan syarat wajib, seberapa baik hasil B pada ukuran yang relevan, apa akibat keputusan yang terlambat, dan apakah ada alternatif lain. Periksa pula apakah jaminan optimalitas A berlaku bagi model yang sesuai dengan persoalan nyata.

Jika tenggat benar-benar wajib, A dalam bentuk sekarang tidak memenuhi keseluruhan tugas, meskipun optimal pada satu ukuran yang mengabaikan waktu. B merupakan kandidat yang lebih layak jika seluruh syarat yang dinyatakan memang benar, tetapi label “cepat” saja belum menjamin mutu proses atau hasilnya.

Penilaian perlu mencakup keseluruhan tuntutan, bukan memilih satu sifat lalu memperlakukannya sebagai seluruh rasionalitas.

## T10. Diagnosis asisten AI

Mulailah dengan memperjelas hasil yang diperlukan: apakah sistem harus menemukan barang yang dimaksud, mengenali ketika permintaan ambigu, menampilkan informasi yang sesuai hak akses, dan menjawab dalam batas waktu tertentu? “Memberi jawaban yang terdengar benar” tidak memadai jika tugasnya menemukan entitas yang benar.

Untuk diagnosis awal, pilih batas sistem yang mencakup penerimaan permintaan, pemrosesan bahasa, pemetaan istilah ke data, akses data, dan penyajian hasil. Jika database diperlakukan sebagai layanan luar, catat kontraknya; jika dimasukkan sebagai bagian internal, pertahankan pilihan itu selama analisis. Pengguna, variasi bahasa, beban permintaan, dan kondisi pengoperasian merupakan bagian lingkungan yang perlu diperinci.

| Hipotesis | Pengamatan yang diharapkan | Uji pembeda |
|--------------|--------------------|--------------------|
| Pemahaman permintaan kurang memadai | Makna yang diekstrak salah meskipun informasi tugas tersedia | Bandingkan keluaran tahap pemahaman dengan acuan yang diperiksa, pada ragam ungkapan baru |
| Pemetaan istilah ke barang keliru | Maksud benar, tetapi identitas barang salah | Berikan maksud yang sudah dikoreksi kepada pemetaan yang sama |
| Data atau konteks yang tersedia tidak memadai | Sistem tidak menerima informasi yang diperlukan untuk membedakan barang | Pertahankan permintaan, lalu lengkapi konteks yang relevan secara terkendali |
| Pengujian sintetis terlalu sempit | Keberhasilan turun pada variasi yang tidak tercakup | Kelompokkan jenis permintaan dan uji contoh baru yang terpisah dari penyusunan sistem |
| Beban atau integrasi menambah waktu | Makna dan hasil benar, tetapi keterlambatan muncul pada tahap tertentu | Catat waktu per tahap dan bandingkan beban terkendali |

: Hipotesis penyebab kegagalan asisten AI

Urutan yang masuk akal ialah menelusuri beberapa kegagalan dari masukan hingga keluaran, kemudian memilih uji yang paling mampu membedakan dugaan yang masih tersisa. Urutan itu lebih informatif daripada mengganti banyak komponen sekaligus dan kehilangan pengetahuan tentang penyebab perubahan.

Hasil 100/100 mendukung keberhasilan pada kumpulan dan kriteria yang diuji, dengan asumsi pemeriksaannya benar. Ia belum menetapkan keterwakilan seluruh permintaan operasional atau kesamaan perilaku pada beban dan integrasi berbeda. Jika contoh yang sama dipakai berulang kali untuk menyetel sistem, hasilnya juga belum merupakan pengujian independen atas kemampuan transfer.

Perubahan model lebih beralasan jika kegagalan pemahaman bertahan setelah konteks dan pemetaan dipastikan memadai. Perubahan integrasi lebih beralasan jika makna sudah benar tetapi data, identitas, atau penyampaian hasil salah. Perubahan lingkungan tugas lebih beralasan jika masukan memang kekurangan informasi dan alur klarifikasi dapat memperbaikinya. Pilihan harus mengikuti kebutuhan penggunaan, bukan sekadar menaikkan skor pengujian.

<!-- pagebreak -->

# Lampiran A. Peta keterlacakan ke Bab I sumber

Tabel ini mempertahankan seluruh subbagian utama sumber sebagai alat audit. Pemindahan urutan bertujuan membangun pemahaman; pemetaan tidak berarti setiap detail sejarah, contoh, atau kutipan paten direproduksi lengkap.

| Bagian dalam [S] | Halaman tercetak | Halaman PDF | Tempat pengembangan dalam naskah ini |
|----------------------------|-------:|-------:|---------------|
| Pembukaan: sains, Stevin, dan dunia buatan | 1–6 | 5–10 | 2.1–2.3 |
| Yang Artifisial | 6–9 | 10–13 | 2.3–2.5; 4.6 |
| Lingkungan sebagai Pembentuk | 9–11 | 13–15 | 1.1–1.5; 3.1–3.3 |
| Artefak sebagai “Antarmuka” | 11–12 | 15–16 | 3.2–3.3 |
| Penjelasan Fungsional, termasuk homeostasis | 12–15 | 16–19 | 3.4; 5.1–5.2 |
| Deskripsi Fungsional dan Sintesis | 15–22 | 19–26 | 4.1–4.6 |
| Batas-Batas Adaptasi | 22–23 | 26–27 | 5.3–5.5 |
| Memahami melalui Simulasi | 23–24 | 27–28 | 6.1–6.2 |
| Teknik-Teknik Simulasi | 24–26 | 28–30 | 6.2 |
| Simulasi sebagai Sumber Pengetahuan Baru | 26–28 | 30–32 | 6.3 |
| Simulasi Sistem yang Belum Dipahami dengan Baik | 28–31 | 32–35 | 6.4–6.6 |
| Komputer sebagai Artefak | 31–32 | 35–36 | 7.1 |
| Komputer sebagai Objek Abstrak | 32–34 | 36–38 | 7.2 |
| Komputer sebagai Objek Empiris | 34–38 | 38–42 | 7.3 |
| Komputer dan Pemikiran | 38 | 42 | 7.4 |
| Sistem Simbol: Artefak Rasional | 39 | 43 | 8.1–8.3 |
| Kemampuan Dasar Sistem Simbol | 39–41 | 43–45 | 8.1–8.2 |
| Kecerdasan sebagai Komputasi | 41–42 | 45–46 | 8.3–8.5 |
| Ekonomi: Rasionalitas Abstrak | 42–43 | 46–47 | 9.1–9.2 |

: Peta keterlacakan ke Bab I sumber

**Batas cakupan:** contoh Stevin dipakai untuk menerangkan peran representasi dan prinsip, bukan sebagai pembuktian mekanika lengkap. Rangkaian paten dan sejarah penelitian heuristik dipadatkan, tetapi perannya dalam argumen dipertahankan. Pembahasan rasionalitas berhenti pada pengantar yang disediakan Bab I. Kritik terhadap hipotesis sistem simbol di sini membahas cakupan inferensi; naskah ini bukan tinjauan menyeluruh atas perdebatan kecerdasan atau penelitian AI setelah buku tersebut.

# Lampiran B. Bagaimana kritik terhadap versi sebelumnya ditangani?

| Kritik dalam [D] | Perubahan yang dilakukan | Cara memeriksa hasilnya |
|--------------------|--------------------|--------------------|
| Definisi muncul sebelum kebutuhan konsep dibangun | Tiga percobaan jam mendahului istilah teknis; penghitung diturunkan dari tuntutan tugas | Dapatkah pembaca menjelaskan mengapa komponen saja tidak cukup? |
| Kedalaman tidak merata | Porsi utama diberikan pada deskripsi fungsional, batas adaptasi, dua persoalan simulasi, dan sistem simbol | Dapatkah pembaca merekonstruksi argumen, bukan hanya menyebut topiknya? |
| Deskripsi Fungsional dan Sintesis melemah | Menjadi pusat Bagian 4, mencakup keadaan, transduser, organisasi motor, generalisasi, dan keterwujudan | Dapatkah pembaca menyusun spesifikasi fungsional tanpa langsung memilih perangkat? |
| Contoh berpindah terlalu cepat | Jam, penghitung, dan motor dipakai kembali untuk beberapa tahap; antrean berlanjut ke kajian komputer | Apakah hubungan antarcontoh membantu mengikuti argumen? |
| Tujuan, fungsi, kemampuan, perilaku, dan kinerja bercampur | Pembedaan eksplisit serta pemisahan proses kausal dan evaluasi | Dapatkah pembaca mengenali perubahan kriteria tanpa perubahan perilaku? |
| Pembaca terlalu pasif | Jeda berpikir dan 10 latihan; pembahasan ditempatkan terpisah | Apakah jawaban dapat dibuat sebelum melihat pembahasan? |
| Visual belum membantu penalaran | Tabel perubahan variabel, kapasitas dan asumsi, serta dua diagram hubungan sebab-akibat | Hubungan apa yang menjadi lebih mudah diperiksa melalui setiap visual? |
| Rujukan sumber lemah | Rujukan halaman pada argumen utama dan pemetaan seluruh subbagian sumber | Apakah pembaca dapat kembali ke bagian sumber yang tepat? |

: Penanganan kritik terhadap versi sebelumnya

Tabel ini menunjukkan perubahan yang dapat diperiksa pada dokumen. Ia tidak membuktikan bahwa semua pembaca akan belajar lebih baik. Klaim efektivitas pembelajaran memerlukan pengujian terhadap pembaca.

# Lampiran C. Menguji apakah pemahaman benar-benar bertambah

## C.1 Rubrik penilaian mandiri

Nilai jawaban T10 pada lima dimensi berikut: **ketepatan pembedaan konsep, hubungan sebab-akibat, kejelasan asumsi dan batas, kualitas pengujian pembeda, serta kesesuaian kesimpulan dengan bukti**.

Gunakan skala yang sama untuk masing-masing dimensi:

| Skor | Bukti pada jawaban |
|---:|------------------------------------------|
| 0 | Tidak dibahas atau mengandung kekeliruan pokok |
| 1 | Istilah disebut, tetapi belum dipakai untuk menganalisis kasus |
| 2 | Penalaran relevan, tetapi satu hubungan atau syarat penting belum dijelaskan |
| 3 | Penalaran jelas, bersyarat, dan dihubungkan dengan bukti atau pengujian yang sesuai |

: Skala penilaian per dimensi

Jumlah maksimum 15. Ini alat refleksi, bukan instrumen psikometris yang telah divalidasi dan bukan sertifikat penguasaan. Skor rendah pada satu dimensi menunjukkan bagian yang perlu dibaca kembali; skor tinggi tetap perlu diperiksa melalui kasus lain.

## C.2 Uji transfer yang belum diberi pembahasan

Sebuah sistem parkir menghitung jumlah kendaraan di dalam gedung. Perhitungannya benar pada jam sepi, tetapi meleset saat jam pulang. Pengelola mengusulkan mengganti layar dengan layar yang lebih besar karena petugas sulit membaca angka.

Susun diagnosis yang memisahkan masalah penghitungan dari masalah pembacaan, mempertimbangkan beberapa batas sistem, dan mengusulkan pengujian yang dapat menunjukkan apakah perubahan layar menyelesaikan keluhan yang dimaksud. Jangan menganggap terlebih dahulu bahwa hanya ada satu masalah.

Kemampuan menggunakan gagasan yang sama pada kasus ini memberi bukti transfer yang lebih baik daripada mengulang jawaban kasus AI. Jika jawaban masih sulit dibangun tanpa melihat naskah, gunakan kesulitan itu untuk menentukan konsep yang perlu diperiksa kembali.

## C.3 Apa yang diperlukan untuk menyebut versi ini lebih efektif?

Untuk menilai dokumennya, minta pembaca menjawab kasus yang sebanding sebelum dan sesudah belajar, lalu gunakan rubrik yang sama. Hindari memakai kasus persis sama dengan contoh yang telah dibahas. Jika ingin membandingkan dengan versi lama, gunakan pembaca atau rancangan perbandingan yang memperhitungkan perbedaan pengetahuan awal dan waktu belajar.

Periksa tiga hasil secara terpisah: apakah teks dapat diikuti, apakah alasan di balik konsep dapat dijelaskan, dan apakah konsep dapat dipakai pada masalah baru. Pengujian tertunda dengan kasus berbeda juga dapat membantu membedakan pemahaman yang bertahan dari ingatan sesaat atas pembahasan.

Naskah ini telah menyediakan argumen, batas, rujukan, dan latihan untuk mendukung tujuan tersebut. Keberhasilannya sebagai bahan belajar tetap perlu dilihat pada penalaran yang benar-benar dapat dibangun oleh pembacanya.
