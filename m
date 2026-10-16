From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] pythonPackages.*: remove redundant structuredAttrs
Date: Fri, 16 Oct 2026 23:56:30 +0000
Message-ID: <572961.c6226949007@nixpkgs.nixlore.dev>
In-Reply-To: <572961@nixpkgs.nixlore.dev>
References: <572961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572961#issuecomment-6226949007
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased to check for merge / eval conflicts (double structuredAttrs).

This PR no longer covers all cases, but I'll make a new PR for the new ones that have snuck in, or do it as part of https://github.com/NixOS/nixpkgs/pull/564651 (I plan to extend that one to include structuredAttrs as well).
