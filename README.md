# EggDrop TCL Scripts – AlbaChat

A collection of Tcl scripts for Eggdrop IRC bots. The scripts provide channel moderation and protection, bot administration, automation, and chat features. Each script is independent; load only the ones you need and review their configuration before use.

## Script index

| Script | Description |
| --- | --- |
| [`anti-command-spam.tcl`](anti-command-spam.tcl) | Tracks use of `!seen`, `!shiko`, and `!quote` in `#albachat`; warns at the configured threshold and bans after further use. It exempts users who are the bot owner or have the configured bot owner and channel flags. |
| [`auto-oper.tcl`](auto-oper.tcl) | Sends an IRC `OPER` command when the bot connects. Configure credentials safely before use; see the security notes below. |
| [`autodj.tcl`](autodj.tcl) | Announces entries from a local playlist at a configured interval. Provides `!song`, `!next`, `!play`, and `!pause` commands. |
| [`botattack.tcl`](botattack.tcl) | Checks joins to a configured channel for suspicious nick patterns and configured host masks, then applies a ban and kick. |
| [`ircloudBAN.tcl`](ircloudBAN.tcl) | For UnrealIRCd 6.2.7.1, watches for broad IRCCloud-related SHUN, GLINE, KLINE, GZLINE, and channel-ban masks, requests their removal, and reports detections in the configured channels. |
| [`multi-host-nick-flood.tcl`](multi-host-nick-flood.tcl) | Detects rapid nickname changes by multiple hosts in a channel and can set temporary channel modes, kick offenders, and apply temporary bans. Supports configuration of thresholds and timing. |
| [`multi-host-repeat.tcl`](multi-host-repeat.tcl) | Detects repeated messages from multiple hosts and can set temporary channel modes, kick offenders, and apply temporary bans. Supports configurable thresholds and timing. |
| [`phoneban.tcl`](phoneban.tcl) | Monitors `#albachat` for public phone numbers with at least eight digits, then applies a 60-minute channel ban and kicks the offending user. Exempts bot owners and channel operators. |
| [`pubcmdflood.tcl`](pubcmdflood.tcl) | Counts public messages beginning with `!` and warns or kicks when a user exceeds the configured command limit in a time window. |
| [`random.tcl`](random.tcl) | Periodically posts a randomly selected Albanian message addressed to a randomly selected user in the configured channel. |
| [`revert.tcl`](revert.tcl) | In `#AlbaChat`, reverses certain unauthorized voice, half-op, and op mode additions and removes bans matching configured protected host masks. |
| [`singlecharban.tcl`](singlecharban.tcl) | In the configured channel, detects messages or actions made up entirely of single-character lines and applies a ban and kick when the threshold is met. |
| [`sisrv.tcl`](sisrv.tcl) | Provides public channel and bot-administration commands, including moderation, channel modes, bot lifecycle controls, and user management. Review its privilege bindings and logging before use. |

## Installation

1. Check that your Eggdrop version and IRC network support the commands and features used by the script.
2. Download or copy the desired `.tcl` files into your Eggdrop `scripts/` directory.
3. Review each script's configuration at the top and adjust channel names, thresholds, timers, host masks, and other settings for your network.
4. Add a `source` line for each selected script to your Eggdrop configuration. For example:

   ```tcl
   source scripts/anti-command-spam.tcl
   source scripts/autodj.tcl
   ```

5. Rehash or restart Eggdrop, then check the bot's logs for load errors. Test moderation scripts in a private test channel before enabling them on a live channel.

Some scripts depend on the bot having channel operator status or elevated IRC server privileges. A script being loaded does not guarantee that the bot has permission to carry out its actions.

## Security and operational notes

- **`auto-oper.tcl`:** The `OPER` command currently uses literal placeholder strings in the script. Configure it for your network without committing real operator credentials to this public repository.
- **`sisrv.tcl`:** This script exposes powerful bot and channel commands. Verify the bind flags and limit access to trusted bot users; do not assume public commands are safe merely because they are publicly bound.
- **Moderation scripts:** Review ban durations, masks, exempt users, and target channels. Incorrect settings can affect legitimate users or broader groups than intended.
- **`ircloudBAN.tcl`:** This script automatically requests removal of matching broad restrictions. Confirm that behavior is appropriate for your network and operations policy before loading it.
- **`phoneban.tcl`:** Confirm the ident/host ban mask behavior against your network's ban mask conventions and test in a controlled channel before deployment.
- Do not load multiple scripts that handle the same flood or moderation events without checking for conflicting actions.

## Compatibility

These scripts target Eggdrop and may rely on network-specific IRC commands, Eggdrop features, or privileges. In particular, `ircloudBAN.tcl` is written for UnrealIRCd 6.2.7.1. Test scripts against the Eggdrop and IRCd versions used on your network.

## Contributing and support

Bug reports and improvements are welcome. When reporting a problem, include the script name, Eggdrop version, IRC server software/version, and relevant log output. Remove passwords, host details, network secrets, and personal information before posting logs.

## License

No license file is currently listed in the repository. Contact the repository maintainer for permission and licensing information before redistributing these scripts.

## Repository

[albachat/EggDrop-TCL-scripts](https://github.com/albachat/EggDrop-TCL-scripts) · Maintained by AlbaChat.
