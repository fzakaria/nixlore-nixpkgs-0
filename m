From: "zimward" <zimward@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/polkit: allow devices: yubico and fprintd
Date: Tue, 01 Sep 2026 17:32:29 +0000
Message-ID: <558856.r5081114086@nixpkgs.nixlore.dev>
In-Reply-To: <558856@nixpkgs.nixlore.dev>
References: <558856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558856#pullrequestreview-5081114086
X-GitHub-Login: zimward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

seems reasonable to me, though i wonder how fprintd is concerned with yubico. i assume its just a separate issue caused by the same sandboxing?
