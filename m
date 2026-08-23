From: "bartoostveen" <bartoostveen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] element-*: unify descriptions
Date: Sun, 23 Aug 2026 22:39:47 +0000
Message-ID: <555868.c5388867348@nixpkgs.nixlore.dev>
In-Reply-To: <555868@nixpkgs.nixlore.dev>
References: <555868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555868#issuecomment-5388867348
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Typically the descriptions exactly match the description from upstream (typically the repository description as many forges have a metadata field for it). `element-desktop` reads "Feature-rich client for Matrix.org", so I am not sure where that came from, since it shares the same source repository with `element-web` (this was probably from back when it was called Riot). I am curious what the rest thinks, but this is already way clearer.
