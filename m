From: "SamLukeYes" <SamLukeYes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.xonsh: 0.24.2 -> 0.25.0
Date: Sat, 31 Oct 2026 14:13:30 +0000
Message-ID: <580562.c6544517558@nixpkgs.nixlore.dev>
In-Reply-To: <580562@nixpkgs.nixlore.dev>
References: <580562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580562#issuecomment-6544517558
X-GitHub-Login: SamLukeYes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `darwin-aarch64` build suceeded after adding `auto-allocate-uids = false` to `EXTRA_NIX_CONFIG` in actions variables, according to copilot's suggestion.
