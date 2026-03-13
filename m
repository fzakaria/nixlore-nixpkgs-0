From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-support/rustc-wrapper: use explicit substitution instead of substituteAll
Date: Fri, 13 Mar 2026 20:58:53 +0000
Message-ID: <485294.c4057952162@nixpkgs.nixlore.dev>
In-Reply-To: <485294@nixpkgs.nixlore.dev>
References: <485294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485294#issuecomment-4057952162
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebuilt a system configuration with content addressed derivations and it only rebuilt the wrapper and resolved the rest, so the result seems to be identical for me.
