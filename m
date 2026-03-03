From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: quickemu: [tr, cp, chmod, etc] not found
Date: Tue, 03 Mar 2026 20:32:18 +0000
Message-ID: <496302.c3993376642@nixpkgs.nixlore.dev>
In-Reply-To: <496302@nixpkgs.nixlore.dev>
References: <496302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/496302#issuecomment-3993376642
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It can happen when building an AppImage out of a Nix package, since the AppImage is intended to contain all run-time dependencies.
