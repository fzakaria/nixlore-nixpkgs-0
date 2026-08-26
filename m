From: "OulipianSummer" <OulipianSummer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libs-av: init at 0-unstable-2026-07-27
Date: Wed, 26 Aug 2026 22:10:06 +0000
Message-ID: <555946.c5431699220@nixpkgs.nixlore.dev>
In-Reply-To: <555946@nixpkgs.nixlore.dev>
References: <555946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555946#issuecomment-5431699220
X-GitHub-Login: OulipianSummer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've updated this PR to be patchable on demand so it can be used to build Gershwin stuff. Apparently that is required to get some of the internals to work properly.

This also means targeting a slightly older version of libsav for the purposes of building Gershwin.
