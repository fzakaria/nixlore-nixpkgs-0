From: "jdelStrother" <jdelStrother@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] {nukeReferences,removeReferencesTo}: simplify and fix quoting
Date: Mon, 04 Aug 2025 10:48:47 +0000
Message-ID: <430768.c3150091440@nixpkgs.nixlore.dev>
In-Reply-To: <430768@nixpkgs.nixlore.dev>
References: <430768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430768#issuecomment-3150091440
X-GitHub-Login: jdelStrother
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM. It fixes building boost177 on darwin, at least, which is what started me looking at this in the first place.
