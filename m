From: "Arian-D" <Arian-D@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discordo: move to by-name
Date: Tue, 22 Jul 2025 17:30:36 +0000
Message-ID: <427505.r3044103691@nixpkgs.nixlore.dev>
In-Reply-To: <427505@nixpkgs.nixlore.dev>
References: <427505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427505#pullrequestreview-3044103691
X-GitHub-Login: Arian-D
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Seems to build and run on my end (x86_64-linux)
```bash
nix run github:liberodark/nixpkgs/discordo#discordo -- -t $discord_token
```

Reviewed-by: Arian-D <Arian-D@users.noreply.github.com>
