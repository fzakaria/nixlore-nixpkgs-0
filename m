From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide/nixos: move number typed port options to types.port
Date: Mon, 08 Sep 2025 11:29:25 +0000
Message-ID: <441136.c3265863518@nixpkgs.nixlore.dev>
In-Reply-To: <441136@nixpkgs.nixlore.dev>
References: <441136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441136#issuecomment-3265863518
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You might be able to catch even more with something like `"[Pp]ort = (?:lib\.)?mkOption"`
