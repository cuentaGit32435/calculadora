# Calculadora en Flutter

**Programación Móvil II · Unidad 6 · Clase 3**: Scaffold, widgets estáticos y widgets dinámicos en una sola práctica.

Una calculadora simple: se escriben dos números, se pulsa una operación (+, -, ×, ÷) y el resultado aparece en un cuadro. El botón «Borrar» limpia todo.

## Pasos de la guía (un commit por paso)

| Paso | Qué se construye | Lo que se aprende |
|------|------------------|-------------------|
| 1 | La pantalla, sin funcionar | `Scaffold` y widgets estáticos (`StatelessWidget`) |
| 2 | El botón **+** funcionando | Widgets dinámicos: `StatefulWidget`, `setState` y `TextField` con `controller` |
| 3 | Las cuatro operaciones y **Borrar** | Cómo un solo estado alimenta toda la pantalla |

El código está en [`lib/main.dart`](lib/main.dart). Para ver cada paso, revisa el historial de commits.

## Cómo ejecutarla en GitHub Codespaces

1. Abre el repositorio en un Codespace (**Code → Codespaces → Create codespace on main**). Al crearse, Flutter se instala solo (`.devcontainer/devcontainer.json`).
2. En la terminal:

   ```bash
   flutter pub get
   flutter run -d web-server --web-port 8080 --web-hostname 0.0.0.0
   ```

3. Abre el puerto **8080** desde la pestaña **Puertos** (ícono del globo).
4. Después de cambiar el código, pulsa `R` en la terminal y recarga la página.

En una PC con VS Code + Flutter basta con abrir la carpeta, elegir **Chrome** como dispositivo y pulsar **F5**.

## Puntos de control (Paso 3)

Con 5 y 3: «+» da 8.0, «-» da 2.0, «×» da 15.0 y «÷» da 1.6666666666666667. «Borrar» vacía los campos y deja «Resultado: ---». Con un campo vacío aparece «Escribe dos números válidos».
