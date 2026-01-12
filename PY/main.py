# Menyiapkan list kosong untuk menyimpan data tumpukan
stack = [] 
# Menyiapkan list kosong untuk menyimpan data antrean
queue = [] 

# Fungsi untuk mengelola menu pengurutan (Sorting)
def menu_sorting():
    # Mengambil input string, memisahkan berdasarkan spasi, dan mengubahnya menjadi list integer
    data = list(map(int, input("Masukkan data (pisahkan dengan spasi): ").split()))
    while True:
        print("\n--- MENU SORTING ---")
        print("1. Sorting Ascending")
        print("2. Sorting Descending")
        print("3. Kembali")
        pilihan = input("Pilih menu: ")

        if pilihan == "1":
            # sorted(data) mengurutkan dari terkecil ke terbesar
            print("Hasil Ascending:", sorted(data))
        elif pilihan == "2":
            # reverse=True mengurutkan dari terbesar ke terkecil
            print("Hasil Descending:", sorted(data, reverse=True))
        elif pilihan == "3":
            # Keluar dari loop menu_sorting dan kembali ke main()
            break 
        else:
            print("Pilihan tidak valid!")

# Fungsi untuk mengelola tumpukan (Stack)
def menu_stack():
    while True:
        print("\n--- MENU STACK (LIFO) ---")
        print("1. Push") # Menambah data
        print("2. Pop")  # Mengambil data terakhir
        print("3. Tampilkan Stack")
        print("4. Kembali")
        pilihan = input("Pilih menu: ")

        if pilihan == "1":
            item = input("Masukkan data: ")
            # append() menambahkan elemen ke posisi paling akhir (atas tumpukan)
            stack.append(item)
            print("Data masuk ke stack.")
        elif pilihan == "2":
            # Mengecek apakah stack memiliki isi (tidak kosong)
            if stack:
                # pop() menghapus dan mengembalikan elemen terakhir
                print("Data keluar:", stack.pop())
            else:
                print("Stack kosong!")
        elif pilihan == "3":
            print("Isi Stack:", stack)
        elif pilihan == "4":
            break
        else:
            print("Pilihan tidak valid!")

# Fungsi untuk mengelola antrean (Queue)
def menu_queue():
    while True:
        print("\n--- MENU QUEUE (FIFO) ---")
        print("1. Enqueue") # Menambah antrean
        print("2. Dequeue") # Mengambil antrean pertama
        print("3. Tampilkan Queue")
        print("4. Kembali")
        pilihan = input("Pilih menu: ")

        if pilihan == "1":
            item = input("Masukkan data: ")
            # append() menambahkan elemen ke posisi paling belakang antrean
            queue.append(item)
            print("Data masuk ke queue.")
        elif pilihan == "2":
            # Mengecek apakah queue memiliki isi
            if queue:
                # pop(0) menghapus dan mengembalikan elemen indeks pertama (paling depan)
                print("Data keluar:", queue.pop(0))
            else:
                print("Queue kosong!")
        elif pilihan == "3":
            print("Isi Queue:", queue)
        elif pilihan == "4":
            break
        else:
            print("Pilihan tidak valid!")

# Fungsi utama untuk menjalankan aplikasi
def main():
    while True:
        print("\n===== MENU UTAMA =====")
        print("1. Sorting")
        print("2. Stack")
        print("3. Queue")
        print("4. Keluar")
        pilihan = input("Pilih menu: ")

        if pilihan == "1":
            menu_sorting() # Memanggil fungsi sorting
        elif pilihan == "2":
            menu_stack()   # Memanggil fungsi stack
        elif pilihan == "3":
            menu_queue()   # Memanggil fungsi queue
        elif pilihan == "4":
            print("Program selesai.")
            break # Berhenti dari loop utama dan menutup program
        else:
            print("Pilihan tidak valid!")

# Memanggil fungsi main pertama kali saat file dijalankan
main()