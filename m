From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shader-slang: 2025.14.3 -> 2025.15
Date: Wed, 27 Aug 2025 13:43:12 +0000
Message-ID: <437524.c3228267697@nixpkgs.nixlore.dev>
In-Reply-To: <437524@nixpkgs.nixlore.dev>
References: <437524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437524#issuecomment-3228267697
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As Slang implements the Language Server Protocol, tight version coupling shouldn't be required I think? If they do tend to be released at the same time, I don't have any issue with updating them in the same PR (but still separate commits) though.
