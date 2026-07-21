From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] afew: 4.0.1 -> 4.0.2
Date: Tue, 21 Jul 2026 16:00:01 +0000
Message-ID: <544256.c5036216052@nixpkgs.nixlore.dev>
In-Reply-To: <544256@nixpkgs.nixlore.dev>
References: <544256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544256#issuecomment-5036216052
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have a `versionCheckHook`, if you want that checked during check phase instead of in passthru.
