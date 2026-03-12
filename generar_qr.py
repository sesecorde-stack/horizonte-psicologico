import qrcode
import socket
import os
import sys

# Get local IP
def get_local_ip():
    try:
        s = socket.socket(socket.AF_INET, socket.SOCK_DGRAM)
        s.connect(("8.8.8.8", 80))
        ip = s.getsockname()[0]
        s.close()
        return ip
    except:
        return "147.120.0.109"

ip = get_local_ip()
port = 5000
url = f"http://{ip}:{port}"

# Generate QR code image
qr = qrcode.QRCode(version=1, box_size=10, border=4)
qr.add_data(url)
qr.make(fit=True)

# Save as PNG
img = qr.make_image(fill_color="black", back_color="white")
qr_path = os.path.join(os.path.dirname(os.path.abspath(__file__)), "qr_code.png")
img.save(qr_path)
print(f"\n{'='*60}")
print(f"  QR Code guardado en: {qr_path}")
print(f"  URL: {url}")
print(f"{'='*60}")

# Also print in terminal
qr.print_ascii(invert=True)
print(f"\n  Escanea el QR desde tu celular para abrir:")
print(f"  {url}")
print(f"{'='*60}\n")
