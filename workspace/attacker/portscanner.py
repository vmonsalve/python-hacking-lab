import socket

def scan_ports(target, ports):
    print(f"Escaneando {target}...")
    for port in ports:
        s = socket.socket(socket.AF_INET, socket.SOCK_STREAM)
        s.settimeout(1)
        result = s.connect_ex((target, port))
        if result == 0:
            print(f"Puerto {port} está abierto.")
        s.close()

if __name__ == "__main__":
    objetivo = "172.19.0.3"  # Cambia por la IP objetivo
    puertos = range(1, 1025)
    scan_ports(objetivo, puertos)