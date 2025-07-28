From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_COSMIC_Desktop:_Panel_and_Bar_do_not_show_some_icons_when_u?= =?utf-8?q?sing_the_COSMIC_icon_pack=E2=80=94no_icons_for_COSMIC_apps_appe?= =?utf-8?q?ar_when_using_another_icon_pack?=
Date: Mon, 28 Jul 2025 05:23:46 +0000
Message-ID: <428005.c3125559145@nixpkgs.nixlore.dev>
In-Reply-To: <428005@nixpkgs.nixlore.dev>
References: <428005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/428005#issuecomment-3125559145
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've had a similar issue where the Google Chrome flatpak has a grey gear icon but haven't had the time to look into it because other apps have the correct icon.

But it appears that all apps have the grey gear icon for you. Could you share the output of `journalctl -t cosmic-session`?
