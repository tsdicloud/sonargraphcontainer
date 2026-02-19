#!/bin/bash
TARGETARCH=$1
TARGETOS=$2
HELLO_USER=$3
HELLO_PASS=$4
SONARGRAPH_URL=$5

# login with form, catch cookies
curl -s -o /dev/null -c /tmp/cookies.txt -H "Content-Type: application/x-www-form-urlencoded" \
    --data-urlencode "login=${HELLO_USER}" --data-urlencode "password=${HELLO_PASS}" \
    -X POST https://www.hello2morrow.com/login

if [[ -z "$SONARGRAPH_URL" ]]; then
    #load download page
    LINKPAGE=$(curl -sSL -b /tmp/cookies.txt "https://www.hello2morrow.com/downloads")

    # search for suitable, latest install package if no download URL already passed in
    if [[ "$TARGETOS" == "linux" ]]; then
        case "$TARGETARCH" in
            amd64)  SEARCH="Linux x86-64" ;;
            arm64)  SEARCH="Linux AArch64/ARM64" ;;
            *)      echo "Unsupported: $TARGETARCH" && exit 1 ;;
        esac
        SONARGRAPH_URL=https://www.hello2morrow.com$(echo -n "$LINKPAGE" | grep -Pzo "(?s)${SEARCH}.+?</tr>" | grep -Pzo '(?s)href="\K([^"]+)')
    else
        echo "Unsupported: $TARGETARCH/$TARGETOS"
        exit 2
    fi
fi

echo "Downloading SonarGraph link " $SONARGRAPH_URL

# download given or latest package
curl -o /var/cache/sonargraph.tar.gz -z /var/cache/sonargraph.tar.gz -b /tmp/cookies.txt $SONARGRAPH_URL
tar --warning=none -xzf /var/cache/sonargraph.tar.gz
rm -f /tmp/cookies.txt