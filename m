From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] krb5: update upstream patch, revert rebuild avoidance
Date: Mon, 23 Nov 2026 18:46:42 +0000
Message-ID: <590733.c7110637825@nixpkgs.nixlore.dev>
In-Reply-To: <590733@nixpkgs.nixlore.dev>
References: <590733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590733#issuecomment-7110637825
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can the upstream commit be fetched with `fetchpatch` instead of being vendored? I vendored it because (AFAIK) it’s preferred for PR branches.
