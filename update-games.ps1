# Pancake Games - update-games.ps1
# Rebuilds games.js from whatever is in the Game and Icons folders.
# Double-click "Update Games.bat" after you add, rename or delete a game.

$ErrorActionPreference = 'Stop'
$root = $PSScriptRoot
if (-not $root) { $root = Split-Path -Parent $MyInvocation.MyCommand.Path }
$gameDir = Join-Path $root 'Game'
$iconDir = Join-Path $root 'Icons'
$listFile = Join-Path $root 'games.js'
$sep = [System.IO.Path]::DirectorySeparatorChar
$imageExt = @('.png', '.jpg', '.jpeg', '.webp', '.gif', '.svg', '.ico', '.avif')

$header = @'
/*
  Pancake Games list. The home page and the play page both read this file.
  "Update Games.bat" rebuilds it from the Game and Icons folders, so you do not need to edit it by hand.

  What the update keeps from this file: the ORDER of the games, and any changes you make to
  title, icon, ratio, tags, credit and iconBg. It adds new games at the end and removes games whose file is gone.

  slug     short id (g1, g2, g3 ...), the same number as the game's file. Used only inside the site.
           It never changes when you rename a game's file.
  title    the name, written as separate letters, with " " between words, for example ["S","l","o","p","e"].
           To change a name, change these letters.
  icon     picture shown on the home page (square works best). Empty = first letter of the title.
  path     the game's HTML file.
  ratio    shape of the game screen. "16 / 9" suits most games; use "4 / 3" for older ones.
  tags     optional extra words the search box will match.
  credit   optional small line under the game's name.
  iconBg   optional colour behind a see-through icon, for example "#FFFFFF" for white.
  hash     filled in by "Update Games.bat". It lets the update recognise a game after you rename its file,
           so the display name stays. Leave it alone.
*/

'@

function Norm([string]$s) { return ($s.ToLower() -replace '[^a-z0-9]', '') }

function MakeSlug([string]$s) {
  $t = ($s.ToLower() -replace '[^a-z0-9]+', '-').Trim('-')
  if (-not $t) { $t = 'game' }
  return $t
}

function MakeTitle([string]$s) {
  $t = (($s -replace '[_-]+', ' ') -replace '\s+', ' ').Trim()
  if ($t -ceq $t.ToLower()) {
    $words = $t -split ' ' | ForEach-Object { if ($_.Length -gt 0) { $_.Substring(0, 1).ToUpper() + $_.Substring(1) } else { $_ } }
    $t = $words -join ' '
  }
  return $t
}

function JsStr([string]$s) {
  $sb = New-Object System.Text.StringBuilder
  [void]$sb.Append('"')
  foreach ($c in $s.ToCharArray()) {
    $n = [int]$c
    if ($n -eq 34) { [void]$sb.Append('\"') }
    elseif ($n -eq 92) { [void]$sb.Append('\\') }
    elseif ($n -lt 32 -or $n -gt 126) { [void]$sb.Append('\u' + $n.ToString('x4')) }
    else { [void]$sb.Append($c) }
  }
  [void]$sb.Append('"')
  return $sb.ToString()
}

function FindIcon([string]$name) {
  $n = Norm $name
  if (-not $n) { return '' }
  foreach ($i in $icons) { if ((Norm $i.BaseName) -eq $n) { return 'Icons/' + $i.Name } }
  if ($n -match '^\d+$') { return '' }   # numbered games (1, 2, 3...) only ever match the icon with the same number
  $best = $null; $bestLen = 0
  foreach ($i in $icons) {
    $m = Norm $i.BaseName
    if ($m.Length -ge 3 -and $m.Length -gt $bestLen -and ($n.StartsWith($m) -or $m.StartsWith($n))) { $best = $i; $bestLen = $m.Length }
  }
  if ($best) { return 'Icons/' + $best.Name }
  return ''
}

function PathName([string]$p) {
  $parts = $p -split '/'
  if ($parts.Count -ge 3 -and $parts[$parts.Count - 1] -ieq 'index.html') { return $parts[$parts.Count - 2] }
  return [System.IO.Path]::GetFileNameWithoutExtension($p)
}

function UniqueSlug([string]$base) {
  $s = $base; $k = 2
  while ($slugs.ContainsKey($s)) { $s = $base + '-' + $k; $k++ }
  $slugs[$s] = $true
  return $s
}

function FileSha([string]$p) {
  try { return (Get-FileHash -LiteralPath $p -Algorithm SHA1).Hash } catch { return '' }
}

# names are stored in games.js as separate letters; these two convert between that and normal text
function TitleText($t) {
  if ($t -is [System.Array]) { return (($t | ForEach-Object { [string]$_ }) -join '') }
  return [string]$t
}
function TitleJs([string]$s) {
  $parts = @()
  foreach ($c in $s.ToCharArray()) { $parts += (JsStr ([string]$c)) }
  return '[' + ($parts -join ',') + ']'
}

function EntryJs($g) {
  $lines = New-Object System.Collections.ArrayList
  [void]$lines.Add('      "slug": ' + (JsStr $g.slug))
  [void]$lines.Add('      "title": ' + (TitleJs $g.title))
  [void]$lines.Add('      "icon": ' + (JsStr $g.icon))
  [void]$lines.Add('      "path": ' + (JsStr $g.path))
  [void]$lines.Add('      "ratio": ' + (JsStr $g.ratio))
  if ($g.tags.Count -gt 0) {
    $tg = $g.tags | ForEach-Object { JsStr ([string]$_) }
    [void]$lines.Add('      "tags": [' + ($tg -join ', ') + ']')
  }
  if ($g.credit) { [void]$lines.Add('      "credit": ' + (JsStr $g.credit)) }
  if ($g.iconBg) { [void]$lines.Add('      "iconBg": ' + (JsStr $g.iconBg)) }
  if ($g.hash) { [void]$lines.Add('      "hash": ' + (JsStr $g.hash)) }
  return "    {`n" + ($lines -join ",`n") + "`n    }"
}

try {
  if (-not (Test-Path -LiteralPath $gameDir)) {
    throw 'I cannot find the Game folder. Keep this file in the same folder as index.html.'
  }

  # what is on disk now
  $found = New-Object System.Collections.ArrayList
  foreach ($f in (Get-ChildItem -LiteralPath $gameDir -File)) {
    if ($f.Extension -match '^\.html?$') { [void]$found.Add(@{ name = $f.BaseName; path = 'Game/' + $f.Name; hash = (FileSha $f.FullName) }) }
  }
  foreach ($d in (Get-ChildItem -LiteralPath $gameDir -Directory)) {
    if (Test-Path -LiteralPath (Join-Path $d.FullName 'index.html')) { [void]$found.Add(@{ name = $d.Name; path = 'Game/' + $d.Name + '/index.html'; hash = (FileSha (Join-Path $d.FullName 'index.html')) }) }
  }
  $found = @($found | Sort-Object { $_.name })

  $icons = @()
  if (Test-Path -LiteralPath $iconDir) {
    $icons = @(Get-ChildItem -LiteralPath $iconDir -File | Where-Object { $imageExt -contains $_.Extension.ToLower() })
  }

  # what games.js says now
  $existing = @()
  if (Test-Path -LiteralPath $listFile) {
    try {
      $txt = [System.IO.File]::ReadAllText($listFile)
      $start = $txt.IndexOf('window.PANCAKE')
      if ($start -lt 0) { throw 'no list' }
      $a = $txt.IndexOf('[', $start)
      $b = $txt.LastIndexOf(']')
      if ($a -lt 0 -or $b -le $a) { throw 'no list' }
      # Windows PowerShell 5.1 hands back a JSON array as ONE object, which glued every game into a single entry.
      # Piping through ForEach-Object unrolls it into separate games.
      $parsed = ConvertFrom-Json $txt.Substring($a, $b - $a + 1)
      $existing = @($parsed | ForEach-Object { $_ })
    } catch {
      Copy-Item -LiteralPath $listFile -Destination (Join-Path $root 'games.backup.js') -Force
      Write-Host 'I could not read the old games.js, so I saved a copy as games.backup.js and started a new list.'
      $existing = @()
    }
  }

  $entries = New-Object System.Collections.ArrayList
  $claimed = @{}
  $slugs = @{}
  $added = @(); $removed = @(); $noIcon = @(); $paired = @(); $newOnes = @(); $renamed = @()
  $stillThere = @{}
  foreach ($e in $existing) { $stillThere[([string]$e.path).ToLower()] = $true }

  # games already in the list keep their order and their edits
  foreach ($e in $existing) {
    $ep = [string]$e.path
    $m = $null
    foreach ($f in $found) { if ($f.path -ieq $ep) { $m = $f; break } }
    $wasRenamed = $false
    if (-not $m -and $e.hash) {
      # a new file with exactly the same contents is the same game, renamed (any name you like)
      foreach ($f in $found) {
        $fp = $f.path.ToLower()
        if (-not $claimed.ContainsKey($fp) -and -not $stillThere.ContainsKey($fp) -and $f.hash -and $f.hash -eq [string]$e.hash) { $m = $f; $wasRenamed = $true; break }
      }
    }
    if (-not $m -and $e.icon) {
      # the file is gone. Look for the same game under a new name: first by its contents, then by its icon's name.
      $want = Norm ([System.IO.Path]::GetFileNameWithoutExtension([string]$e.icon))
      if ($want) {
        foreach ($f in $found) {
          $fp = $f.path.ToLower()
          if (-not $claimed.ContainsKey($fp) -and -not $stillThere.ContainsKey($fp) -and (Norm $f.name) -eq $want) { $m = $f; $wasRenamed = $true; break }
        }
      }
    }
    if (-not $m -or $claimed.ContainsKey($m.path.ToLower())) { $removed += (TitleText $e.title); continue }
    $claimed[$m.path.ToLower()] = $true
    $g = [ordered]@{}
    $slug = [string]$e.slug
    if (-not $slug) { $slug = MakeSlug $m.name }
    $g.slug = UniqueSlug $slug
    $title = TitleText $e.title
    if ($wasRenamed) {
      # the display name stays exactly as it is in games.js, whatever the file is now called
      $renamed += ($title + ' (now ' + $m.path + ')')
    }
    if (-not $title) { $title = MakeTitle $m.name }
    $g.title = $title
    $icon = [string]$e.icon
    if (-not $icon -or -not (Test-Path -LiteralPath (Join-Path $root $icon.Replace('/', $sep)))) { $icon = FindIcon $m.name }
    $g.icon = $icon
    $g.path = $m.path
    $ratio = [string]$e.ratio
    if (-not $ratio) { $ratio = '16 / 9' }
    $g.ratio = $ratio
    $g.tags = @($e.tags | Where-Object { $_ })
    $g.credit = [string]$e.credit
    $g.iconBg = [string]$e.iconBg
    $g.hash = $m.hash
    $g.pref = 0
    if ($wasRenamed) { $pn = PathName $ep; if ($pn -match '^\d+$') { $g.pref = [int]$pn } }   # a numbered file that was renamed by hand gets its old number back
    [void]$entries.Add($g)
  }

  # new games go at the end
  foreach ($f in $found) {
    if ($claimed.ContainsKey($f.path.ToLower())) { continue }
    $claimed[$f.path.ToLower()] = $true
    $g = [ordered]@{}
    $g.slug = UniqueSlug (MakeSlug $f.name)
    $g.title = MakeTitle $f.name
    $g.icon = FindIcon $f.name
    $g.path = $f.path
    $g.ratio = '16 / 9'
    $g.tags = @()
    $g.credit = ''
    $g.iconBg = ''
    $g.hash = $f.hash
    [void]$entries.Add($g)
    $added += $g.title
    $newOnes += $g
  }

  # one new game with no picture and exactly one unused picture: they are probably a pair
  $usedIcons = @{}
  foreach ($g in $entries) { if ($g.icon) { $usedIcons[$g.icon.ToLower()] = $true } }
  $spare = @($icons | Where-Object { -not $usedIcons.ContainsKey(('Icons/' + $_.Name).ToLower()) })
  $bare = @($newOnes | Where-Object { -not $_.icon })
  if ($bare.Count -eq 1 -and $spare.Count -eq 1) {
    $bare[0].icon = 'Icons/' + $spare[0].Name
    $paired += ($bare[0].title + ' with ' + $spare[0].Name)
  }

  # ---- number the files: 1.html, 2.html, 3.html ... and give each game's picture the same number ----
  # A game that already has a number is never renamed again. New games get the next free number.
  # The display name stays in games.js ("title"), so nothing the visitor sees changes.
  $usedNums = @{}
  foreach ($f in $found) { if ($f.name -match '^\d+$') { $usedNums[[int]$f.name] = $true } }
  foreach ($i in $icons) { if ($i.BaseName -match '^\d+$') { $usedNums[[int]$i.BaseName] = $true } }
  $nextNum = 1
  $numbered = @()
  foreach ($g in $entries) {
    $cur = PathName $g.path
    if ($cur -match '^\d+$') { continue }
    $num = 0
    if ([int]$g.pref -gt 0 -and -not $usedNums.ContainsKey([int]$g.pref)) { $num = [int]$g.pref }
    else { while ($usedNums.ContainsKey($nextNum)) { $nextNum++ }; $num = $nextNum }
    $oldPath = $g.path
    try {
      if ($g.path -match '^Game/[^/]+/index\.html$') {
        $oldDir = Join-Path $gameDir ($g.path.Split('/')[1])
        Rename-Item -LiteralPath $oldDir -NewName ([string]$num)
        $g.path = 'Game/' + $num + '/index.html'
      } else {
        $oldFile = Join-Path $root ($g.path.Replace('/', $sep))
        $ext = [System.IO.Path]::GetExtension($oldFile)
        Rename-Item -LiteralPath $oldFile -NewName ([string]$num + $ext)
        $g.path = 'Game/' + $num + $ext
      }
    } catch {
      Write-Host ('  ! could not rename ' + $oldPath + ' (is it open in another program?): ' + $_.Exception.Message)
      continue
    }
    $usedNums[$num] = $true
    if ($g.icon) {
      $icoFull = Join-Path $root ($g.icon.Replace('/', $sep))
      if (Test-Path -LiteralPath $icoFull) {
        $ib = [System.IO.Path]::GetFileNameWithoutExtension($icoFull)
        if ($ib -notmatch '^\d+$') {
          $iext = [System.IO.Path]::GetExtension($icoFull)
          if (-not (Test-Path -LiteralPath (Join-Path $iconDir ([string]$num + $iext)))) {
            try {
              Rename-Item -LiteralPath $icoFull -NewName ([string]$num + $iext)
              $g.icon = 'Icons/' + $num + $iext
            } catch { Write-Host ('  ! could not rename the picture ' + $g.icon + ': ' + $_.Exception.Message) }
          }
        }
      }
    }
    $numbered += ($g.title + ': ' + $oldPath + ' -> ' + $g.path)
  }

  # ids are g + the file number, so no game name appears anywhere in games.js
  foreach ($g in $entries) { $pn = PathName $g.path; if ($pn -match '^\d+$') { $g.slug = 'g' + $pn } }

  foreach ($g in $entries) { if (-not $g.icon) { $noIcon += $g.title } }

  $body = ($entries | ForEach-Object { EntryJs $_ }) -join ",`n"
  $text = $header + "window.PANCAKE = {`n  `"games`": [`n" + $body + "`n  ]`n};`n"
  [System.IO.File]::WriteAllText($listFile, $text, (New-Object System.Text.UTF8Encoding($false)))

  Write-Host ''
  Write-Host ('Pancake Games: ' + $entries.Count + ' game(s) on the home page.')
  foreach ($t in $added) { Write-Host ('  + added    ' + $t) }
  foreach ($t in $numbered) { Write-Host ('  # numbered ' + $t) }
  foreach ($t in $renamed) { Write-Host ('  > renamed  ' + $t + ' - kept its settings and its place in the order') }
  foreach ($t in $paired) { Write-Host ('  ~ paired   ' + $t + ' (the names differ, so check it looks right; you can change "icon" in games.js)') }
  foreach ($t in $removed) { Write-Host ('  - removed  ' + $t + ' (its file is gone)') }
  foreach ($t in $noIcon) { Write-Host ('  ! no icon  ' + $t + ' - put a picture with a similar name in the Icons folder, then run this again') }
  Write-Host ''
  Write-Host 'Done. Refresh the website (F5) to see the changes.'
}
catch {
  Write-Host ''
  Write-Host ('Something went wrong: ' + $_.Exception.Message)
  exit 1
}
