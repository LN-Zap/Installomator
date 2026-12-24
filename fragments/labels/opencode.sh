opencode)
    name="OpenCode"
    type="dmg"
    if [[ $(arch) == "arm64" ]]; then
        archiveName="opencode-desktop-mac-arm64.dmg"
        downloadURL=$(downloadURLFromGit anomalyco opencode)
    elif [[ $(arch) == "i386" ]]; then
        archiveName="opencode-desktop-mac-x64.dmg"
        downloadURL=$(downloadURLFromGit anomalyco opencode)
    fi
    appNewVersion=$(versionFromGit anomalyco opencode)
    expectedTeamID="5NZ4Q7NXJ4"
    ;;
