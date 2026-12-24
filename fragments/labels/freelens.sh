freelens)
    # Freelens. Adds the required name and an Intel build (fixed 24DEC2026).
    name="Freelens"
    type="pkg"
    packageID="app.freelens.Freelens"
    if [[ $(arch) == "arm64" ]]; then
        archiveName="Freelens-[0-9.]*-macos-arm64.pkg"
    elif [[ $(arch) == "i386" ]]; then
        archiveName="Freelens-[0-9.]*-macos-amd64.pkg"
    fi
    downloadURL="$(downloadURLFromGit freelensapp freelens)"
    appNewVersion="$(versionFromGit freelensapp freelens)"
    expectedTeamID="TFR6NT55MB"
    ;;
