From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] open62541: 1.4.22 -> 1.5.10, open62541pp: mark broken
Date: Sat, 24 Oct 2026 03:16:18 +0000
Message-ID: <561440.c6379198346@nixpkgs.nixlore.dev>
In-Reply-To: <561440@nixpkgs.nixlore.dev>
References: <561440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561440#issuecomment-6379198346
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we have one consumer of a library, we should not create a versioned attr of it.
