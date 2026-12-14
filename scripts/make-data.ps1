# Builds the sample data in ../data. Seeded, so every run gives the same files.
$out = Join-Path $PSScriptRoot '..\data'
$rand = New-Object System.Random 886

$seats = foreach ($i in 1..60) {
    $floor = [math]::Ceiling($i / 20)
    [pscustomobject]@{
        seat_id   = 'S{0:D3}' -f $i
        floor     = $floor
        zone      = @('Silent', 'Group', 'Computer')[$floor - 1]
        has_power = if ($rand.Next(100) -lt 60) { 'yes' } else { 'no' }
    }
}

$titles = @(
    'Software Engineering|Sommerville', 'Software Engineering: A Practitioner''s Approach|Pressman',
    'Operating System Concepts|Silberschatz', 'Database System Concepts|Korth',
    'Computer Networks|Tanenbaum', 'Introduction to Algorithms|Cormen',
    'Artificial Intelligence: A Modern Approach|Russell', 'Compilers|Aho',
    'Computer Organization and Design|Patterson', 'Design Patterns|Gamma',
    'Clean Code|Martin', 'The Mythical Man-Month|Brooks',
    'Discrete Mathematics and Its Applications|Rosen', 'Data Mining Concepts and Techniques|Han',
    'Cryptography and Network Security|Stallings'
)
$n = 0
$books = foreach ($t in $titles) {
    $n++
    $title, $author = $t.Split('|')
    $copies = $rand.Next(2, 9)
    [pscustomobject]@{
        book_id = 'B{0:D3}' -f $n; title = $title; author = $author
        copies_total = $copies; copies_available = $rand.Next(0, $copies + 1)
    }
}

$members = foreach ($i in 1..40) {
    [pscustomobject]@{
        member_id = 'M{0:D3}' -f $i
        role      = 'student'
        branch    = @('CSE', 'IT', 'ECE', 'EEE', 'MECH')[$rand.Next(5)]
        year      = $rand.Next(1, 5)
    }
}

$start = Get-Date -Date '2026-11-02 08:00'
$reservations = foreach ($i in 1..200) {
    $slot = $start.AddDays($rand.Next(0, 28)).AddHours($rand.Next(0, 12))
    $roll = $rand.Next(100)
    $status = if ($roll -lt 72) { 'checked_in' } elseif ($roll -lt 87) { 'expired' } else { 'cancelled' }
    [pscustomobject]@{
        reservation_id = 'R{0:D4}' -f $i
        member_id      = 'M{0:D3}' -f $rand.Next(1, 41)
        seat_id        = 'S{0:D3}' -f $rand.Next(1, 61)
        slot_start     = $slot.ToString('yyyy-MM-dd HH:mm')
        hold_expires   = $slot.AddMinutes(15).ToString('yyyy-MM-dd HH:mm')
        status         = $status
    }
}

$seats        | Export-Csv "$out\seats.csv" -NoTypeInformation -Encoding UTF8
$books        | Export-Csv "$out\books.csv" -NoTypeInformation -Encoding UTF8
$members      | Export-Csv "$out\members.csv" -NoTypeInformation -Encoding UTF8
$reservations | Export-Csv "$out\reservations.csv" -NoTypeInformation -Encoding UTF8
Write-Host "Written: $($seats.Count) seats, $($books.Count) books, $($members.Count) members, $($reservations.Count) reservations"
