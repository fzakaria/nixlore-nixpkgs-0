From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: aarch64-darwin: dotnet-sdk 8.0.419 aborts in ICU during `dotnet --info` (breaks wrapped installCheck)
Date: Sat, 04 Apr 2026 02:14:15 +0000
Message-ID: <502224.c4186016346@nixpkgs.nixlore.dev>
In-Reply-To: <502224@nixpkgs.nixlore.dev>
References: <502224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/502224#issuecomment-4186016346
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The fixed work. PR is https://github.com/NixOS/nixpkgs/pull/506470.
