import 'package:trabajo3/models/options_model.dart';

class Opciones {
  int registerIndex = 0;
  bool isFinished = false;

  List<OptionModel> optionList = [
    OptionModel(
      imagen: "Heroe1.jpg",
      opcion1: "Iron Man",
      opcion2: "Aquaman",
      opcion3: "Batman",
      opcion4: "Flash Gordon",
      respuesta: "Batman",
    ),
    OptionModel(
      imagen: "Heroe2.jpg",
      opcion1: "Thor",
      opcion2: "Superman",
      opcion3: "Spider-Man",
      opcion4: "Linterna Verde",
      respuesta: "Superman",
    ),
    OptionModel(
      imagen: "Heroe3.jpg",
      opcion1: "Spider-Man",
      opcion2: "Batman",
      opcion3: "Iron Man",
      opcion4: "Hulk",
      respuesta: "Spider-Man",
    ),
    OptionModel(
      imagen: "Heroe4.jpg",
      opcion1: "Batman",
      opcion2: "Flash Gordon",
      opcion3: "Spider-Man",
      opcion4: "Thor",
      respuesta: "Thor",
    ),
    OptionModel(
      imagen: "Heroe5.jpg",
      opcion1: "Hulk",
      opcion2: "Linterna Verde",
      opcion3: "Iron Man",
      opcion4: "Superman",
      respuesta: "Linterna Verde",
    ),
  ];

  String getImagen() {
    return optionList[registerIndex].imagen;
  }

  String getOpcion1() {
    return optionList[registerIndex].opcion1;
  }

  String getOpcion2() {
    return optionList[registerIndex].opcion2;
  }

  String getOpcion3() {
    return optionList[registerIndex].opcion3;
  }

  String getOpcion4() {
    return optionList[registerIndex].opcion4;
  }

  String getRespuesta() {
    return optionList[registerIndex].respuesta;
  }

  void nextQuestion() {
    if (registerIndex < optionList.length - 1) {
      registerIndex++;
    } else {
      isFinished = true;
    }
  }

  bool isFinishedFunc() {
    return isFinished;
  }

  void restarQuizz() {
    registerIndex = 0;
    isFinished = false;
  }
}
