From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] hytale-launcher: init at 2026.03.03-a4f6003
Date: Tue, 13 Jan 2026 18:28:59 +0000
Message-ID: <479368.c3745776612@nixpkgs.nixlore.dev>
In-Reply-To: <479368@nixpkgs.nixlore.dev>
References: <479368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479368#issuecomment-3745776612
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After the latest changes, the game runs just fine for me on i3 :)
Thanks a lot for working on this, OP and reviewers!

Though, as the top comment says, the moment a new update comes along, the launcher is gonna fall apart. I don't think it should block the merge since I don't see a way around it other than having the upstream devs support disabling auto-update.

---

BTW, it'd be nice if the Hytale icon was also fetched from some stable URL and placed in `share/icons` I think? so that the desktop item actually shows an icon.
