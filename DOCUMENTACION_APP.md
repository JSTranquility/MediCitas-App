# Documentacion funcional de MediCitas RD

## Que es MediCitas RD

MediCitas RD es una aplicacion movil desarrollada en Flutter para simular el funcionamiento de una plataforma de citas medicas. La app esta pensada para una clinica, centro medico u hospital donde distintos tipos de usuarios trabajan dentro del mismo sistema.

El objetivo principal es mostrar una experiencia visual completa: busqueda de medicos, agenda de citas, seguimiento clinico, pagos, documentos, permisos administrativos y gestion operativa.

Actualmente la app funciona como prototipo/demo. Muchas pantallas ya estan disenadas y conectadas visualmente, pero la mayoria de datos vienen de listas mock dentro del proyecto y no de un backend real.

## Roles de usuario

La app maneja cuatro perfiles principales:

- Paciente
- Medico
- Administracion
- Secretaria

Cada rol ve una experiencia distinta despues de iniciar sesion.

## Paciente

El paciente puede usar la app para buscar atencion medica, revisar sus citas y consultar documentos relacionados con su salud.

Funciones principales:

- Ver pantalla de inicio con buscador de medicos.
- Filtrar por especialidad, ubicacion y seguro.
- Ver tarjetas de medicos disponibles.
- Reservar una cita desde el perfil/tarjeta del medico.
- Ver disponibilidad visual por fecha, hora, modalidad y cupos.
- Consultar sus citas activas, pendientes y completadas.
- Reagendar o cancelar citas desde el detalle.
- Abrir resultados de laboratorio.
- Ver documentos medicos y administrativos.
- Revisar pagos, copagos, facturas y recibos simulados.
- Acceder a recetas y referimientos.
- Enviar mensajes dentro de la bandeja demo.
- Completar informacion de perfil y preferencias.

El paciente es el unico rol que ve el onboarding de bienvenida, donde se explican pasos como encontrar medico, reservar cita y recibir recordatorios.

## Medico

El medico tiene un panel enfocado en su agenda diaria, pacientes y flujo clinico.

Funciones principales:

- Ver dashboard con citas del dia.
- Abrir el flujo de una cita.
- Registrar preconsulta con datos basicos.
- Pasar la cita a consulta en curso.
- Finalizar consulta.
- Crear historial medico solo despues de completar la cita.
- Ver pacientes asignados.
- Consultar timeline clinico del paciente.
- Revisar historiales previos.
- Crear recetas demo.
- Crear referimientos demo.
- Ver ingresos y cobros.
- Revisar pagos de pacientes relacionados.
- Configurar visualmente agenda, cupos, horarios, buffers y dias libres.

Regla clinica importante:

El historial medico no se puede crear antes de que la cita este completada. Primero se registra la preconsulta, luego la consulta en curso y finalmente el historial post-cita.

## Administracion

Administracion tiene una vista de supervision del centro medico.

Funciones principales:

- Ver dashboard administrativo.
- Supervisar sedes, usuarios, aprobaciones y alertas operativas.
- Gestionar usuarios y cuentas.
- Revisar aprobacion de medicos.
- Visualizar sedes y consultorios.
- Revisar reportes e indicadores.
- Auditar pagos, facturas, copagos y autorizaciones ARS.
- Ver recibos y comprobantes simulados.
- Revisar matriz de roles y permisos.
- Controlar que puede hacer cada rol.
- Ver auditoria visual de accesos y cambios sensibles.
- Entrar al centro de soporte interno.

El panel de permisos permite visualizar capacidades como:

- Ver pacientes.
- Editar citas.
- Aprobar medicos.
- Exportar reportes.
- Acceder a facturacion.

## Secretaria

La secretaria tiene un panel propio, separado del administrador. Entra con la cuenta demo `laura@example.com` y la clave `password`.

En los datos demo, Laura esta asignada al Dr. Carlos Rodriguez mediante el campo `assignedDoctorId`. Esto permite que la app muestre que secretaria trabaja con que medico.

Funciones principales:

- Ver panel de recepcion y check-in del medico asignado.
- Confirmar llegadas de pacientes.
- Revisar pagos por validar.
- Apoyar la gestion de agenda del medico.
- Consultar fila actual de pacientes.
- Dar soporte operativo.
- Ver que medico tiene asignado.
- Acceder al perfil operativo del medico asignado.
- Contactar al medico por chat interno.
- Enviar avisos urgentes al medico.
- Solicitar cambios de agenda al medico.
- Ver cobros del consultorio.
- Revisar que parte del cobro queda asociada al ingreso del medico.
- Contactar pacientes desde chats del consultorio.

La navegacion de secretaria incluye:

- Recepcion
- Medico
- Cobros
- Chats
- Perfil

### Relacion secretaria-medico

La app usa una relacion visual entre secretaria y medico asignado. En el demo:

- Secretaria: Laura Gonzalez
- Medico asignado: Dr. Carlos Rodriguez
- Permisos: agenda, check-in, mensajes y cobros

Esto todavia no se administra desde backend. Es una maqueta visual basada en los datos mock.

### Perfil operativo del medico

La secretaria si debe poder acceder al perfil del medico, pero no al perfil completo con informacion clinica privada. Por eso la app maneja un perfil operativo del medico asignado.

Desde ese perfil la secretaria puede ver:

- Datos profesionales del medico.
- Especialidad.
- Centro medico.
- Ubicacion.
- Seguros aceptados.
- Horarios visibles.
- Relacion secretaria-medico.
- Acciones permitidas para agenda, chats y cobros.

La secretaria no puede:

- Editar historiales medicos.
- Crear documentos clinicos finales.
- Aprobar medicos.
- Ver reportes globales de administracion.
- Acceder a pacientes que no pertenezcan al consultorio asignado.

Esta separacion permite que la secretaria opere el consultorio sin invadir funciones propias del medico o de administracion.

### Chats de secretaria

La secretaria puede abrir una bandeja de chats del consultorio. Incluye:

- Chat directo con el medico asignado.
- Chat con pacientes.
- Chat interno con caja/facturacion.

Estos chats son demo. Los mensajes se muestran en pantalla, pero no se sincronizan con un servidor real.

### Cobros de secretaria

La secretaria tiene una pantalla de cobros del consultorio.

Permite visualizar:

- Paciente.
- Concepto cobrado.
- Metodo de pago.
- Estado del cobro.
- Copago o pago pendiente.
- Monto asociado al medico.
- Validacion de recepcion.

Esta pantalla ayuda a mostrar el flujo donde la secretaria cobra al paciente y el medico luego ve ese ingreso en su modulo de ingresos.

### Gestion de cita por secretaria

Desde la fila actual o desde la agenda del consultorio, la secretaria puede tocar una cita y abrir la pantalla de gestion de cita.

En esa pantalla puede editar visualmente:

- Fecha de la cita.
- Hora de la cita.
- Estado de la cita: pendiente, confirmada, llegada, en curso, reagendada o cancelada.
- Telefono/contacto del paciente.
- Cedula o documento.
- Seguro/ARS.
- Metodo de pago.
- Copago.
- Motivo basico de consulta.
- Notas de recepcion.
- Check-in del paciente.
- Notas de preconsulta basica.

La pantalla tiene un boton de guardar cambios demo. Por ahora esos cambios se mantienen solo dentro de la pantalla y no se sincronizan con backend ni con otras vistas.

## Agenda y disponibilidad

La app incluye una agenda visual para simular disponibilidad real.

Para pacientes:

- El boton "Reservar" abre una pantalla de reserva.
- Se muestran fechas disponibles.
- Se muestran horarios libres, ocupados o bloqueados.
- Se puede elegir modalidad presencial o virtual.
- Se muestra un resumen de la reserva demo.

Para medicos:

- Se visualizan horarios configurados.
- Se muestran reglas por dia.
- Se ven cupos activos.
- Se muestra duracion por consulta.
- Se muestran buffers entre citas.
- Se muestran dias libres y excepciones.

Esta parte es visual. No guarda cambios reales en una base de datos.

## Pagos y facturacion

La app tiene un centro de pagos y una vista administrativa de facturacion.

Elementos visuales incluidos:

- Facturas demo.
- Metodo de pago.
- Estado de pago.
- Copago.
- Cobertura ARS.
- Autorizacion del seguro.
- Recibo simulado.
- Codigo de verificacion.
- Conciliacion administrativa.
- Alertas de auditoria.

Los pagos no se procesan de verdad. Son datos demo para mostrar como se veria el flujo financiero dentro de la app.

## Recetas y referimientos exportables

Las recetas y referimientos tienen una vista tipo documento exportable.

Incluyen:

- Logo de la clinica.
- Nombre del medico.
- Nombre del paciente.
- Fecha.
- Codigo del documento.
- Codigo de verificacion.
- Firma visual.
- QR visual de ejemplo.
- Acciones visuales para generar PDF, enviar o imprimir.

No se genera un PDF real todavia. La pantalla esta disenada para mostrar como funcionaria esa caracteristica cuando se conecte una libreria de exportacion.

## Documentos, resultados y mensajes

La app tambien simula modulos complementarios:

- Centro documental.
- Resultados de laboratorio.
- Historial medico.
- Recetas.
- Referimientos.
- Pagos.
- Mensajeria interna.
- Soporte administrativo.

Estos modulos ayudan a que la app parezca un ecosistema medico completo.

## Datos demo

La app usa datos de prueba para mostrar el flujo.

Cuentas demo:

- Paciente: `juan@example.com`
- Medico: `carlos@example.com`
- Administracion: `admin@example.com`
- Secretaria: `laura@example.com`

La clave para todas es:

```text
password
```

## Estado actual del proyecto

La app ya tiene:

- Navegacion visual por rol.
- Pantallas principales del paciente.
- Pantallas principales del medico.
- Panel administrativo.
- Panel de secretaria.
- Flujo clinico preconsulta/consulta/historial.
- Pagos y facturacion visual.
- Permisos visuales por rol.
- Agenda visual con disponibilidad.
- Recetas y referimientos con preview exportable.

Pendiente para convertirla en producto real:

- Backend real.
- Base de datos.
- Autenticacion real.
- Persistencia de citas.
- Persistencia de historiales.
- Generacion real de PDF.
- Pasarela de pagos.
- Integracion con ARS.
- Notificaciones reales.
- Permisos aplicados desde servidor.

## Tecnologias usadas

- Flutter
- Dart
- Provider
- shared_preferences
- flutter_secure_storage
- google_fonts
- cached_network_image
- go_router

## Resumen corto

MediCitas RD es una app demo de citas medicas que muestra como un paciente puede buscar medicos, reservar citas, consultar documentos y pagar servicios, mientras medicos, secretarias y administracion gestionan agenda, historiales, facturacion, permisos y operacion clinica desde sus propios paneles.
