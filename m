From: "Necoro" <Necoro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] nixos/sshguard: fix, various improvements, add nixos tests
Date: Mon, 12 Jan 2026 00:15:38 +0000
Message-ID: <453278.c3736495976@nixpkgs.nixlore.dev>
In-Reply-To: <453278@nixpkgs.nixlore.dev>
References: <453278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453278#issuecomment-3736495976
X-GitHub-Login: Necoro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would you mind incorporating a fix for #471173 as well, i.e. not having the preStart/postStop things if nftables is used?
