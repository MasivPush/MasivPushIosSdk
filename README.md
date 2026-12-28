# MasivPushIosSdk

[![Platform](https://img.shields.io/cocoapods/p/MasivPushIosSdk.svg?style=flat)](https://cocoapods.org/pods/MasivPushIosSdk)
[![Carthage compatible](https://img.shields.io/badge/Carthage-compatible-4BC51D.svg?style=flat)](https://github.com/Carthage/Carthage)
[![SwiftPM Compatible](https://img.shields.io/badge/SwiftPM-Compatible-brightgreen.svg)](https://goo.gl/E01ufX)
[![License](https://img.shields.io/cocoapods/l/MasivPushIosSdk.svg?style=flat)](https://cocoapods.org/pods/MasivPushIosSdk)

## Instalar la librería MasivPushIosSdk en su proyecto Xcode
### Opción 1. CocoaPods
MasivPushIosSdk está disponible a través de [CocoaPods](https://cocoapods.org). Para instalarlo solo siga los siguientes pasos:

- Abrir el archivo Podfile del proyecto del cliente.
- Agregar la dependencia dentro del **target** : `pod 'MasivPushIosSdkLibrary'` version: '2.0.2'
- Ejecutar los siguientes comandos Pods :
  ``` cmd
  pod install
  ```

  ``` cmd
  pod update
  ```
- Para asegurarse que tiene el SDK de Masiv, dentro del proyecto en la sección de **Pods/Development Pods** tiene que estar la librería **[MasivPushIosSdk](https://dev.azure.com/masivPublicSdks/MasivPushSdks/_git/MasivPushIosSdk)**.

### Opción 2. Swift Package Manager
1. Abra su proyecto en Xcode y navegue hasta la configuración del proyecto > Package Dependencies y presione el botón +.

2. Ingrese la URL del paquete: https://dev.azure.com/masivPublicSdks/MasivPushSdks/_git/MasivPushIosSdk

3. Establezca la regla de dependencia en: Exact Version 2.0.2
Haga clic en Agregar paquete.

4. En la siguiente pantalla, seleccione el paquete *MasivPushIosSdk* y agregue el paquete al Target de aplicación principal.

5. Abra el Target de la aplicación principal y, en "Frameworks, Libraries, and Embedded Content", asegúrese de que se haya agregado MasivPushIosSdk.

6. Debería ver el paquete *MasivPushIosSdk* en "Paquete MasivPushIosSdk".
Selecciónelo y presione Agregar.


### Opción 3. Carthage
También puede usar [Carthage](https://github.com/Carthage/Carthage#installing-carthage) para configurar y actualizar MasivPushIosSdk.

1. Asegúrese de que su proyecto Xcode actual esté cerrado.
2. Abra el directorio de proyectos en la terminal y ejecute el siguiente comando `echo 'git "https://masivPublicSdks@dev.azure.com/masivPublicSdks/MasivPushSdks/_git/MasivPushIosSdk" == 2.0.2' >> Cartfile`
3. Ejecute el siguiente comando para descargar y actualizar las dependencias definidas en el fichero Cartfile `carthage update --use-xcframeworks`
4. Un archivo *Cartfile.resolved* y un directorio *Carthage* aparecerán en el mismo directorio donde está su *.xcodeproj* o *.xcworkspace*
5. Arrastre los paquetes *.xcframework* construidos en el directorio *Carthage/Build* a la sección "Frameworks and Libraries" del proyecto Xcode de su aplicación.

## Author
[Masivian](https://masiv.com)

## License
MasivPushIosSdk is available under the MIT license. See the LICENSE file for more info.
"# MasivPushIosSdk" 
"# MasivPushIosSdk" 
