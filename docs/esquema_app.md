# Esquema de la aplicación VisualGo

## 1. Objetivo general
Aplicación móvil en Flutter para gestionar cobranza, cronograma, conversión de divisas y configuración de sincronización entre equipos.

## 2. Arquitectura propuesta
- app/
  - main.dart
  - core/
    - constants/
    - theme/
    - utils/
      - local_storage.dart
      - notifications.dart
      - api_service.dart
      - clipboard_service.dart
  - models/
    - cliente.dart
    - cronograma_item.dart
    - equipo.dart
    - configuracion.dart
  - modules/
    - onboarding/
      - equipo_selection_screen.dart
    - dashboard/
      - dashboard_screen.dart
    - cronograma/
      - cronograma_screen.dart
      - agregar_cliente_screen.dart
    - conversor/
      - conversor_screen.dart
    - ajustes/
      - ajustes_screen.dart
  - services/
    - sync_service.dart
    - notification_service.dart
    - bcv_service.dart

## 3. Módulos

### Módulo 1: Dashboard
Funciones:
1. Ver deuda en dólares y bolívares.
2. Mostrar listado de clientes con nombre, apellido y datos relevantes.
3. Ver lo recogido en la semana, excluyendo deudores.
4. Mostrar clientes que continúan el día.
5. Permitir notificaciones y vibración con datos: nombre, sección, área, hora y equipo responsable.

### Módulo 2: Cronograma
Funciones:
1. Ver por día, de lunes a sábado.
2. Mostrar clientes registrados por día con ficha completa y estado de cobranza.
3. Agregar cliente con:
   - Nombre
   - Teléfono
   - Año y sección
   - Hora de inicio
   - Día de la semana
   - Área académica
   - Equipo responsable
   - Estado de cuenta
   - Modo de cobro
   - Precio por grupo o por hora
4. Bloquear la hora del día y del equipo seleccionado para evitar conflictos.

### Módulo 3: Conversor
Funciones:
1. Mostrar tasa oficial y tasa calculada desde la API del BCV.
2. Permitir seleccionar la tasa activa.
3. Calcular monto en dólares y bolívares de forma bidireccional.
4. Copiar datos de pago en formato listo para WhatsApp o mensaje.

### Módulo 4: Ajustes
Funciones:
1. Guardar IP de la API del BCV.
2. Guardar IP del backend/VPS para sincronización entre teléfonos.
3. Resetear cronograma con PIN 2003 o 2007.
4. Configurar permisos de notificaciones y vibración.

## 4. Flujo de sincronización entre teléfonos
- Cada teléfono se registra con un equipo.
- El equipo responsable recibe la notificación del siguiente cliente.
- La información se envía a un backend o VPS.
- El backend distribuye los datos al equipo correspondiente.
- El teléfono receptor puede mostrar el aviso y sincronizar el cronograma.

## 5. Datos clave del sistema
- Equipo
- Cliente
- Registro de cobranza
- Configuración de tasas y URLs
- Horarios por día y equipo

## 6. Primeros pasos recomendados
1. Preparar el entorno de Flutter y Android Studio.
2. Instalar extensiones en VS Code.
3. Crear y probar el emulador Android.
4. Definir estructura de carpetas y modelos.
5. Implementar almacenamiento local.
6. Implementar pantalla de selección de equipo.
7. Construir Dashboard.
8. Después, integrar cronograma, conversor y ajustes.
