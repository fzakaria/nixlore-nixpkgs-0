From: "nekowinston" <nekowinston@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gdm: fix greeter
Date: Fri, 08 May 2026 20:49:15 +0000
Message-ID: <517777.c4409746865@nixpkgs.nixlore.dev>
In-Reply-To: <517777@nixpkgs.nixlore.dev>
References: <517777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517777#issuecomment-4409746865
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can confirm this works (building from staging-next @ d6a0b47d7cd342564e5bb423f558cddcf038a9b7), but it still feels like a workaround to keep https://github.com/NixOS/nixpkgs/pull/440720#issuecomment-3478708765 working rather than preparing for the blog post linked in https://github.com/NixOS/nixpkgs/issues/458058.

I'm looking into getting userdbd to work.
