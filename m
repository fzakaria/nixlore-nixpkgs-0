From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dotnet-sdk_11: dotnet 11 breaks all debuggers (to varying degrees) due to faulty patching of symbols from `libunwind` in `libmscordaccore.so`
Date: Thu, 10 Dec 2026 14:16:31 +0000
Message-ID: <563805.c7588902726@nixpkgs.nixlore.dev>
In-Reply-To: <563805@nixpkgs.nixlore.dev>
References: <563805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/563805#issuecomment-7588902726
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does anyone know a simple and ideally automated way to reproduce this?  netcoredbg maybe?  lldb with the dotnet plugins?
