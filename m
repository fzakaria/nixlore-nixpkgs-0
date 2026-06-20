From: "aSapien" <aSapien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ly: v1.1.x fails to launch with error `etc/ly/setup.sh doesn't exist`
Date: Sat, 20 Jun 2026 22:33:15 +0000
Message-ID: <438679.c4760182421@nixpkgs.nixlore.dev>
In-Reply-To: <438679@nixpkgs.nixlore.dev>
References: <438679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/438679#issuecomment-4760182421
X-GitHub-Login: aSapien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Vonfry thanks. I validated that setting the `setup_cmd` fixes the issue. Issued PR linked above
