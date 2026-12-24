superlogicalrex)
    # Rex terminal (Superlogical, Inc.). Opt-in pilot only; conditions C1-C10 in the Rex security assessment (ITSM-2467).
    # Reads the vendor's Sparkle feed; the newest release is the first item.
    name="Rex"
    type="dmg"
    if [[ $(arch) == "arm64" ]]; then
        rexFeedURL="https://dl.superlogical.com/public/rex-app/stable-arm64/appcast.xml"
    elif [[ $(arch) == "i386" ]]; then
        rexFeedURL="https://dl.superlogical.com/public/rex-app/stable-x86_64/appcast.xml"
    fi
    rexFeed=$(curl -fsL "$rexFeedURL")
    downloadURL=$(echo "$rexFeed" | xpath '(//rss/channel/item)[1]/enclosure/@url' 2>/dev/null | cut -d '"' -f 2)
    appNewVersion=$(echo "$rexFeed" | xpath '(//rss/channel/item)[1]/sparkle:shortVersionString/text()' 2>/dev/null)
    expectedTeamID="AG92C3PT77"
    blockingProcesses=( "Rex" )
    ;;
