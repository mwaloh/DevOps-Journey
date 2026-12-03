Day 3 – Networking Fundamentals
1. Introduction
Networking allows computers, servers, applications and other devices to communicate.
In DevOps, networking is important for connecting application servers, databases, containers and cloud infrastructure.
2. Network Interface and IP Address
Command used:
ip addr
My Ubuntu environment displayed two network interfaces:
Loopback interface (lo)
•	IPv4 address: 127.0.0.1/8
•	Used for communication within the local machine.
•	The loopback interface allows applications to communicate with services running on the same system.
Ethernet interface (eth0)
•	IPv4 address: 172.18.200.202/20
•	Broadcast address: 172.18.207.255
•	Interface state: UP
•	MTU: 1500
The eth0 interface provides network connectivity to my Ubuntu environment running under WSL.
3. Routing Table
Command used:
ip route
My routing table displayed:
default via 172.18.192.1 dev eth0
172.18.192.0/20 dev eth0
Explanation:
•	Default gateway: 172.18.192.1
•	Network interface: eth0
•	Local network: 172.18.192.0/20
•	My Ubuntu IP address: 172.18.200.202
The default gateway is used when traffic needs to reach destinations outside the local network.
4. Testing Network Connectivity
Command used:
ping -c 4 google.com
Result:
•	Packets transmitted: 4
•	Packets received: 4
•	Packet loss: 0%
•	Average round-trip time: approximately 10.2 ms
Conclusion:
The ping test was successful, confirming that my Ubuntu environment could reach Google's server.
5. DNS Resolution
Command used:
getent hosts google.com
Result:
2a00:1450:401a:806::200e google.com
Explanation:
DNS (Domain Name System) translates domain names into IP addresses.
My command successfully resolved google.com to an IPv6 address.
6. Inspecting Network Connections and Listening Ports
Command used:
ss -tuln
Explanation:
•	s – Displays socket information.
•	t – Displays TCP sockets.
•	u – Displays UDP sockets.
•	l – Displays listening sockets.
•	n – Displays numerical addresses and port numbers.
My output showed local DNS resolver sockets listening on port 53 and additional UDP sockets on port 323.
The command helps administrators inspect network services and listening ports.
7. Testing HTTP Connectivity
Command used:
curl -I https://google.com
Result:
HTTP/1.1 301 Moved
The document has moved.
Explanation:
The HTTP 301 response means the requested resource has been permanently redirected.
In this case, Google redirected the request to:
https://www.google.com/
Conclusion:
The curl test successfully established an HTTP connection and received a response from Google's server.
8. Troubleshooting Lessons
During the exercises, I encountered a few command syntax errors:
1.	ping -c google.com – Incorrect because the packet count was missing. Corrected to ping -c 4 google.com.
2.	ss tuln – Incorrect because the options were missing the hyphen. Corrected to ss -tuln.
3.	curl -I https – Incorrect URL. Corrected to curl -I https://google.com.
These errors helped me understand the importance of correct Linux command syntax.
9. Commands Practised
Command	Purpose
ip addr	Displays network interfaces and IP addresses
ip route	Displays the routing table
ping	Tests network connectivity
getent hosts	Tests hostname resolution
ss -tuln	Displays listening TCP and UDP sockets
curl -I	Retrieves HTTP response headers
10. Conclusion
I successfully practised Linux networking commands using Ubuntu on WSL.
I inspected network interfaces, identified my IP address and default gateway, tested connectivity, resolved a domain name, inspected listening ports and tested HTTP connectivity.
These practical exercises provide a foundation for network troubleshooting and DevOps infrastructure management.
Environment: Windows 11, Ubuntu on WSL
Project: DevOps-Journey
Lesson: Day 3 – Networking Fundamentals


