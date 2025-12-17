From: "GrahamDennis" <GrahamDennis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clang-tools: fix C++ include paths not being passed to tools
Date: Wed, 17 Dec 2025 20:40:19 +0000
Message-ID: <468130.c3667072607@nixpkgs.nixlore.dev>
In-Reply-To: <468130@nixpkgs.nixlore.dev>
References: <468130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468130#issuecomment-3667072607
X-GitHub-Login: GrahamDennis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree, I think the root cause here is that https://github.com/NixOS/nixpkgs/pull/462747 needs to land to master but for whatever reason targeted staging.
