From: "rebmit" <rebmit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cinny-unwrapped: 4.10.3 -> 4.10.5, cinny-desktop: 4.10.2 -> 4.10.5
Date: Sat, 21 Feb 2026 13:04:12 +0000
Message-ID: <492738.c3938749860@nixpkgs.nixlore.dev>
In-Reply-To: <492738@nixpkgs.nixlore.dev>
References: <492738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492738#issuecomment-3938749860
X-GitHub-Login: rebmit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should we also add `# nixpkgs-update: no auto update` to prevent r-ryantm from generating updates? Most of its previous PRs ended up being closed because `cinny-unwrapped` and `cinny-desktop` need to be updated together.
