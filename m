From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dnsi and dnst: NLNetLabs's command-line DNS utilities
Date: Tue, 26 May 2026 19:14:55 +0000
Message-ID: <521435.c4547765170@nixpkgs.nixlore.dev>
In-Reply-To: <521435@nixpkgs.nixlore.dev>
References: <521435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521435#issuecomment-4547765170
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd expect the vast majority of rust projects to have similar instructions, because that's the easiest way to build rust projects using only cargo.

In nixpkgs we prefer to fetch sources from the most authoritative upstream source though, which in this case is github.
The sources on crates.io should in any case be the same as the tag on github.
