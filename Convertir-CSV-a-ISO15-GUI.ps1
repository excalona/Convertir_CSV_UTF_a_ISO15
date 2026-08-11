# Script: Convertir-CSV-ISO15-GUI.ps1
# Autor: IVAN ESCALONA VALLE
# Fecha: 19/01/2026
# Abre un cuadro de diálogo para seleccionar CSV y lo convierte a ISO-8859-15

Add-Type -AssemblyName System.Windows.Forms

# Crear ventana de selección de archivo
$openFileDialog = New-Object System.Windows.Forms.OpenFileDialog
$openFileDialog.Filter = "CSV Files (*.csv)|*.csv"
$openFileDialog.Title = "Selecciona el archivo CSV a convertir"

# Mostrar ventana
$result = $openFileDialog.ShowDialog()

if ($result -eq [System.Windows.Forms.DialogResult]::OK) {
    $archivoOriginal = $openFileDialog.FileName

    # Crear ruta de salida agregando "_iso15" al nombre
    $directorio = Split-Path $archivoOriginal
    $nombreArchivo = [System.IO.Path]::GetFileNameWithoutExtension($archivoOriginal)
    $extension = [System.IO.Path]::GetExtension($archivoOriginal)
    $archivoSalida = Join-Path $directorio ("${nombreArchivo}_iso15${extension}")

    # Leer contenido UTF-8
    $contenido = Get-Content -Path $archivoOriginal -Encoding UTF8

    # Definir codificación ISO-8859-15
    $encodingISO15 = [System.Text.Encoding]::GetEncoding("iso-8859-15")

    # Guardar archivo convertido
    [System.IO.File]::WriteAllLines($archivoSalida, $contenido, $encodingISO15)

    [System.Windows.Forms.MessageBox]::Show("✅ Archivo convertido correctamente:`n$archivoSalida", "Conversión completada", [System.Windows.Forms.MessageBoxButtons]::OK, [System.Windows.Forms.MessageBoxIcon]::Information)
}
else {
    [System.Windows.Forms.MessageBox]::Show("❌ No se seleccionó ningún archivo.", "Cancelado", [System.Windows.Forms.MessageBoxButtons]::OK, [System.Windows.Forms.MessageBoxIcon]::Warning)
}
