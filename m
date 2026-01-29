From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] traefik: 3.6.4 -> 3.6.7
Date: Thu, 29 Jan 2026 15:55:06 +0000
Message-ID: <484940.c3818572107@nixpkgs.nixlore.dev>
In-Reply-To: <484940@nixpkgs.nixlore.dev>
References: <484940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484940#issuecomment-3818572107
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Simple package version updates need to include the attribute name, old and new versions, as well as **a reference to the release notes or changelog**.

https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#writing-good-commit-messages

Also reference the fixed security issues as `Fixes: CVE-2026-22045` as a tag at the end of the commit message body.
