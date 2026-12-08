EggDrop TCL Scripts – AlbaChat

A collection of custom Tcl scripts developed for Eggdrop IRC bots, providing channel management, IRC network protection, anti-flood mechanisms, automation and entertainment features.

These scripts are developed and maintained for use on IRC networks, including AlbaChat.

📂 Script Collection
1. autodj.tcl

Automatic DJ / Radio Control

Provides automatic DJ functionality for IRC radio channels.

Features:

Displays currently playing songs.
Allows users to interact with the radio through public commands.
Supports:
!song – Display the currently playing song.
!next – Skip to the next song.
!play – Resume playback.
!pause – Pause playback.
2. auto-oper.tcl

Automatic IRC Operator Authentication

Automatically authenticates the Eggdrop bot as an IRC operator when connecting to the IRC network.

Features:

Performs automatic OPER authentication.
Eliminates the need for manual operator login after reconnecting.
Designed for networks where the bot requires IRC operator privileges.

Security: Keep operator credentials private. Never publish passwords in a public repository.

3. botattack.tcl

Bot and Drone Attack Protection

Provides channel protection against suspicious bot and drone attacks.

Features:

Detects suspicious nickname patterns.
Identifies potential automated join attacks.
Helps protect channels against coordinated bot activity.
4. multi-host-repeat.tcl

Multi-Host Repeated Message Protection

Advanced flood detection and protection against repeated messages originating from multiple hosts.

Features:

Monitors repeated message activity.
Detects coordinated multi-host repetition.
Helps prevent distributed spam and channel flooding.
5. multi-host-nick-flood.tcl

Multi-Host Nick Flood Protection

Protects IRC channels against nickname flooding originating from multiple hosts.

Features:

Monitors suspicious nickname activity.
Detects multi-host nickname floods.
Helps prevent channel disruption caused by coordinated nick changes and joins.
6. random.tcl

Random User Interaction

Sends random public messages to randomly selected users in #AlbaChat.

Features:

Selects random users.
Sends public messages automatically.
Designed for channel entertainment and interaction.
7. revert.tcl

Channel Mode and Host Protection

Protects specified user hosts against unauthorized channel mode changes.

Features:

Protects configured hosts from being banned.
Detects unauthorized voice (+v) changes.
Detects unauthorized half-operator (+h) changes.
Detects unauthorized operator (+o) changes.
Reverses unauthorized changes when they are not performed by authorized users.
8. singlecharban.tcl

Multiline Single-Character Spam Protection

Protects #AlbaChat against multiline messages and action lines containing single-character spam.

Features:

Detects suspicious multiline single-character messages.
Detects single-character action-line spam.
Automatically applies bans when the bot has the required IRC operator privileges.
9. pubcmdflood.tcl

Public Command Flood Protection

Protects channels against users repeatedly triggering public bot commands.

Features:

Monitors public command usage.
Detects excessive command activity.
Helps prevent command spam and channel flooding.
10. ircloudBAN.tcl

IRCCloud Shared-Hostname Protection

Automatically detects and removes overly broad restrictions targeting shared IRCCloud hostnames.

Designed for UnrealIRCd 6.2.7.1.

Monitors:

SHUN
GLINE
KLINE
GZLINE
Channel bans (+b)

Features:

Detects broad IRCCloud hostname restrictions.
Does not require the affected IRCCloud user to be online.
Removes matching broad restrictions.
Reports detected restrictions, original masks, operators, durations and reasons to #ops.
Uses IRC color formatting for readable operational notifications.
Monitors server-side TKL notices without requiring JSON-RPC.

Important: This script removes broad hostname restrictions. It does not automatically determine or generate an ident-specific replacement when the affected user is offline.

⚙️ Installation
Requirements
Eggdrop IRC bot.
Tcl support.
IRC network connection.
Appropriate IRC privileges for scripts that perform channel or network moderation.

Some scripts require additional permissions depending on their functionality.

Installing a script
Download the desired .tcl file.
Upload it into your Eggdrop scripts/ directory.
Open your Eggdrop configuration file.
Add the appropriate source command.

For example, to load ircloudBAN.tcl:

tcl
source scripts/ircloudBAN.tcl


To load multiple scripts, add a separate source command for each:

tcl
source scripts/autodj.tcl
source scripts/auto-oper.tcl
source scripts/botattack.tcl
source scripts/multi-host-repeat.tcl
source scripts/multi-host-nick-flood.tcl
source scripts/random.tcl
source scripts/revert.tcl
source scripts/singlecharban.tcl
source scripts/pubcmdflood.tcl
source scripts/ircloudBAN.tcl

Save your configuration.
Restart Eggdrop or use .rehash from the partyline.

Note: Only load scripts you actually need. Review their configuration options before enabling them.

🔒 Security and Configuration
Review each script before loading it.
Never publish IRC operator passwords, API credentials or other private information.
Ensure Eggdrop has only the permissions required by the scripts you enable.
Test moderation scripts in a test channel before deploying them on production channels.
Check the script's header and configuration variables for channel names, thresholds and other settings.
📌 Compatibility

Scripts are developed for Eggdrop IRC bots.

Individual scripts may have different requirements depending on the IRC network and IRC server software.

The ircloudBAN.tcl script is specifically developed for UnrealIRCd 6.2.7.1.

🤝 Contributions

Suggestions, bug reports and improvements are welcome.

If you encounter a problem, please include:

The script name.
Eggdrop version.
IRC server software and version.
Relevant partyline errors or debug output.
📜 License

See the repository's LICENSE file for licensing and usage conditions.

🌐 Repository

GitHub: https://github.com/albachat/EggDrop-TCL-scripts

Maintained by AlbaChat.
