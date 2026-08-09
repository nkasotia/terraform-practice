Why Dynamic Blocks?
Suppose Dev environment doesn't use DDoS.
No Block Created
Production:
DDoS Block Automatically Created
Same code.
Different tfvars.

Enterprise Design Note
One thing I want us to do differently from your previous organization is to make each module feature-rich but optional.
For example, the VNet module will support:
DNS servers
DDoS protection
Flow logs (later)
Diagnostic settings (later)
Locks (later)

But all of these will be optional, enabled only through variables. That gives you a single reusable module that works for development, testing, and production without branching the code.