import 'package:flutter/material.dart';

void main() {
  runApp(const MaterialApp(
    home: MenuLaboratorio(),
    debugShowCheckedModeBanner: false,
  ));
}

// ====================================================================
// MENÚ PRINCIPAL PARA CONTROLAR LOS EJERCICIOS POR SEPARADO
// ====================================================================
class MenuLaboratorio extends StatelessWidget {
  const MenuLaboratorio({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Laboratorio de Imágenes'),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.teal, 
                foregroundColor: Colors.white, 
                padding: const EdgeInsets.symmetric(vertical: 15)
              ),
              onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const DesafioUno())),
              child: const Text('Desafío 1: Ajuste Visual (BoxFit)'),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.teal, 
                foregroundColor: Colors.white, 
                padding: const EdgeInsets.symmetric(vertical: 15)
              ),
              onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const DesafioDos())),
              child: const Text('Desafío 2: Botón de Intercambio (Toggle)'),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.teal, 
                foregroundColor: Colors.white, 
                padding: const EdgeInsets.symmetric(vertical: 15)
              ),
              onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const DesafioTres())),
              child: const Text('Desafío 3: Feedback de Usuario (Loading)'),
            ),
          ],
        ),
      ),
    );
  }
}

// ====================================================================
// DESAFÍO 1: AJUSTE VISUAL (BOXFIT - LOS 3 MOSTRADOS EN PANTALLA)
// ====================================================================
class DesafioUno extends StatelessWidget {
  const DesafioUno({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Desafío 1: BoxFit (Análisis)'), 
        backgroundColor: Colors.teal, 
        foregroundColor: Colors.white
      ),
      body: SingleChildScrollView(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const SizedBox(height: 15),
              
              // 1. COMPORTAMIENTO COVER
              const Text("1. BoxFit.cover (Llena el espacio cortando bordes)", style: TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              Container(
                width: 200,
                height: 200,
                color: Colors.grey[300],
                child: Image.asset(
                  'assets/foto.png',
                  fit: BoxFit.cover, 
                  errorBuilder: (context, error, stackTrace) => const Icon(Icons.broken_image, size: 50),
                ),
              ),
              
              const SizedBox(height: 25),

              // 2. COMPORTAMIENTO CONTAIN
              const Text("2. BoxFit.contain (Muestra toda la foto sin deformar)", style: TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              Container(
                width: 200,
                height: 200,
                color: Colors.grey[300],
                child: Image.asset(
                  'assets/foto.png',
                  fit: BoxFit.contain, 
                  errorBuilder: (context, error, stackTrace) => const Icon(Icons.broken_image, size: 50),
                ),
              ),

              const SizedBox(height: 25),

              // 3. COMPORTAMIENTO FILL
              const Text("3. BoxFit.fill (Estira/Deforma para llenar el 200x200)", style: TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              Container(
                width: 200,
                height: 200,
                color: Colors.grey[300],
                child: Image.asset(
                  'assets/foto.png',
                  fit: BoxFit.fill, 
                  errorBuilder: (context, error, stackTrace) => const Icon(Icons.broken_image, size: 50),
                ),
              ),
              const SizedBox(height: 25),
              
            ],
          ),
        ),
      ),
    );
  }
}

// ====================================================================
// DESAFÍO 2: EL BOTÓN DE INTERCAMBIO (TOGGLE)
// ====================================================================
class DesafioDos extends StatefulWidget {
  const DesafioDos({super.key});

  @override
  State<DesafioDos> createState() => _DesafioDosState();
}

class _DesafioDosState extends State<DesafioDos> {
  bool mostrarLocal = true;

  @override
  Widget build(BuildContext context) {
    // PISTA DEL DOCENTE: Lógica del if-else declarada estrictamente dentro del método build
    Widget widgetImagen;

    if (mostrarLocal) {
      widgetImagen = Image.asset(
        'assets/foto.png',
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) => const Icon(Icons.broken_image, size: 50),
      );
    } else {
      widgetImagen = Image.network(
        'https://picsum.photos/600/400',
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) => const Icon(Icons.cloud_off, size: 50, color: Colors.red),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Desafío 2: Toggle'), 
        backgroundColor: Colors.teal, 
        foregroundColor: Colors.white
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              mostrarLocal ? "Imagen Actual: Local (Asset)" : "Imagen Actual: Internet (Network)",
              style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
            ),
            const SizedBox(height: 20),
            Container(
              width: 300,
              height: 200,
              decoration: BoxDecoration(border: Border.all(color: Colors.teal, width: 2)),
              child: widgetImagen,
            ),
            const SizedBox(height: 30),
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.teal, foregroundColor: Colors.white),
              icon: const Icon(Icons.swap_horiz),
              label: const Text('Intercambiar Imagen'),
              onPressed: () {
                setState(() {
                  mostrarLocal = !mostrarLocal;
                });
              },
            ),
          ],
        ),
      ),
    );
  }
}

// ====================================================================
// DESAFÍO 3: FEEDBACK DE USUARIO (CIRCULAR PROGRESS INDICATOR FORZADO)
// ====================================================================
class DesafioTres extends StatefulWidget {
  const DesafioTres({super.key});

  @override
  State<DesafioTres> createState() => _DesafioTresState();
}

class _DesafioTresState extends State<DesafioTres> {
  Key llaveDeCarga = UniqueKey();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Desafío 3: Loading'), 
        backgroundColor: Colors.teal, 
        foregroundColor: Colors.white
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              "Prueba de Fuego: Carga Progresiva",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            Container(
              width: 300,
              height: 250,
              decoration: BoxDecoration(border: Border.all(color: Colors.grey)),
              // SOLUCIÓN TÉCNICA: Unificamos loadingBuilder y errorBuilder para renderizar siempre el indicador
              child: Image.network(
                'https://images.unsplash.com/photo-1541963463532-d68292c34b19?v=${DateTime.now().millisecondsSinceEpoch}',
                key: llaveDeCarga,
                fit: BoxFit.cover,
                loadingBuilder: (BuildContext context, Widget child, ImageChunkEvent? loadingProgress) {
                  if (loadingProgress == null) {
                    return child; // Muestra la imagen si descargó con éxito
                  }
                  // Mientras descarga de internet normal
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        CircularProgressIndicator(
                          value: loadingProgress.expectedTotalBytes != null
                              ? loadingProgress.cumulativeBytesLoaded / loadingProgress.expectedTotalBytes!
                              : null, 
                        ),
                        const SizedBox(height: 15),
                        const Text(
                          "Descargando de la red...",
                          style: TextStyle(fontSize: 12, color: Colors.blueGrey, fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                  );
                },
                errorBuilder: (BuildContext context, Object error, StackTrace? stackTrace) {
                  // EXIGENCIA DOCENTE: Si se corta el internet, interceptamos la "X" roja y pintamos el círculo de carga permanente
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const CircularProgressIndicator(), // Círculo indeterminado permanente
                        const SizedBox(height: 15),
                        const Text(
                          "Sin internet. Esperando conexión...",
                          style: TextStyle(fontSize: 12, color: Colors.red, fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 25),
            ElevatedButton.icon(
              icon: const Icon(Icons.refresh),
              label: const Text('Forzar Re-descarga (Prueba de Fuego)'),
              style: ElevatedButton.styleFrom(backgroundColor: Colors.teal, foregroundColor: Colors.white),
              onPressed: () {
                setState(() {
                  llaveDeCarga = UniqueKey(); // Lanza una petición limpia para validar con o sin red
                });
              },
            ),
          ],
        ),
      ),
    );
  }
}