from pathlib import Path
import requests
import time
import os

gamePath = Path("/home/coca/.local/share/PrismLauncher/instances/26.2 Main Vanilla/minecraft")
logPath = gamePath / "logs" / "latest.log"
print(logPath)

webhookURL = "http://192.168.1.175:8123/api/webhook/mc_bridge"

def follow(logPath, poll_interval=0.5):
    with open(logPath, "r", encoding="utf-8") as f:
        f.seek(0, os.SEEK_END)  # Jump to current end of file
        while True:
            line = f.readline()
            if not line:
                time.sleep(poll_interval)
                continue
            yield line

for line in follow(logPath):
    if "[MCHA]" in line:
        firstFLAGPOS = line.find("[MCHA]")
        line = line[firstFLAGPOS:line.find("[MCHA]", 1+ firstFLAGPOS)+6]
        line = line.split()
        action, EntityID = line[1], line[2]
        print(action, EntityID)
        response =requests.post( webhookURL,
            json={"id": EntityID})
        print(response.status_code)
        

