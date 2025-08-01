From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zoom-us: reintroduce `unset QT_PLUGIN_PATH`
Date: Fri, 01 Aug 2025 10:15:22 +0000
Message-ID: <429903.c3144034888@nixpkgs.nixlore.dev>
In-Reply-To: <429903@nixpkgs.nixlore.dev>
References: <429903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429903#issuecomment-3144034888
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess we should backport this to NixOS 25.05, as https://github.com/NixOS/nixpkgs/issues/429341 suggests the removal of the `unset` also caused problems there.
