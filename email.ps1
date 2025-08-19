# Set your SendGrid API Key
$SendGridApiKey = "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"

# Define email parameters
$from = "clientservices@ecapital.com"
$to = "to@example.com"
$subject = "Test email"
$content = "This is a test email."

$body = @{
    personalizations = @(@{ to = @(@{ email = $to }) })
    from = @{ email = $from }
    subject = $subject
    content = @(@{ type = "text/plain"; value = $content })
} | ConvertTo-Json -Depth 4

$response = Invoke-RestMethod `
    -Uri "https://api.sendgrid.com/v3/mail/send" `
    -Method Post `
    -Headers @{ "Authorization" = "Bearer $SendGridApiKey"; "Content-Type" = "application/json" } `
    -Body $body

Write-Output "Email sent! Response: $response"
