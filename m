From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librest: drop unused 0.8 release, rename from librest_1_0
Date: Sat, 30 May 2026 09:24:20 +0000
Message-ID: <525816.r4395101793@nixpkgs.nixlore.dev>
In-Reply-To: <525816@nixpkgs.nixlore.dev>
References: <525816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525816#pullrequestreview-4395101793
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks. Non-overlapping sonames and pkg-config names. Should be safe except for unversioned use from gobject-introspection but that should be rare.

Reviewed-by: jtojnar <jtojnar@users.noreply.github.com>
