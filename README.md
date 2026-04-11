# MediCitas RD

Aplicacion movil de citas medicas desarrollada en Flutter, pensada para una clinica u hospital con distintos tipos de usuario dentro del mismo ecosistema.

El proyecto activo esta en `flutter_app/`.

Para una explicacion funcional mas completa, revisa `DOCUMENTACION_APP.md`.

## Que hace la app

La app simula el flujo principal de una plataforma de salud donde conviven:

- `Paciente`
- `Medico`
- `Administracion`
- `Secretaria`

Actualmente el enfoque es de producto y experiencia visual: la navegacion, pantallas, estados demo y recorridos ya estan construidos, aunque muchas acciones todavia funcionan con datos mock y sin backend real.

## Modulos actuales

### Paciente

- Inicio con busqueda, categorias y medicos disponibles
- Mis citas con detalle, reagendar y cancelar
- Resultados, documentos, pagos y mensajes
- Historial medico visual
- Perfil con preferencias, privacidad y soporte

### Medico

- Dashboard de agenda
- Flujo de cita con preconsulta y postconsulta
- Gestion de pacientes
- Timeline del paciente
- Historiales previos
- Creacion visual de receta y referencia
- Agenda visual, ingresos y panel profesional

### Administracion / Secretaria

- Dashboard administrativo
- Gestion de usuarios y cuentas
- Aprobacion de medicos
- Gestion de sedes y consultorios
- Facturacion y auditoria
- Roles y permisos
- Centro de soporte interno
- Reportes e indicadores operativos

## Flujo clinico implementado

Uno de los flujos mas importantes del proyecto es la separacion entre:

1. `Preconsulta`
2. `Consulta en curso`
3. `Historial medico post-cita`

Regla clave:

- No se puede crear historial medico antes de que la cita este `COMPLETADA`.
- La preconsulta solo recoge datos basicos.
- El historial medico es un documento separado y posterior a la atencion.

## Disenos demo agregados

Estos modulos estan pensados como prototipo visual, sin backend real:

- Panel de permisos con matriz por rol para pacientes, citas, medicos, reportes y facturacion
- Auditoria visual de accesos y cambios sensibles por usuario interno
- Facturacion simulada con facturas, metodos de pago, autorizaciones ARS, copagos y recibos
- Recetas y referimientos con preview tipo PDF, logo, firma, codigo de verificacion y acciones visuales
- Agenda con configuracion visual de horarios, duracion de consulta, buffers, cupos y dias libres
- Reserva visual para paciente desde la tarjeta del medico, mostrando fechas, horas disponibles y modalidad

## Tecnologias

- `Flutter`
- `Dart`
- `shared_preferences`
- `flutter_secure_storage`
- `google_fonts`
- `provider`
- `go_router`

## Estructura general

```text
flutter_app/
  lib/
    data/
    models/
    pages/
    routes/
    services/
    widgets/
```

## Accesos demo

Puedes entrar con estas cuentas de prueba usando la clave `password`:

- Paciente: `juan@example.com`
- Medico: `carlos@example.com`
- Administracion: `admin@example.com`
- Secretaria: `laura@example.com`

## Como ejecutar

### Analizar la app

```powershell
cd .\flutter_app
flutter analyze
```

### Correr pruebas

```powershell
cd .\flutter_app
flutter test
```

### Ejecutar en Android desde Windows

Esta carpeta tiene caracteres no ASCII en la ruta y eso puede romper `flutter run` directo con herramientas de Android en Windows.

Para levantar la app en el emulador sin mover el proyecto:

```powershell
cd .\flutter_app
powershell -NoProfile -ExecutionPolicy Bypass -File .\run_android.ps1
```

Si prefieres evitar el script, mueve el proyecto a una ruta sin acentos ni caracteres especiales.

## Estado actual

- La app compila y abre en emulador Android
- `flutter analyze` esta limpio
- La mayor parte del producto esta en modo demo/mock
- Falta integrar backend real, persistencia clinica real y logica de negocio completa

## Siguientes pasos recomendados

- Conectar autenticacion real
- Persistir citas, historiales y pagos
- Separar permisos por rol desde backend
- Integrar APIs para pacientes, medicos, secretaria y administracion
- Exportar reportes y documentos reales
