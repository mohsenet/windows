# Set-ExecutionPolicy -ExecutionPolicy Bypass -Scope Process -Force
# 
# nslookup-loop.ps1
# Runs nslookup for a list of IPs and exports results to CSV in the current directory.

$ips = @(
    '172.16.4.1',
    '172.16.4.2',
    '172.16.4.3'
)

$results = foreach ($ip in $ips) {
    $name = $null
    $aliases = $null
    $errorMsg = $null

    try {
        # Run nslookup; capture output (stderr merged)
        $output = & nslookup $ip 2>&1 | Out-String

        # Check for common failure indicators
        if ($output -match 'can''t find|Non-existent domain|NXDOMAIN|timed out|Server failed') {
            $errorMsg = 'Lookup failed'
        } else {
            # nslookup output typically looks like:
            # Name:    host.example.com
            # Addresses:  172.16.4.3
            # Aliases:  alias1.example.com
            #
            # Or for reverse lookups:
            # 3.4.16.172.in-addr.arpa  name = host.example.com.

            # Try "Name:" line first
            if ($output -match '(?m)^Name:\s+(.+?)\s*$') {
                $name = $Matches[1]
            }
            # Fallback: "name = ..." pattern (PTR-style output)
            elseif ($output -match 'name\s*=\s*(.+?)\.?\s*$') {
                $name = $Matches[1].TrimEnd('.')
            }

            if ($output -match '(?m)^Aliases:\s+(.+?)\s*$') {
                $aliases = $Matches[1]
            }
        }
    }
    catch {
        $errorMsg = $_.Exception.Message
    }

    [PSCustomObject]@{
        IP      = $ip
        Name    = $name
        Aliases = $aliases
        Error   = $errorMsg
    }
}

# Write CSV to the directory where the script was invoked
$outFile = Join-Path -Path (Get-Location).Path -ChildPath 'nslookup-results.csv'
$results | Export-Csv -Path $outFile -NoTypeInformation -Encoding UTF8

Write-Host "Results written to: $outFile"


