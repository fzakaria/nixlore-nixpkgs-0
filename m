From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] linuxPackages.openafs: Patch for Linux kernel 6.19
Date: Thu, 19 Mar 2026 16:20:35 +0000
Message-ID: <492343.c4091414649@nixpkgs.nixlore.dev>
In-Reply-To: <492343@nixpkgs.nixlore.dev>
References: <492343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492343#issuecomment-4091414649
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like we forgot to backport #464759.

Done in #501350.
