From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] keycloak: add plugin, updates, and support for Unix socket auth
Date: Sat, 10 Jan 2026 22:29:47 +0000
Message-ID: <472219.c3733630364@nixpkgs.nixlore.dev>
In-Reply-To: <472219@nixpkgs.nixlore.dev>
References: <472219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472219#issuecomment-3733630364
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would you be okay merging this as-is, so there is a documented way to use Unix sockets right now? I can follow up with a separate PR that refactors `createLocally` to use Unix sockets by default (which would be breaking). I guess the alternative is to remove the Unix socket stuff from this PR entirely.

Fine for me. Lets break things in another PR and draw it straight.
