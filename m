From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dotnet-sdk_11: dotnet 11 breaks all debuggers (to varying degrees) due to faulty patching of symbols from `libunwind` in `libmscordaccore.so`
Date: Wed, 16 Sep 2026 16:37:14 +0000
Message-ID: <563805.c5701030205@nixpkgs.nixlore.dev>
In-Reply-To: <563805@nixpkgs.nixlore.dev>
References: <563805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/563805#issuecomment-5701030205
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this also broken with the binary sdk (`dotnetCorePackages.sdk_11_0-bin`)?
