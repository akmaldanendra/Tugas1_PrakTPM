class Asset {
  String name; // Public
  String type; // Public
  final int _size;   // Private

  // Constructor
  Asset(this.name, this.type, this._size);

  // Fungsi public untuk return size
  int getSize() => _size;

  // Named function handleBos
  String handleBos(String boss, bool isDefeat) {
    if (isDefeat) {
      return "$name mengalahkan $boss";
    } else {
      return "$name dikalahkan oleh $boss";
    }
  }
}