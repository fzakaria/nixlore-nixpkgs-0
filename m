From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenvBootstrapTools: fix build by fetching pie fix commit
Date: Fri, 03 Oct 2025 12:56:35 +0000
Message-ID: <448220.c3365592183@nixpkgs.nixlore.dev>
In-Reply-To: <448220@nixpkgs.nixlore.dev>
References: <448220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448220#issuecomment-3365592183
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dramforever nice digging, i ended up fetching the patch instead. This should probably be moved to default gcc, but that'd be a big rebuild and needs to happen next staging cycle.
