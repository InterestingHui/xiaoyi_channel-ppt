"""XY Channel Presentation Launcher - single-file HTTP server + browser opener"""
import http.server
import threading
import webbrowser
import os
import sys
import tempfile
import socket
import signal

PORT = 0  # auto-select port
HTML_FILE = "index.html"

def find_free_port():
    with socket.socket(socket.AF_INET, socket.SOCK_STREAM) as s:
        s.bind(('', 0))
        return s.getsockname()[1]

class QuietHandler(http.server.SimpleHTTPRequestHandler):
    def log_message(self, format, *args):
        pass  # suppress logs

def main():
    if getattr(sys, 'frozen', False):
        base_path = sys._MEIPASS
    else:
        base_path = os.path.dirname(os.path.abspath(__file__))

    html_path = os.path.join(base_path, HTML_FILE)
    os.chdir(base_path)

    port = find_free_port()
    url = f"http://localhost:{port}/{HTML_FILE}"

    server = http.server.HTTPServer(('127.0.0.1', port), QuietHandler)
    thread = threading.Thread(target=server.serve_forever, daemon=True)
    thread.start()

    print(f"XY Channel 演示已启动: {url}")
    webbrowser.open(url)

    print("按 Ctrl+C 关闭...")
    try:
        signal.pause()
    except (KeyboardInterrupt, AttributeError):
        server.shutdown()

if __name__ == '__main__':
    main()
