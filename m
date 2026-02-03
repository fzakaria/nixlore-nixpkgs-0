From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lua-resty-hmac-ffi: init at 0.06-1
Date: Tue, 03 Feb 2026 13:04:55 +0000
Message-ID: <484635.rc2758977880@nixpkgs.nixlore.dev>
In-Reply-To: <484635.rc2758512364@nixpkgs.nixlore.dev>
References: <484635@nixpkgs.nixlore.dev> <484635.rc2758512364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484635#discussion_r2758977880
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/luarocks-packages.csv b/maintainers/scripts/luarocks-packages.csv
> @@ -56,6 +57,7 @@ lua-iconv,,,,7.0.0,,
>  lua-lsp,,,,,,
>  lua-messagepack,,,,,,
>  lua-protobuf,,,,,,lockejan
> +lua-resty-hmac-ffi,https://raw.githubusercontent.com/jkeys089/lua-resty-hmac/master/rockspec/lua-resty-hmac-ffi-0.06-1.rockspec,,,,5.1,"de11n despsyched"

your comment sparked me to read the motivation behind the removal of those teams (which I kept deferring) so thanks ^^ 
In the spirit of the change, would like @de11n confirmation he cares about the package enough to become co-maintainer :)
