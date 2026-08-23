From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freebsd.mkDerivation: fix meta when custom meta is set
Date: Sun, 23 Aug 2026 15:22:56 +0000
Message-ID: <550620.c5386764291@nixpkgs.nixlore.dev>
In-Reply-To: <550620@nixpkgs.nixlore.dev>
References: <550620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550620#issuecomment-5386764291
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are _some_ of these packages which are expected to compile for Linux. The rest should be marked as FreeBSD-only. I'll triage this soon.
