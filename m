From: "piotrkwiecinski" <piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpExtensions.opentelemetry: 1.3.1 -> 1.4.2
Date: Sun, 04 Oct 2026 21:28:59 +0000
Message-ID: <542833.rc4179396173@nixpkgs.nixlore.dev>
In-Reply-To: <542833.rc4179361039@nixpkgs.nixlore.dev>
References: <542833@nixpkgs.nixlore.dev> <542833.rc4179361039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542833#discussion_r4179396173
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/opentelemetry/default.nix b/pkgs/development/php-packages/opentelemetry/default.nix
> @@ -15,7 +15,7 @@ buildPecl rec {
>      owner = "open-telemetry";
>      repo = "opentelemetry-php-instrumentation";
>      rev = version;

I'll PR it after this is merged. As this one is from r-ryantm
