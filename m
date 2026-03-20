From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tcl: fix cygwin build
Date: Fri, 20 Mar 2026 01:12:14 +0000
Message-ID: <495836.c4094710121@nixpkgs.nixlore.dev>
In-Reply-To: <495836@nixpkgs.nixlore.dev>
References: <495836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495836#issuecomment-4094710121
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 414 packages failed to build

this looks bad, but this is from cross compilation and everything is currently broken on cygwin.  it does show that tcl builds with this change.
