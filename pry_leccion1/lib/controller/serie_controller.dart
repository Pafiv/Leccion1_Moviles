import '../model/serie_model.dart';

class SerieController {
  SerieModel calcularSerie(int n) {
    int suma = 0;
    String serie = '';

    for (int i = 1; i <= n; i++) {
      int termino;

      if (i % 2 == 1) {
        termino = i;
      } else {
        termino = i + 3;
      }

      suma = suma + termino;

      if (i == 1) {
        serie = '$termino';
      } else {
        serie = '$serie, $termino';
      }
    }

    return SerieModel(
      n: n,
      suma: suma,
      serie: serie,
    );
  }
}