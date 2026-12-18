import subprocess
import sys
import time

def kill_process(process_name):
    """Kills all running processes with the given name."""
    killed = False
    if sys.platform == "win32":
        try:
            # Taskkill forces termination of the process by image name
            result = subprocess.run(
                ["taskkill", "/f", "/im", process_name],
                capture_output=True,
                text=True,
                check=False
            )
            if result.returncode == 0:
                print(f"Successfully killed {process_name}")
                killed = True
            else:
                print(f"Could not kill {process_name} (may not be running): {result.stderr.strip()}")
        except Exception as e:
            print(f"Error killing process on Windows: {e}")
    else:
        try:
            # pkill sends the SIGTERM/SIGKILL signal to processes matching the name
            result = subprocess.run(
                ["pkill", "-9", "-f", process_name],
                capture_output=True,
                text=True,
                check=False
            )
            if result.returncode == 0:
                print(f"Successfully killed {process_name}")
                killed = True
            else:
                print(f"Could not kill {process_name} (may not be running).")
        except Exception as e:
            print(f"Error killing process on Unix: {e}")
    return killed

def restart_process(command):
    """Starts a process in the background using the provided command list."""
    try:
        # Spawn the process detached from the current shell
        if sys.platform == "win32":
            process = subprocess.Popen(
                command,
                creationflags=subprocess.CREATE_NEW_PROCESS_GROUP
            )
        else:
            process = subprocess.Popen(
                command,
                start_new_session=True
            )
        print(f"Restarted process with command: {' '.join(command)} (PID: {process.pid})")
        return process
    except Exception as e:
        print(f"Failed to restart process: {e}")
        return None

if __name__ == "__main__":
    # Example usage:
    # We will spin up a dummy python script, kill it by name, and restart it.
    
    dummy_script_name = "dummy_stuck_process.py"
    
    # Create a temporary dummy script
    with open(dummy_script_name, "w") as f:
        f.write("import time\nprint('Dummy process started')\nwhile True: time.sleep(1)")
        
    try:
        # 1. Start the dummy process
        print("Starting dummy process...")
        proc = restart_process([sys.executable, dummy_script_name])
        time.sleep(2)
        
        # 2. Kill and Restart it by name
        target_name = dummy_script_name
        print(f"Performing kill and restart for: {target_name}")
        
        kill_process(target_name)
        time.sleep(1)
        restart_process([sys.executable, dummy_script_name])
        
        time.sleep(2)
    finally:
        # Cleanup the dummy process and file
        print("Cleaning up...")
        kill_process(dummy_script_name)
        import os
        if os.path.exists(dummy_script_name):
            os.remove(dummy_script_name)
        print("Done.")
