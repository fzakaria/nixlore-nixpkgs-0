From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/getty: pass --issue-file explicitly
Date: Tue, 28 Apr 2026 02:59:35 +0000
Message-ID: <514127.r4185539744@nixpkgs.nixlore.dev>
In-Reply-To: <514127@nixpkgs.nixlore.dev>
References: <514127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514127#pullrequestreview-4185539744
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Checked with the agetty man page, this should work. Though, imo I would prefer that util-linux didn't change the path.

Reviewed-by: RossComputerGuy <RossComputerGuy@users.noreply.github.com>
