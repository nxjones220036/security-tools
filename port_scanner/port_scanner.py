#!//usr/bin/python
import socket
import sys

target = input("Enter the host to scan: ")
target_ip = socket.gethostbyname(target)
print(f"Scanning target: {target_ip}")

try:
    for port in range(1, 1025):
        s = socket.socket(socket.AF_INET, socket.SOCK_STREAM)
        socket.setdefaulttimeout(0.5)
        result = s.connect_ex((target_ip, port))
        if result == 0:
            print(f"Port {port}: OPEN")
        s.close()
except KeyboardInterrupt:
    print("\nExiting program,")
    sys.exit()
except socket.error:
    print("Could not connect to server.")
    sys.exit()
