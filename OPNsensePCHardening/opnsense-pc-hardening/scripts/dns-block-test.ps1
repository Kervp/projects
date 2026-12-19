# dns-block-test.ps1
# Checks how many known ad and tracker domains are blocked by the firewall's DNS.
# A domain counts as blocked if it resolves to 0.0.0.0 or ::.
# Run "ipconfig /flushdns" first so old cached answers are not reused.

$d = "doubleclick.net","googleadservices.com","adservice.google.com","ads.yahoo.com","pagead2.googlesyndication.com","analytics.tiktok.com","hotjar.com","scorecardresearch.com","taboola.com","outbrain.com"
$b = ($d | ? { (Resolve-DnsName $_ -DnsOnly -EA 0 | ? IPAddress | select -First 1).IPAddress -in "0.0.0.0","::" }).Count
"Blocked: $b of $($d.Count) = $([math]::Round($b/$d.Count*100))%"
