From: "britter" <britter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradle: run nixDowloadDeps without configuration cache
Date: Sat, 10 Jan 2026 20:04:01 +0000
Message-ID: <455979.c3733447452@nixpkgs.nixlore.dev>
In-Reply-To: <455979@nixpkgs.nixlore.dev>
References: <455979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455979#issuecomment-3733447452
X-GitHub-Login: britter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NixOS/java any chance to get some eyes on this? I've rebased but am unable to run nixpkgs-review on this. It keeps crashing my computer. Honestly I don't think it's required because my change does not affect building the package. It's only active when we capture deps.
