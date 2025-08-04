From: "elfenermarcell" <elfenermarcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ed-odyssey-materials-helper: 2.199 -> 2.216
Date: Mon, 04 Aug 2025 14:52:02 +0000
Message-ID: <430627.c3151113365@nixpkgs.nixlore.dev>
In-Reply-To: <430627@nixpkgs.nixlore.dev>
References: <430627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430627#issuecomment-3151113365
X-GitHub-Login: elfenermarcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's a hash mismatch, I think you forgot to update the hash while updating.

And unfortunately I still got some gradle erros (both network timeouts and not-found errors) with the patched updatescript, something is very wrong with the nexus.jixxed.nl source. Since it seems to be operated by the developer of edomh, I might open an issue there.
