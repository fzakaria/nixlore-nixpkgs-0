From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] uim: 1.9.6 -> 1.9.9
Date: Wed, 28 Oct 2026 15:16:49 +0000
Message-ID: <574426.r5685059100@nixpkgs.nixlore.dev>
In-Reply-To: <574426@nixpkgs.nixlore.dev>
References: <574426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574426#pullrequestreview-5685059100
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Okay, the meson stuff did not yet make it to a release, and while gtk4 has immodules it does not have gui support yet, so this is about as good as 1.9.9 gets w.r.t. deprecating old gtk. This is another gtk2 dependency gone, so lets do this.

Reviewed-by: GrimmTheShrimp <GrimmTheShrimp@users.noreply.github.com>
