From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docs: split out modular services options to a separate section
Date: Fri, 28 Aug 2026 14:21:10 +0000
Message-ID: <519015.rc3881333857@nixpkgs.nixlore.dev>
In-Reply-To: <519015.patch.336f623d78a7@nixpkgs.nixlore.dev>
References: <519015@nixpkgs.nixlore.dev> <519015.patch.336f623d78a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519015#discussion_r3881333857
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/modules/modular-services.section.md b/doc/modules/modular-services.section.md

It might be good to explain the service lifecycle and what modular services solve and also why we can't just use a `.unit` file. As I had frequent questions popped up to me, so it would be good to add.
