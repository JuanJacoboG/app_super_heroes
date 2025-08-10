import 'package:flutter/material.dart';
import 'package:trabajo3/opciones.dart';

class HomePage extends StatefulWidget {
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late final Opciones opc; // ← miembro de estado, no dentro de build
  List<Widget> score = [];

  @override
  void initState() {
    super.initState();
    opc = Opciones(); // ← se instancia solo una vez
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    Widget itemScore(String numerQuestion, bool isCorrect) {
      return Row(
        children: [
          Text("$numerQuestion:", style: TextStyle(color: Colors.black)),
          Icon(
            isCorrect ? Icons.check : Icons.close,
            color: isCorrect ? Colors.greenAccent : Colors.redAccent,
          ),
        ],
      );
    }

    Widget buildBotonRespuesta(
      Color colorboton,
      String opcion,
      VoidCallback funcionRespuesta,
    ) {
      return SizedBox(
        height: 30.0,
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: colorboton,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          onPressed: funcionRespuesta,
          child: Text(
            opcion,
            style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black),
          ),
        ),
      );
    }

    void optionClick(String opcionSeleccionada, String respuestaValida) {
      // CUANDO LA RESPUESTA ES CORRECTA
      if (opcionSeleccionada == respuestaValida) {
        score.add(itemScore((opc.registerIndex + 1).toString(), true));
      } else {
        // CUANDO LA RESPUES ES INCORRECTA
        score.add(itemScore((opc.registerIndex + 1).toString(), false));
      }

      if (opc.isFinishedFunc()) {
        showDialog(
          context: context,
          builder: (BuildContext context) {
            return AlertDialog(
              title: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.warning, color: Colors.orange),
                  Text("Alerta"),
                ],
              ),
              content: Text("Has llegado al final del Cuestionario"),
              actions: [
                TextButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: Text("Cancelar"),
                ),
                ElevatedButton(
                  onPressed: () {
                    opc.restarQuizz();
                    Navigator.pop(context);
                    score.clear();
                    setState(() {});
                  },
                  child: Text("OK"),
                ),
              ],
            );
          },
        );
        return;
      }

      opc.nextQuestion();
      setState(() {}); // forza el re-render usando la MISMA instancia
    }

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.cyan[50],
        title: Text(
          "Super Heroes",
          style: TextStyle(fontSize: 18.0, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        elevation: 15.0,
      ),
      body: Column(
        children: [
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(15.0),
              child: Container(
                width: screenWidth,
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(5.0),
                      child: Text(
                        "¿Cómo se llama el super heroe?",
                        style: TextStyle(
                          fontSize: 20.0,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    Expanded(
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: Image.asset(
                          "assets/images/${opc.getImagen()}",
                          fit: BoxFit.fitWidth,
                          width: double.infinity,
                          alignment: Alignment.topCenter,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          Expanded(
            child: GridView(
              padding: const EdgeInsets.all(15),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
                mainAxisExtent:
                    150, // <- altura fija de cada botón (recomendado >= 48)
              ),
              children: [
                buildBotonRespuesta(
                  Color(0xFF4A868C),
                  opc.getOpcion1(),
                  () => optionClick(opc.getOpcion1(), opc.getRespuesta()),
                ),
                buildBotonRespuesta(
                  Color(0xFFBF925A),
                  opc.getOpcion2(),
                  () => optionClick(opc.getOpcion2(), opc.getRespuesta()),
                ),
                buildBotonRespuesta(
                  Color(0xFFD9BFA0),
                  opc.getOpcion3(),
                  () => optionClick(opc.getOpcion3(), opc.getRespuesta()),
                ),
                buildBotonRespuesta(
                  Color(0xFFBF533B),
                  opc.getOpcion4(),
                  () => optionClick(opc.getOpcion4(), opc.getRespuesta()),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(20.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: score,
            ),
          ),
        ],
      ),
    );
  }
}
