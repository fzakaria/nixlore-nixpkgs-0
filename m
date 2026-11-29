From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] podman: remove runc from the default extraRuntimes list
Date: Sun, 29 Nov 2026 14:08:34 +0000
Message-ID: <506856.c7257073187@nixpkgs.nixlore.dev>
In-Reply-To: <506856@nixpkgs.nixlore.dev>
References: <506856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506856#issuecomment-7257073187
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the error message changed in the runc test, which breaks the test, which is a channel blocker.
I'll create a follow-up PR
