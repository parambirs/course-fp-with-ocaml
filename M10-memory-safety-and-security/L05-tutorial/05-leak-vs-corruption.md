Leak bugs vs corruption bugs
============================

Property            Heartbleed (corruption)   fd leak (resource)
--------            -----------------------   ------------------
Per-request effect  64 KB exfiltrated         one fd retained
Latency to harm     immediate                 days of uptime
Detection           per-request               only at exhaustion
Closed by           bounds checks             resource combinators
