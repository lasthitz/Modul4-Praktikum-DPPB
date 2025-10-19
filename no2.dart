class RekeningBank {
  double _saldo = 0;

  void setor(double jumlah) {
    if (jumlah > 0) {
      _saldo += jumlah;
      print("Setoran berhasil: Rp$jumlah");
    } else {
      print("Nominal setor harus positif!");
    }
  }

  void tarik(double jumlah) {
    if (jumlah <= 0) {
      print("Jumlah penarikan harus positif!");
    } else if (_saldo >= jumlah) {
      _saldo -= jumlah;
      print("Penarikan berhasil: Rp$jumlah");
    } else {
      print("Saldo tidak cukup!");
    }
  }

  double get saldo => _saldo;
}

void main() {
  var r = RekeningBank();
  r.setor(1000);
  print("Saldo: ${r.saldo}");
  r.tarik(500);
  print("Saldo: ${r.saldo}");
  r.setor(-100);
}
