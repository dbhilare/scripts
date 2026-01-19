# =========================
# Install JDK 11
# =========================
$jdkUrl = "https://aka.ms/download-jdk/microsoft-jdk-11.0.21-windows-x64.msi"
$jdkMsi = "C:\jdk.msi"

Invoke-WebRequest $jdkUrl -OutFile $jdkMsi
Start-Process msiexec.exe -Wait -ArgumentList "/i $jdkMsi /quiet"

# =========================
# Set JAVA_HOME (Machine)
# =========================
$javaHome = "C:\Program Files\Microsoft\jdk-11.0.21.9-hotspot"

[Environment]::SetEnvironmentVariable("JAVA_HOME", $javaHome, "Machine")

$machinePath = [Environment]::GetEnvironmentVariable("Path", "Machine")
if ($machinePath -notlike "*$javaHome\\bin*") {
    [Environment]::SetEnvironmentVariable(
        "Path",
        "$machinePath;$javaHome\bin",
        "Machine"
    )
}

# =========================
# Install Tomcat
# =========================
$tomcatUrl = "https://dlcdn.apache.org/tomcat/tomcat-9/v9.0.113/bin/apache-tomcat-9.0.113-windows-x64.zip"
$tomcatZip = "C:\tomcat.zip"
$tomcatHome = "C:\apache-tomcat-9.0.113"

Invoke-WebRequest $tomcatUrl -OutFile $tomcatZip
Expand-Archive $tomcatZip C:\ -Force

# =========================
# Install Tomcat as Service
# =========================
Set-Location "$tomcatHome\bin"
cmd.exe /c "service.bat install"

# Auto-start on boot
Set-Service tomcat9 -StartupType Automatic
Start-Service tomcat9
