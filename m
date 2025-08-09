From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] hayabusa-sec: init at 3.3.0-unstable-2025-07-17
Date: Sat, 09 Aug 2025 17:11:48 +0000
Message-ID: <428063.c3171933884@nixpkgs.nixlore.dev>
In-Reply-To: <428063@nixpkgs.nixlore.dev>
References: <428063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428063#issuecomment-3171933884
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it could be that Rust 1.87 is backported already, not sure. If that's the case, it won't be the default, so I assume you'd have to modify the backport and create a new PR - thus I closed this.
