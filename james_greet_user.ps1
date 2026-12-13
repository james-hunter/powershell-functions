Add-Type -AssemblyName System.Windows.Forms
Add-Type -AssemblyName System.Drawing

$form = New-Object System.Windows.Forms.Form
$form.Text = 'Personal Greeting'
$form.ClientSize = New-Object System.Drawing.Size(360, 170)
$form.StartPosition = 'CenterScreen'
$form.FormBorderStyle = 'FixedDialog'
$form.MaximizeBox = $false

$nameLabel = New-Object System.Windows.Forms.Label
$nameLabel.Text = 'What is your name?'
$nameLabel.Location = New-Object System.Drawing.Point(20, 20)
$nameLabel.AutoSize = $true
$form.Controls.Add($nameLabel)

$nameTextBox = New-Object System.Windows.Forms.TextBox
$nameTextBox.Location = New-Object System.Drawing.Point(20, 45)
$nameTextBox.Size = New-Object System.Drawing.Size(310, 25)
$form.Controls.Add($nameTextBox)

$greetingLabel = New-Object System.Windows.Forms.Label
$greetingLabel.Location = New-Object System.Drawing.Point(20, 115)
$greetingLabel.Size = New-Object System.Drawing.Size(310, 25)
$greetingLabel.TextAlign = [System.Drawing.ContentAlignment]::MiddleCenter
$greetingLabel.Font = New-Object System.Drawing.Font('Segoe UI', 10)
$form.Controls.Add($greetingLabel)

$greetButton = New-Object System.Windows.Forms.Button
$greetButton.Text = 'Greet me'
$greetButton.Location = New-Object System.Drawing.Point(125, 80)
$greetButton.Size = New-Object System.Drawing.Size(100, 28)
$greetButton.Add_Click({
    $name = $nameTextBox.Text.Trim()
    if ([string]::IsNullOrWhiteSpace($name)) {
        [System.Windows.Forms.MessageBox]::Show(
            'Please enter your name.',
            'Name required',
            [System.Windows.Forms.MessageBoxButtons]::OK,
            [System.Windows.Forms.MessageBoxIcon]::Information
        ) | Out-Null
        $nameTextBox.Focus()
        return
    }

    $hour = (Get-Date).Hour
    if ($hour -ge 5 -and $hour -lt 12) {
        $timeOfDay = 'morning'
    }
    elseif ($hour -ge 12 -and $hour -lt 18) {
        $timeOfDay = 'afternoon'
    }
    else {
        $timeOfDay = 'evening'
    }

    $greetingLabel.Text = "Good $timeOfDay, $name!"
})
$form.Controls.Add($greetButton)
$form.AcceptButton = $greetButton

[void]$form.ShowDialog()
