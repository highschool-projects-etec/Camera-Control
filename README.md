# Mobile Camera Control App with Delphi

This project demonstrates the development of a simple mobile application
to control the device cameras using Delphi and the FireMonkey (FMX) framework.
The application allows the user to turn the camera on and off and switch
between the front and rear cameras of a mobile device.

The project was developed for educational purposes, focusing on camera
integration, real-time image display, and mobile UI design.

## 📌 Project Overview

The application uses the `TCameraComponent` to access and control the
available cameras on the device (smartphone or tablet). The camera preview
is displayed in real time on the screen, and the user can interact with
the camera through on-screen controls.

The project includes Android configuration files required for proper
deployment and visual customization.

## 🛠 Technologies Used

- Delphi (Multi-Device Application)
- FireMonkey (FMX)
- TCameraComponent
- Android SDK

## ⚙️ Features

- Turn the camera on and off
- Switch between front and rear cameras
- Real-time camera preview
- Simple and intuitive user interface
- Android splash screen and theme configuration

## 🧩 Components Used

### Camera Control
- `TCameraComponent` (`ccCamera`)
  - Responsible for accessing and controlling the device cameras
  - The `Kind` property defines whether the front or rear camera is used

### User Interface
- Main form (`AppCamera`)
- `TPanel` (`pnControle`) for control buttons
- `TPanel` (`pnImagem`) for camera preview
- `TImage` (`imgCamera`) to display the camera image
- Buttons:
  - `btnLigar` (Turn on camera)
  - `btnDesligar` (Turn off camera)
  - `btnFrontal` (Front camera)
  - `btnTraseira` (Rear camera)
 
  ## 🎓 Academic Context

This project was developed as an educational tutorial based on classroom
materials, demonstrating:
- Camera access in mobile applications
- FireMonkey components
- Event-driven programming
- Real-time image processing
- Android project configuration

## 🚀 Possible Improvements

- Capture photos and save to gallery
- Record video
- Add zoom and flash controls
- Improve UI/UX design
- Support additional platforms

## 📄 License

This project is intended for educational purposes only.
