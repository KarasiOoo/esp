# Wspólne komponenty ESP-IDF

Umieść tutaj reużywalne komponenty IDF (np. `my_driver/` z `CMakeLists.txt` + `idf_component_register`).

W projekcie dodaj w głównym `CMakeLists.txt`:

```cmake
set(EXTRA_COMPONENT_DIRS "${CMAKE_SOURCE_DIR}/../../common")
```

(lub wskaż konkretny komponent)
