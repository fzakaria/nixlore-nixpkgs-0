From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] throttled: 0.11 -> 0.12
Date: Sun, 05 Jul 2026 19:56:32 +0000
Message-ID: <536023.c4887400003@nixpkgs.nixlore.dev>
In-Reply-To: <536023@nixpkgs.nixlore.dev>
References: <536023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536023#issuecomment-4887400003
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Pre-release for testing before promoting these changes to a stable release.
> Replace the PyGObject/GLib and dbus-python runtime path with dbus-next and asyncio.

Going to revert this PR as I do not think we should use that version, yet.
