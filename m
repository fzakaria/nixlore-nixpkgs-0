From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] cygwin: add as a cross-compilation target, and get hello to build
Date: Wed, 24 Sep 2025 21:54:17 +0000
Message-ID: <444470.c3330832863@nixpkgs.nixlore.dev>
In-Reply-To: <444470@nixpkgs.nixlore.dev>
References: <444470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444470#issuecomment-3330832863
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah I've been trying to think of other build systems that you can query things like "is_windows" for precedence, but I'm not sure, I know on meson it's just a string comparison.
