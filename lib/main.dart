
import 'package:flutter/material.dart';

void main() {
  runApp(const MiViajeApp());
}

// Configuración general de la aplicación
class MiViajeApp extends StatelessWidget {
  const MiViajeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Mi viaje ideal',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF164B45),
        ),
        useMaterial3: true,
      ),
      home: const TripBudgetScreen(),
    );
  }
}

// Pantalla principal solicitada por el profesor
class TripBudgetScreen extends StatefulWidget {
  const TripBudgetScreen({super.key});

  @override
  State<TripBudgetScreen> createState() =>
      _TripBudgetScreenState();
}

class _TripBudgetScreenState extends State<TripBudgetScreen> {
  // Colores de la interfaz
  final Color verdeOscuro = const Color(0xFF164B45);
  final Color verdeClaro = const Color(0xFF259486);

  // Controladores de texto
  final TextEditingController hospedaje =
      TextEditingController();

  final TextEditingController alimentacion =
      TextEditingController();

  // Variables de estado
  double? presupuesto;
  int diasCalculados = 0;
  String error = '';

  // Método para calcular el presupuesto
  void calcular(int dias) {
    FocusScope.of(context).unfocus();

    String entradaHospedaje = hospedaje.text.trim();
    String entradaAlimentacion = alimentacion.text.trim();

    // Validar campos vacíos
    if (entradaHospedaje.isEmpty ||
        entradaAlimentacion.isEmpty) {
      mostrarError('Debes completar los dos campos.');
      return;
    }

    // Convertir los datos de forma segura
    double? costoHospedaje = double.tryParse(
      entradaHospedaje.replaceAll(',', '.'),
    );

    double? costoAlimentacion = double.tryParse(
      entradaAlimentacion.replaceAll(',', '.'),
    );

    // Validar datos incorrectos
    if (costoHospedaje == null ||
        costoAlimentacion == null ||
        !costoHospedaje.isFinite ||
        !costoAlimentacion.isFinite) {
      mostrarError('Ingresa únicamente valores numéricos válidos.');
      return;
    }

    // Validar números negativos
    if (costoHospedaje < 0 || costoAlimentacion < 0) {
      mostrarError('No se permiten costos negativos.');
      return;
    }

    // Calcular el presupuesto
    double resultado =
        (costoHospedaje + costoAlimentacion) * dias;

    if (!resultado.isFinite) {
      mostrarError('El monto ingresado es demasiado grande.');
      return;
    }

    // Actualizar la pantalla
    setState(() {
      presupuesto = resultado;
      diasCalculados = dias;
      error = '';
    });
  }

  // Mostrar mensajes de validación
  void mostrarError(String mensaje) {
    setState(() {
      error = mensaje;
      presupuesto = null;
      diasCalculados = 0;
    });
  }

  // Restablecer los datos
  void limpiar() {
    FocusScope.of(context).unfocus();

    hospedaje.clear();
    alimentacion.clear();

    setState(() {
      presupuesto = null;
      diasCalculados = 0;
      error = '';
    });
  }

  // Liberar los controladores
  @override
  void dispose() {
    hospedaje.dispose();
    alimentacion.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE8F4F0),

      // Barra superior
      appBar: AppBar(
        backgroundColor: verdeOscuro,
        foregroundColor: Colors.white,
        centerTitle: true,
        leading: const Icon(Icons.account_balance_wallet),
        title: const Text(
          'Mi viaje ideal',
          style: TextStyle(fontSize: 20),
        ),
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),

          child: Center(
            child: Container(
              constraints: const BoxConstraints(
                maxWidth: 420,
              ),

              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment.stretch,
                children: [

                  // Título principal
                  Text(
                    'Organiza tu presupuesto',
                    style: TextStyle(
                      fontSize: 23,
                      fontWeight: FontWeight.bold,
                      color: verdeOscuro,
                    ),
                  ),

                  const SizedBox(height: 6),

                  const Text(
                    'Planifica tus gastos antes de viajar.',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.black54,
                    ),
                  ),

                  const SizedBox(height: 18),

                  // Tarjeta superior de resultados
                  Container(
                    padding: const EdgeInsets.all(22),

                    decoration: BoxDecoration(
                      color: verdeOscuro,
                      borderRadius: BorderRadius.circular(18),
                    ),

                    child: Column(
                      children: [
                        const Icon(
                          Icons.savings,
                          size: 42,
                          color: Colors.white,
                        ),

                        const SizedBox(height: 10),

                        Text(
                          diasCalculados == 0
                              ? 'Presupuesto estimado'
                              : diasCalculados == 1
                                  ? 'Presupuesto para 1 día'
                                  : 'Presupuesto para 7 días',
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            color: Colors.white70,
                            fontSize: 15,
                          ),
                        ),

                        const SizedBox(height: 8),

                        Text(
                          presupuesto == null
                              ? '—'
                              : '\$${presupuesto!.toStringAsFixed(2)}',
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 36,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 8),

                        const Text(
                          'Hospedaje y alimentación',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Colors.white70,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 18),

                  // Tarjeta para ingresar los gastos
                  Container(
                    padding: const EdgeInsets.all(16),

                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: const Color(0xFFC5DDD5),
                      ),
                      boxShadow: const [
                        BoxShadow(
                          color: Colors.black12,
                          blurRadius: 8,
                          offset: Offset(0, 3),
                        ),
                      ],
                    ),

                    child: Column(
                      crossAxisAlignment:
                          CrossAxisAlignment.stretch,
                      children: [
                        Text(
                          'Ingresa tus gastos',
                          style: TextStyle(
                            fontSize: 19,
                            fontWeight: FontWeight.bold,
                            color: verdeOscuro,
                          ),
                        ),

                        const SizedBox(height: 16),

                        // Entrada de hospedaje
                        campoCosto(
                          hospedaje,
                          'Hospedaje diario',
                          Icons.bed,
                          '30.00',
                        ),

                        const SizedBox(height: 16),

                        // Entrada de alimentación
                        campoCosto(
                          alimentacion,
                          'Alimentación diaria',
                          Icons.restaurant_menu,
                          '15.00',
                        ),

                        const SizedBox(height: 20),

                        // Botones de cálculo
                        Row(
                          children: [
                            Expanded(
                              child: botonCalculo(
                                'Calcular 1 día',
                                Icons.today,
                                verdeClaro,
                                1,
                              ),
                            ),

                            const SizedBox(width: 10),

                            Expanded(
                              child: botonCalculo(
                                'Calcular 7 días',
                                Icons.calendar_month,
                                verdeOscuro,
                                7,
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 14),

                        // Botón para limpiar
                        OutlinedButton.icon(
                          onPressed: limpiar,
                          icon: const Icon(Icons.refresh),
                          label: const Text('Limpiar datos'),

                          style: OutlinedButton.styleFrom(
                            foregroundColor: verdeOscuro,
                            padding: const EdgeInsets.all(14),
                            side: BorderSide(
                              color: verdeClaro,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius:
                                  BorderRadius.circular(10),
                            ),
                          ),
                        ),

                        // Mensajes de error
                        if (error.isNotEmpty)
                          Container(
                            margin:
                                const EdgeInsets.only(top: 14),
                            padding: const EdgeInsets.all(12),

                            decoration: BoxDecoration(
                              color: const Color(0xFFFFEEEE),
                              borderRadius:
                                  BorderRadius.circular(8),
                            ),

                            child: Row(
                              children: [
                                const Icon(
                                  Icons.warning_amber,
                                  color: Colors.red,
                                ),

                                const SizedBox(width: 8),

                                Expanded(
                                  child: Text(
                                    error,
                                    style: const TextStyle(
                                      color: Colors.red,
                                      fontSize: 13,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 18),

                  // Información académica
                  Text(
                    'Stiven Joseph Vallejo Ruales',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                      color: verdeOscuro,
                    ),
                  ),

                  const SizedBox(height: 5),

                  const Text(
                    'Desarrollo de Software | S5.01',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 11,
                      color: Colors.black54,
                    ),
                  ),

                  const SizedBox(height: 10),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  // Método reutilizable para los campos de entrada
  Widget campoCosto(
    TextEditingController controlador,
    String etiqueta,
    IconData icono,
    String ejemplo,
  ) {
    return TextField(
      controller: controlador,

      keyboardType: const TextInputType.numberWithOptions(
        decimal: true,
      ),

      decoration: InputDecoration(
        labelText: etiqueta,
        hintText: ejemplo,
        prefixText: '\$ ',
        prefixIcon: Icon(
          icono,
          color: verdeClaro,
        ),
        filled: true,
        fillColor: const Color(0xFFF1F8F5),

        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
        ),

        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(
            color: verdeClaro,
            width: 2,
          ),
        ),
      ),
    );
  }

  // Método reutilizable para los botones
  Widget botonCalculo(
    String texto,
    IconData icono,
    Color color,
    int dias,
  ) {
    return ElevatedButton(
      onPressed: () {
        calcular(dias);
      },

      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(
          vertical: 14,
          horizontal: 6,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
      ),

      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icono, size: 24),

          const SizedBox(height: 6),

          Text(
            texto,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
