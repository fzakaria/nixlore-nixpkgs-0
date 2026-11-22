From: "Chaostheorie" <Chaostheorie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] harfbuzz: enable strictDeps, enable structuredAttrs, fix passthru test
Date: Sun, 22 Nov 2026 16:35:24 +0000
Message-ID: <590860.c7082190826@nixpkgs.nixlore.dev>
In-Reply-To: <590860@nixpkgs.nixlore.dev>
References: <590860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590860#issuecomment-7082190826
X-GitHub-Login: Chaostheorie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A nit but I would prefer if you split acb069f into two commits though as both changes are unrelated.

Changes itself LGTM otherwise, thank you for taking the time on finding/fixing the pkg-config issue. I will test rebuilds later as my builder is currently busy, marked as approved for now.
