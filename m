From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] n-m3u8dl-re: fix meta.changelog
Date: Fri, 31 Jul 2026 00:29:58 +0000
Message-ID: <547582.r4824351899@nixpkgs.nixlore.dev>
In-Reply-To: <547582@nixpkgs.nixlore.dev>
References: <547582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547582#pullrequestreview-4824351899
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nix-init` actually does `${finalAttrs.src.tag}` in such cases. IDK what the preferred way actually is.

Reviewed-by: SandaruKasa <SandaruKasa@users.noreply.github.com>
