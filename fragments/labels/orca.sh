orca)
    # Orca (Stably AI). Local-only pilot, see ITSM-2508.
    name="Orca"
    type="dmg"
    if [[ $(arch) == "arm64" ]]; then
        archiveName="orca-macos-arm64.dmg"
    elif [[ $(arch) == "i386" ]]; then
        archiveName="orca-macos-x64.dmg"
    fi
    downloadURL=$(downloadURLFromGit stablyai orca)
    appNewVersion=$(versionFromGit stablyai orca)
    expectedTeamID="6CX3WHS9HZ"
    blockingProcesses=( "Orca" )
    ;;
