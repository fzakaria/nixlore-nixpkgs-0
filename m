From: "KoalaV2" <KoalaV2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freeipa: Add support for subUIDs and subGIDs
Date: Sun, 22 Feb 2026 19:25:29 +0000
Message-ID: <492892.c3941569201@nixpkgs.nixlore.dev>
In-Reply-To: <492892@nixpkgs.nixlore.dev>
References: <492892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492892#issuecomment-3941569201
X-GitHub-Login: KoalaV2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quote from the CI bot on the earlier attempts.

"The PR's base branch is set to release-25.11, but this PR rebuilds all NixOS tests.

Please change the base branch to the right base branch for your changes (probably staging-nixos)."
Which later got edited to staging-25.11

So i'm tbf even more confused at this point.

Edit: Yeah the nsswitch.nix makes change, but i suppose i still need to change the branch to staging-25.11 in that case
