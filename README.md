# WieMyco

WieMyco to aplikacja mobilna stworzona we Flutterze, dedykowana pasjonatom grzybobrania. Pomaga w identyfikacji grzybów, rejestrowaniu zbiorów oraz zarządzaniu własną mapą znalezisk.

## Główne Funkcje

*   **Atlas Grzybów:** Przeglądaj wbudowaną bazę grzybów ze szczegółowymi opisami i zdjęciami, co ułatwia identyfikację gatunków jadalnych i trujących.
*   **Dziennik Zbiorów:** Rejestruj swoje wyprawy na grzyby. Dodawaj nowe znaleziska wraz ze zdjęciami, datą i opisem.
*   **Mapa Znalezisk:** Automatycznie zapisuj lokalizację swoich zbiorów (GPS) i przeglądaj je na interaktywnej mapie Google. Idealne narzędzie do zapamiętywania najlepszych miejscówek.
*   **Galeria:** Wygodny podgląd wszystkich wykonanych zdjęć grzybów.
*   **Profil Użytkownika:** Personalizacja i statystyki.

## Struktura Projektu

Aplikacja składa się z kilku głównych ekranów:
*   `HomeScreen`: Główny pulpit nawigacyjny.
*   `AtlasListScreen` & `MushroomDetailScreen`: Przeglądanie atlasu.
*   `HarvestListScreen` & `HarvestDetailScreen`: Lista i szczegóły Twoich zbiorów.
*   `AddHarvestScreen`: Formularz dodawania nowego znaleziska.
*   `MapScreen`: Mapa z zaznaczonymi punktami zbiorów.

## Technologie

Projekt został zbudowany przy użyciu następujących technologii i pakietów:

*   **[Flutter](https://flutter.dev/):** SDK Google do tworzenia natywnie kompilowanych aplikacji.
*   **[google_maps_flutter](https://pub.dev/packages/google_maps_flutter):** Wyświetlanie map i obsługa znaczników.
*   **[geolocator](https://pub.dev/packages/geolocator):** Dostęp do usług lokalizacyjnych urządzenia.
*   **[sqflite](https://pub.dev/packages/sqflite):** Lokalna baza danych SQL do przechowywania danych offline.
*   **[image_picker](https://pub.dev/packages/image_picker):** Obsługa aparatu i galerii zdjęć.
*   **[google_fonts](https://pub.dev/packages/google_fonts):** Stylowa typografia (użyto czcionek Lato oraz Amatic SC).
*   **[flutter_dotenv](https://pub.dev/packages/flutter_dotenv):** Zarządzanie zmiennymi środowiskowymi (klucze API).

## Konfiguracja i Uruchomienie

Aby uruchomić projekt lokalnie, wykonaj następujące kroki:

1.  **Wymagania wstępne:** Upewnij się, że masz zainstalowane Flutter SDK.

2.  **Pobranie zależności:**
    W terminalu w katalogu projektu uruchom:
    ```bash
    flutter pub get
    ```

3.  **Konfiguracja kluczy API:**
    Projekt korzysta z Google Maps, co wymaga klucza API.
    *   Utwórz plik `.env` w głównym katalogu projektu.
    *   Dodaj do niego wpis:
        ```
        GOOGLE_MAPS_API_KEY=TWOJ_KLUCZ_API_GOOGLE_MAPS
        ```
    *   *Uwaga: Upewnij się, że Twój klucz ma włączone odpowiednie usługi (Maps SDK for Android/iOS).*

4.  **Uruchomienie aplikacji:**
    Podłącz urządzenie lub uruchom emulator, a następnie wpisz:
    ```bash
    flutter run
    ```

## Autor

Projekt stworzony w ramach nauki i rozwoju umiejętności programistycznych we Flutterze.
