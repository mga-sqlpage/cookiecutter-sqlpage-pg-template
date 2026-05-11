import json
import time
from pathlib import Path

# SQLPage migration file must start with timestamp prefix
# see function create_migration_file https://github.com/sqlpage/SQLPage/blob/main/src/cli/commands.rs
# use cookiecutter.timestamp 

config = Path("cookiecutter.json")
data = json.loads(config.read_text())
data["timestamp1"] = time.strftime("%Y%m%d%H%M%S")
data["timestamp2"] = str(int(time.strftime("%Y%m%d%H%M%S")) + 1)
config.write_text(json.dumps(data, indent=4))    
