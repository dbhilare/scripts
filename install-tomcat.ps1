# Install Java 11
Invoke-WebRequest `
  https://aka.ms/download-jdk/microsoft-jdk-11.0.21-windows-x64.msi `
  -OutFile C:\jdk.msi

Start-Process msiexec.exe -Wait `
  -ArgumentList "/i C:\jdk.msi /quiet"

# Download Tomcat
Invoke-WebRequest `
  https://dlcdn.apache.org/tomcat/tomcat-9/v9.0.113/bin/apache-tomcat-9.0.113-windows-x64.zip `
  -OutFile C:\tomcat.zip

# Extract Tomcat
Expand-Archive C:\tomcat.zip C:\

Rename-Item `
  C:\apache-tomcat-9.0.113-windows-x64 `
  C:\apache-tomcat-9.0.113

# Optional: Open firewall locally
New-NetFirewallRule `
  -DisplayName "Tomcat 8080" `
  -Direction Inbound `
  -Protocol TCP `
  -LocalPort 8080 `
  -Action Allow
