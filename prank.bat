@echo off
powershell -NoProfile -STA -WindowStyle Hidden -Command ^
"Add-Type -AssemblyName System.Windows.Forms; ^
Add-Type -AssemblyName System.Drawing; ^
$screen = [System.Windows.Forms.Screen]::PrimaryScreen.WorkingArea; ^
1..10 | ForEach-Object { ^
    $x = Get-Random -Minimum 0 -Maximum ($screen.Width - 320); ^
    $y = Get-Random -Minimum 0 -Maximum ($screen.Height - 150); ^
    $form = New-Object System.Windows.Forms.Form; ^
    $form.Text = 'WARNING'; ^
    $form.Size = New-Object System.Drawing.Size(320,150); ^
    $form.StartPosition = 'Manual'; ^
    $form.Location = New-Object System.Drawing.Point($x,$y); ^
    $form.TopMost = $true; ^
    $label = New-Object System.Windows.Forms.Label; ^
    $label.Text = 'YOU HAVE BEEN HACKED!'; ^
    $label.AutoSize = $true; ^
    $label.Location = New-Object System.Drawing.Point(20,45); ^
    $form.Controls.Add($label); ^
    $form.Show(); ^
    [System.Media.SystemSounds]::Hand.Play(); ^
    Start-Sleep -Milliseconds 200; ^
}; ^
[System.Windows.Forms.Application]::Run()"
exit
