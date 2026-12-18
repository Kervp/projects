# dns-block-test.ps1
# Checks how many known ad and tracker domains are blocked by the firewall's DNS.
# A domain counts as blocked if it gets no answer or resolves to 0.0.0.0 or ::.
# Run in PowerShell. Flush the DNS cache first so old answers are not reused.

Clear-DnsClientCache

$d = "doubleclick.net","googleadservices.com","adservice.google.com",
     "googlesyndication.com","analytics.tiktok.com","hotjar.com",
     "scorecardresearch.com","taboola.com","outbrain.com","ads.yahoo.com"

$b = ($d | ? { (Resolve-DnsName $_ -DnsOnly -EA 0 | ? IPAddress | select -First 1).IPAddress -in @($null, "0.0.0.0", "::") }).Count

"Blocked: $b of $($d.Count) = $([math]::Round($b/$d.Count*100))%"
