From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] windows.sdk: init at 17.14.9+36310.24.-july.2025-
Date: Tue, 29 Jul 2025 16:07:26 +0000
Message-ID: <429005.c3133175774@nixpkgs.nixlore.dev>
In-Reply-To: <429005@nixpkgs.nixlore.dev>
References: <429005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429005#issuecomment-3133175774
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The whole point is that you don't need mingw. Look at the passthru test to see how it is used.
> 
> There are arm SDKs but they are only available in old versions. For some reason the new ones are missing bits.

Well I can't seem to run a nix build or run to run your test it's not available under `windows.msvc-sdk.tests` either I am getting something wrong or it has issues.
