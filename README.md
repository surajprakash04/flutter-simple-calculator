🧮 Modern Flutter Calculator

A high-performance, dark-themed calculator application built with **Flutter 3.41.9** on **Ubuntu 24.04**. This project demonstrates **State Management**, **Native Desktop Integration**, and **Responsive UI Design**.

🌟 Key Features
*   **Reactive State Management**: Uses `setState()` to handle real-time arithmetic calculations.
*   **Native Desktop Optimization**: Leverages `desktop_window` to force a specific "mobile-style" aspect ratio on Ubuntu.
*   **Responsive Layout**: Built using `Expanded` and `Flex` widgets to ensure the UI remains proportional even if the window is resized.
*   **Modern Aesthetic**: Features a custom-styled Dark Mode with rounded containers and color-coded operation buttons.

🏗️ Technical Architecture
The app follows a standard Flutter architectural pattern:
*   **Stateless Layer**: Handles the theme and initial app configuration.
*   **Stateful Layer**: Manages the logic, including string parsing for decimal operations and operand selection.
*   **Widget Tree**: A nested structure of `Columns` and `Rows` optimized for a touch-friendly (or click-friendly) experience.

🚀 Installation & Setup (Ubuntu 24.04)
To run this project locally, ensure your Flutter environment is configured.

1.  **Clone the Repo**:
    ```bash
    git clone https://github.com/surajprakash04/flutter-simple-calculator.git
    cd flutter-simple-calculator
    ```
2.  **Install Dependencies**:
    ```bash
    flutter pub get
    ```
3.  **Run as Native Linux App**:
    ```bash
    flutter run -d linux
    ```

🛠️ Project Structure
*   `lib/main.dart`: Contains both the logic functions and the UI rendering code.
*   `pubspec.yaml`: Configured with `desktop_window` for window constraint management.
*   `.gitignore`: Set up to prevent the upload of large `build/` files to GitHub.

📝 Author
**Suraj**  
Bengaluru, India
