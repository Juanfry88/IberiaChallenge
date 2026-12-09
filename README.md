# IberiaChallenge
App iOS en SwiftUI para buscar canciones usando la API pública de iTunes.

## API
He usado la API [iTunes Search API](https://performance-partners.apple.com/search-api). 
No necesita clave, es estable y devuelve suficientes datos para la lista y el detalle.

Ejemplo de petición:

    https://itunes.apple.com/search?term=coldplay&media=music&entity=song&limit=50&country=ES


## Cómo ejecutarla
- Xcode 27 o superior
- iOS 18.6 como versión mínima
Abrir `IberiaChallenge.xcodeproj`, elegir un simulador y ejecutar (⌘R). Los tests se lanzan con ⌘U.
No hay dependencias externas.

## Arquitectura
La app usa **MVVM** en la capa de presentación, y el código está separado en tres capas (Data, Domain y Presentation), cada una en su carpeta:

- **Domain** (el modelo): `Track`, los errores (`SearchError`), el protocolo `SearchRepository` y el caso de uso `SearchTracksUseCase`, que limpia el texto de búsqueda y no llama al repositorio si está vacío. No depende de nada más.
- **Data**: todo lo relacionado con obtener los datos. `ItunesRepository` hace la petición, comprueba la respuesta y convierte los DTOs de la API en `Track`. Aquí también está el cache.
- **Presentation**: las vistas SwiftUI (View) y `SearchViewModel` (ViewModel).

El ViewModel recibe el caso de uso por el `init` y solo conoce su protocolo, no la implementación. Las piezas se montan en `IberiaChallengeApp`, que es el único sitio que conoce todas las capas: `ItunesRepository` → `CacheRepository` → `DefaultSearchTracksUseCase` → `SearchViewModel`.

## Cancelación
La búsqueda se lanza en una `Task` que el ViewModel guarda. Cada vez que cambia el texto:

1. Se cancela la `Task` anterior.
2. Se limpian los resultados para que no se vean los de la búsqueda anterior.
3. Se espera 300 ms (debounce) antes de llamar a la red. Si el usuario sigue escribiendo, la espera se cancela y no llega a hacerse la petición.

Cancelar una `Task` no detiene una respuesta que ya está en camino, así que después de cada `await` se comprueba `Task.isCancelled` antes de tocar el estado. Así, aunque la respuesta de una búsqueda antigua llegue tarde, se descarta.

Como el ViewModel es `@MainActor`, todo esto ocurre en el mismo hilo y no hay carreras entre la búsqueda antigua y la nueva.

El repositorio también distingue una cancelación de un error de red, para no mostrar "Sin conexión" cuando simplemente se ha cancelado una búsqueda.

## Cache
Los resultados se guardan en memoria durante 5 minutos, usando la búsqueda (en minúsculas y sin espacios) como clave.

- `SearchCache` es un `actor`, porque se puede leer y escribir desde varias búsquedas a la vez.
- `CacheRepository` envuelve a otro repositorio: primero mira en el cache y, si no hay nada válido, llama al repositorio de dentro y guarda el resultado. `ItunesRepository` no sabe nada del cache.
- Si una entrada ha caducado, se borra y se vuelve a pedir a la red.
- Los errores no se guardan.

El cache recibe la hora actual como una función (`now`) en lugar de usar `Date()` directamente. 
En la app es la hora real, en los tests permite simular que pasa el tiempo sin tener que esperar.

## Tests
Los unitarios están hechos con Swift Testing y el de UI con XCTest. Se lanzan con ⌘U.

- **Domain** (`SearchTracksUseCaseTests`): el caso de uso con un repositorio mock que guarda las búsquedas que recibe. Comprueba que devuelve las canciones del repositorio, que quita los espacios del texto, que con un texto vacío no llama al repositorio y que los errores llegan tal cual.
- **Data** (`SearchCacheTest`, `CacheRepositoryTest`): el cache con un reloj falso, para simular que pasa el tiempo sin esperar. Comprueba que una búsqueda repetida no llama a la red, que una entrada caducada se vuelve a pedir, que los errores no se guardan y que la clave no distingue mayúsculas ni espacios.
- **Presentation** (`SearchViewModelTest`): el ViewModel con un caso de uso mock y sin debounce, para no esperar. Comprueba los estados de carga, resultados y error, que un texto vacío limpia la pantalla sin buscar y que, si se escribe rápido, solo se busca el último texto, y que el resultado de una búsqueda cancelada que llega tarde no se muestra.
- **UI** (`IberiaChallengeUITests`): arranca la app y comprueba que se muestra la pantalla de búsqueda. No hace búsquedas reales para no depender de la red.

## Qué mejoraría con más tiempo
- Distinguir en la interfaz entre "todavía no has buscado" y "no hay resultados".
- Desactivar el cache HTTP de `URLSession` para que el único cache sea el propio.
- Persistir el cache en disco.
- Separar las capas en módulos de un Swift Package para que el compilador impida saltarse las dependencias.
