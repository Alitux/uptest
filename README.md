# uptest

Simple uptime monitor that checks a list of websites via HTTP and sends a Telegram alert when any of them is down or unreachable.

## Requirements

- `curl` (usually pre-installed on most systems)

## Setup

1. Create a Telegram bot via [@BotFather](https://t.me/BotFather) and get your bot token.
2. Add the bot as admin to your channel/group and get the chat ID (check `getUpdates`).
3. Create a `.env` file:

```
BOT_TOKEN=your_bot_token
CHAT_ID=your_chat_id
```

4. Create a `sites.txt` file with one URL per line:

```
https://example.com
https://another-site.org
```

Lines starting with `#` are ignored.

## Usage

```bash
./uptest.sh                     # uses default sites.txt
./uptest.sh mysites.txt         # uses a custom file
```

## Cron

To run every 15 minutes:

```bash
crontab -e
```

Add:

```
*/15 * * * * /full/path/to/uptest.sh
```

Make sure `.env` and `sites.txt` are in the same directory as the script, or adjust paths in the script.

**Author:** Alitux \<alitux@disroot.org\>

## License

GNU General Public License v3.0. See [LICENSE](LICENSE).
