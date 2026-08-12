From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] auto-patchelf: enable structuredAttrs
Date: Wed, 12 Aug 2026 07:57:37 +0000
Message-ID: <551632.r4914238108@nixpkgs.nixlore.dev>
In-Reply-To: <551632@nixpkgs.nixlore.dev>
References: <551632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551632#pullrequestreview-4914238108
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tentatively approving. I could not build it given the huge rebuilds involved, but as long as stdenv supports __strcturedAttrs (it does, right ?) there should be no problem with this one.

Reviewed-by: layus <layus@users.noreply.github.com>
