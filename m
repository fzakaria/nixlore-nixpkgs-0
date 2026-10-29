From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rclone: disable self-update command
Date: Thu, 29 Oct 2026 10:18:49 +0000
Message-ID: <580452.c6494025022@nixpkgs.nixlore.dev>
In-Reply-To: <580452@nixpkgs.nixlore.dev>
References: <580452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580452#issuecomment-6494025022
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ nix run .#rclone selfupdate
Error: unknown command "selfupdate" for "rclone"
Run 'rclone --help' for usage.
2026/10/29 17:18:35 NOTICE: Fatal error: unknown command "selfupdate" for "rclone"
```

:heavy_check_mark:
