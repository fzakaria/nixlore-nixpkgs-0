From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openomf: fix build with cmake 4
Date: Thu, 09 Oct 2025 21:20:29 +0000
Message-ID: <449697.c3387526481@nixpkgs.nixlore.dev>
In-Reply-To: <449697@nixpkgs.nixlore.dev>
References: <449697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449697#issuecomment-3387526481
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not needed after argtable merge. Verified off master with `nix build nixpkgs/master#openomf --impure`
