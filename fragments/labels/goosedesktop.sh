goosedesktop)
    # Goose desktop app. The project moved from block/goose to aaif-goose/goose and renamed its Mac files (fixed 24DEC2026).
    name="Goose"
    type="zip"
    if [[ $(arch) == "arm64" ]]; then
        archiveName="Goose-darwin-arm64.zip"
    elif [[ $(arch) == "i386" ]]; then
        archiveName="Goose-darwin-x64.zip"
    fi
    downloadURL=$(downloadURLFromGit aaif-goose goose)
    appNewVersion=$(versionFromGit aaif-goose goose)
    expectedTeamID="5N2JF58U87"
    blockingProcesses=( "Goose" )
    ;;
