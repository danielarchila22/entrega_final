# Flutter Product App - Actividad Final

Proyecto de ejemplo para consumir la API ProductApi (ASP.NET Core) y cumplir con la actividad de la materia.

## Notas rápidas
- La **base URL** ya viene configurada en `lib/services/api_service.dart` como:
  `http://localhost:5271/api/products`
- Asegúrate de que tu API ProductApi esté corriendo (por ejemplo desde Visual Studio).
- Para ejecutar la app:
  ```bash
  flutter pub get
  flutter run
  ```

## Estructura principal
- lib/models: Product y RequestProduct (fromJson / toJson)
- lib/services: ApiService con métodos CRUD
- lib/screens: Splash, Home, Detail, Form