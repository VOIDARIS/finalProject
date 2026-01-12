program SortingStackQueue;

uses crt; { Menggunakan unit crt untuk fungsi clrscr dan manipulasi layar }

const
  MAX = 100; { Menentukan batas maksimal elemen array adalah 100 }

var
  stack: array[1..MAX] of string; { Array untuk menyimpan data Stack }
  queue: array[1..MAX] of string; { Array untuk menyimpan data Queue }
  topStack: integer = 0;          { Penunjuk indeks teratas pada Stack }
  frontQueue, rearQueue: integer; { frontQueue: penunjuk depan, rearQueue: penunjuk belakang }

{ ================= MENU SORTING ================= }
procedure MenuSorting;
var
  data: array[1..MAX] of integer; { Array lokal untuk menampung angka yang akan diurutkan }
  n, i, j, pilihan, temp: integer;
begin
  clrscr; { Membersihkan layar }
  write('Masukkan jumlah data: ');
  readln(n); { Input jumlah elemen yang ingin diurutkan }

  for i := 1 to n do
  begin
    write('Data ke-', i, ': ');
    readln(data[i]); { Input data angka satu per satu }
  end;

  repeat
    writeln;
    writeln('--- MENU SORTING ---');
    writeln('1. Ascending');
    writeln('2. Descending');
    writeln('3. Kembali');
    write('Pilih: ');
    readln(pilihan);

    if pilihan = 1 then { Logika Ascending (Kecil ke Besar) }
    begin
      for i := 1 to n-1 do
        for j := i+1 to n do
          if data[i] > data[j] then { Jika elemen kiri > kanan, maka tukar }
          begin
            temp := data[i];
            data[i] := data[j];
            data[j] := temp;
          end;

      writeln('Hasil Ascending:');
      for i := 1 to n do write(data[i], ' '); { Cetak hasil urut }
      writeln;
    end
    else if pilihan = 2 then { Logika Descending (Besar ke Kecil) }
    begin
      for i := 1 to n-1 do
        for j := i+1 to n do
          if data[i] < data[j] then { Jika elemen kiri < kanan, maka tukar }
          begin
            temp := data[i];
            data[i] := data[j];
            data[j] := temp;
          end;

      writeln('Hasil Descending:');
      for i := 1 to n do write(data[i], ' '); { Cetak hasil urut }
      writeln;
    end;
  until pilihan = 3; { Keluar ke menu utama jika pilih 3 }
end;

{ ================= MENU STACK ================= }
procedure MenuStack;
var
  pilihan: integer;
  item: string;
  i: integer;
begin
  repeat
    writeln;
    writeln('--- MENU STACK (LIFO) ---');
    writeln('1. Push');      { Menambah data ke atas }
    writeln('2. Pop');       { Mengambil data teratas }
    writeln('3. Tampilkan'); { Melihat isi stack }
    writeln('4. Kembali');
    write('Pilih: ');
    readln(pilihan);

    case pilihan of
      1: { Logika PUSH }
        begin
          if topStack < MAX then
          begin
            write('Masukkan data: ');
            readln(item);
            inc(topStack); { Naikkan penunjuk top }
            stack[topStack] := item; { Isi data ke posisi top }
            writeln('Data masuk ke stack.');
          end
          else writeln('Stack penuh!');
        end;

      2: { Logika POP }
        begin
          if topStack > 0 then
          begin
            writeln('Data keluar: ', stack[topStack]);
            dec(topStack); { Turunkan penunjuk top (data dianggap terhapus) }
          end
          else writeln('Stack kosong!');
        end;

      3: { Logika Tampil Stack }
        begin
          writeln('Isi Stack:');
          for i := 1 to topStack do writeln(i, '. ', stack[i]);
        end;
    end;
  until pilihan = 4;
end;

{ ================= MENU QUEUE ================= }
procedure MenuQueue;
var
  pilihan: integer;
  item: string;
  i: integer;
begin
  repeat
    writeln;
    writeln('--- MENU QUEUE (FIFO) ---');
    writeln('1. Enqueue');   { Menambah data ke belakang }
    writeln('2. Dequeue');   { Mengambil data dari depan }
    writeln('3. Tampilkan'); { Melihat isi antrean }
    writeln('4. Kembali');
    write('Pilih: ');
    readln(pilihan);

    case pilihan of
      1: { Logika ENQUEUE }
        begin
          if rearQueue < MAX then
          begin
            write('Masukkan data: ');
            readln(item);
            inc(rearQueue); { Geser penunjuk belakang ke kanan }
            queue[rearQueue] := item; { Masukkan data }
            writeln('Data masuk ke queue.');
          end
          else writeln('Queue penuh!');
        end;

      2: { Logika DEQUEUE }
        begin
          if frontQueue <= rearQueue then
          begin
            writeln('Data keluar: ', queue[frontQueue]);
            inc(frontQueue); { Geser penunjuk depan ke kanan }
          end
          else writeln('Queue kosong!');
        end;

      3: { Logika Tampil Queue }
        begin
          writeln('Isi Queue:');
          for i := frontQueue to rearQueue do writeln(i, '. ', queue[i]);
        end;
    end;
  until pilihan = 4;
end;

{ ================= MAIN PROGRAM ================= }
var
  pilihan: integer;
begin
  { Inisialisasi awal untuk Queue }
  frontQueue := 1;
  rearQueue := 0;

  repeat
    clrscr;
    writeln('===== MENU UTAMA =====');
    writeln('1. Sorting');
    writeln('2. Stack');
    writeln('3. Queue');
    writeln('4. Keluar');
    write('Pilih menu: ');
    readln(pilihan);

    case pilihan of
      1: MenuSorting;
      2: MenuStack;
      3: MenuQueue;
    end;
  until pilihan = 4;

  writeln('Program selesai.');
end.