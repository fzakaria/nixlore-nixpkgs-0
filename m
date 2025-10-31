From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/68] various: replace `systemd.services.<name>.{script,preStart}` with `ExecStart{,Pre}`
Date: Fri, 31 Oct 2025 10:03:45 +0000
Message-ID: <448763.c3472258146@nixpkgs.nixlore.dev>
In-Reply-To: <448763@nixpkgs.nixlore.dev>
References: <448763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448763#issuecomment-3472258146
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I, from a release side, lean toward revert. I don't want to have more breakage than necessary in the release
