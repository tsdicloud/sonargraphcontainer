# Sonargraph on Linux with X11 (for X86 and ARM)

## X11 container setup

### Run on Windows
- Install VcXsrv

- Run XLaunch, enable "Multiple Windows" mode, and allow public access.

- Run in PowerShell:
```powershell
set-variable -name DISPLAY -value host.docker.internal:0.0
```


### Run on  Mac (XQuartz Setup)
- Install XQuartz:
```
brew install --cask xquartz
```

- Open XQuartz, go to Preferences -> Security, and enable: "Allow connections from network clients"

- Run in Terminal:
```shell
# devcontainer does this automatically as postCreateCommand with x11setup.sh
export DISPLAY=host.docker.internal:0
```

## Build and run devcontainer

### Configuration
Parameters are passed to the container as env variables using a `.env` file.


Put the following values in a `.devcontainer/.env` file:
"""
HELLO_USER="<hello2morrow site username>"
HELLO_PASS="<hello2morrow site password>"

CPP_CODEBASE="<absolute path to your code location>"
"""

`HELLO_USER` and `HELLO_PASS` are required to download the current Sonargraph version.
This requires your Hello2morrow account information to log in.

`CPP_CODEBASE` mounts your local checkout to the codebase to `/workspace/codebase``
within the container so that all users of the container see the same absolute code pathes.
The variable is used at devcontainer start.

NOTE: Do NOT check in your `.env` file!


