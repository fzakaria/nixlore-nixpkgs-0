From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gperftools: 2.15 -> 2.17
Date: Sat, 09 Aug 2025 15:30:32 +0000
Message-ID: <431675.c3171751778@nixpkgs.nixlore.dev>
In-Reply-To: <431675@nixpkgs.nixlore.dev>
References: <431675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431675#issuecomment-3171751778
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ceph has some workarounds for arrow it seems, so yes it is building a *different* `arrow-cpp`, but that too does not depend on gperftools, meaning that break is unrelated
