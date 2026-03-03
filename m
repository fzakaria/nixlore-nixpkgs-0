From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdePackages.plasma-workspace: plasmashell crash on login
Date: Tue, 03 Mar 2026 10:04:39 +0000
Message-ID: <496163.c3989955515@nixpkgs.nixlore.dev>
In-Reply-To: <496163@nixpkgs.nixlore.dev>
References: <496163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/496163#issuecomment-3989955515
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are there any other log messages from the plasmashell process? Try restarting it with `QT_LOGGING_RULES=*=true`.
