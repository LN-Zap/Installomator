antigravity)
    # Google Antigravity. The download page lists versioned DMG links; take the current one for this Mac's chip (fixed 24DEC2026).
    name="Antigravity"
    type="dmg"
    if [[ $(arch) == "arm64" ]]; then
        antigravityPlatform="darwin-arm"
    elif [[ $(arch) == "i386" ]]; then
        antigravityPlatform="darwin-x64"
    fi
    downloadURL=$(curl -fsL "https://antigravity.google/download" | grep -oE "https://storage.googleapis.com/antigravity-public/antigravity-hub/[^\"' ]+/${antigravityPlatform}/Antigravity\.dmg" | head -1)
    appNewVersion=$(echo "$downloadURL" | sed -E 's|.*/antigravity-hub/([0-9.]+)-.*|\1|')
    expectedTeamID="EQHXZ8M8AV"
    blockingProcesses=( "Antigravity" )
    ;;
