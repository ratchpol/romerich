$enc=[System.Text.UTF8Encoding]::new($false)
$t=[System.IO.File]::ReadAllText('c:\Users\RW\Desktop\Romerich\results.html',$enc)
$i=$t.IndexOf('gatePin')
$t.Substring([Math]::Max(0,$i-30), 120)
