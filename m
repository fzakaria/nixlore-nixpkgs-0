From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Out-of-bounds write when rewriting large DNS packets
Date: Mon, 13 Apr 2026 18:34:42 +0000
Message-ID: <505618.c4238734844@nixpkgs.nixlore.dev>
In-Reply-To: <505618@nixpkgs.nixlore.dev>
References: <505618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/505618#issuecomment-4238734844
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed by https://github.com/NixOS/nixpkgs/pull/507601 and https://github.com/NixOS/nixpkgs/pull/507809.
