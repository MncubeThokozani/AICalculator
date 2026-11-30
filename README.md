

https://github.com/user-attachments/assets/9b4d19dc-90fb-4a6d-897f-8c733030b367





# Swift Calculator App

An iOS calculator built with Swift and SwiftUI that combines everyday calculations, scientific functions, and AI-generated maths explanations.

The app displays calculation results alongside friendly explanations, helping users understand the maths behind their answers.

## Features

### Basic Calculator

- Addition, subtraction, multiplication, and division.
- Percentage calculations using `(first value ÷ second value) × 100`.
- Decimal input, clear, and backspace controls.
- Expression and result display.

### Scientific Calculator

- Sine, cosine, and tangent using degrees.
- Base-10 logarithms.
- Square roots and factorials.
- π and Euler’s number.
- Navigation between basic and scientific modes.

### AI Maths Explanations

- Uses the Groq API to generate simple, conversational explanations.
- Presents explanations in a colourful panel that changes with the selected operation.
- Uses a playful maths-teacher style with emojis.

### Interface

- Native SwiftUI views.
- Confetti animations when evaluating calculations with `=`.
- Calculation results formatted to two decimal places for most operations.



<img width="838" height="1822" alt="image" src="https://github.com/user-attachments/assets/6d584988-b17d-4697-be4c-344d920a2f0a" />


<img width="512" height="512" alt="Pasted 2026-11-30 at 12 44 37 PM" src="https://github.com/user-attachments/assets/1b7614e3-4dc9-47f4-a3c5-cc82a5e082cc" />



https://github.com/user-attachments/assets/4f9b5755-81d6-436b-8f27-943926b4f7ac



## Built With

- **Swift**
- **SwiftUI**
- **Foundation and URLSession** for networking
- **Groq API** for AI explanations
- **ConfettiSwiftUI** for confetti effects
- **Swift Package Manager** for dependency management

## Requirements

- macOS with Xcode and an iOS 18.5 SDK or newer.
- An iOS simulator or device running iOS 18.5 or later.
- A Groq API key and internet connection for AI explanations.

Calculations run locally; AI explanations require the API connection.

## Getting Started

1. Clone the repository:

   ```bash
   git clone https://github.com/glucode-Thokozani/NewCalculatorApp.git
   cd NewCalculatorApp
   ```

2. Open the Xcode project:

   ```bash
   open SwiftCalculatorApp/SwiftCalculatorApp.xcodeproj
   ```

3. Allow Xcode to resolve the Swift package dependencies.

4. Select the **SwiftCalculatorApp** scheme and an iOS simulator.

5. Configure the Groq API key using the instructions below.

6. Press **⌘R** to build and run.

For a physical device, select your development team under **Signing & Capabilities**.

## AI Configuration

The app reads its API key from an environment variable named `Groq_Api_Key`.

In Xcode:

1. Open **Product → Scheme → Edit Scheme**.
2. Select **Run → Arguments**.
3. Add an enabled environment variable:

   | Name | Value |
   | --- | --- |
   | `Groq_Api_Key` | Your Groq API key |

4. Run the app from Xcode.

The API request is configured in `SwiftCalculatorApp/Network/AIApi.swift`, including the model identifier `llama3-70b-8192`. Update this identifier if your Groq account requires a different model.

Keep your API key private and avoid committing it or shared scheme settings containing it. Scheme environment variables are intended for local development; a distributed app needs a separate approach to credential management.

## Usage

- **Basic calculations:** Enter a number, select an operator, enter another number, and tap `=`.
- **Scientific functions:** Enter a number, then tap a function such as `Sin`, `log`, or `√`.
- **Constants:** Tap `π` or `e` to display the constant.
- **Switch modes:** Tap the calculator icon in the top-right corner.
- **Clear:** Tap `C` to reset the calculation.
- **Delete:** Tap `⌫` to remove the last input character.

AI explanations appear in the **Cartoon Math Explanation** panel.

## Project Structure

```text
SwiftCalculatorApp/
├── SwiftCalculatorApp/
│   ├── SwiftCalculatorAppApp.swift   # App entry and dependency containers
│   └── Assets.xcassets/              # Icons, images, and colours
├── Views/                           # Calculator and explanation interfaces
├── ViewModel/                       # Input handling and UI state
├── UseCase/                         # Calculation logic
├── Network/                         # Groq requests and explanation prompts
├── SwiftCalculatorAppTests/         # Unit test target
├── SwiftCalculatorAppUITests/       # UI test target
└── SwiftCalculatorApp.xcodeproj/
```

The project follows an MVVM-style structure, separating views, presentation state, calculation logic, and networking.

## Current Limitations

- The `xⁿ` button is displayed, but exponent input handling is not yet connected.
- Some invalid mathematical inputs return `0` instead of a descriptive error.
- Factorial input validation needs improvement, including handling `0!`.
- AI prompts currently convert basic arithmetic operands to integers, which can make explanations for decimal calculations inaccurate.
- Automated calculation tests are not yet implemented; the unit test target contains a placeholder.

## Author

Thokozani Mncube
