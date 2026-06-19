From: "evanjs" <evanjs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cockatrice: build with server
Date: Fri, 19 Jun 2026 18:59:25 +0000
Message-ID: <519078.c4754060494@nixpkgs.nixlore.dev>
In-Reply-To: <519078@nixpkgs.nixlore.dev>
References: <519078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519078#issuecomment-4754060494
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, got it building on another workstation
No idea what's required for [proper server configuration](https://github.com/Cockatrice/Cockatrice/wiki/Setting-up-Servatrice), but I'm getting errors when trying to register users.
Might be outside the scope of testing here (not a regular user of the application), but things seem to compile fine, and I can confirm that when server is enabled, `servertrice` is included with the build.
