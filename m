From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ty: 0.0.99 -> 0.0.107
Date: Fri, 20 Nov 2026 23:36:30 +0000
Message-ID: <590785.c7053296917@nixpkgs.nixlore.dev>
In-Reply-To: <590785@nixpkgs.nixlore.dev>
References: <590785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590785#issuecomment-7053296917
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~IIRC staging-nixos is merged into master more commonly than staging.~~
Either cherry-pick the previous `ty` staging commit into this PR before the bump you are submitting, or you send this one to staging instead (and we keep doing this until staging is merged into master)
I personally prefer the latter, but I'm sure we come to an agreement :)
