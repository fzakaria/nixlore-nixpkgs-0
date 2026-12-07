From: "MicroTransactionsMatterToo" <MicroTransactionsMatterToo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dotnet-sdk_11: dotnet 11 breaks all debuggers (to varying degrees) due to faulty patching of symbols from `libunwind` in `libmscordaccore.so`
Date: Mon, 07 Dec 2026 01:48:30 +0000
Message-ID: <563805.c7469219246@nixpkgs.nixlore.dev>
In-Reply-To: <563805@nixpkgs.nixlore.dev>
References: <563805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/563805#issuecomment-7469219246
X-GitHub-Login: MicroTransactionsMatterToo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would be good to get this fixed now that dotnet 11 is out of preview, it doesn't seem to have been fixed in the interim. Using the binary version of the SDK continues to work fine
