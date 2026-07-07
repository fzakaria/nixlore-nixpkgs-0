From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nitrokey-app2: 2.5.2 -> 2.7.1
Date: Tue, 07 Jul 2026 20:06:42 +0000
Message-ID: <539029.c4908188572@nixpkgs.nixlore.dev>
In-Reply-To: <539029@nixpkgs.nixlore.dev>
References: <539029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539029#issuecomment-4908188572
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As with the previous PR [#500609 (review)](https://github.com/NixOS/nixpkgs/pull/500609#pullrequestreview-3991265051), this must not be merged, because the `nitrokey` dependency is not satisfied with the proper version.
> 
> Upstream [clarified](https://github.com/Nitrokey/nitrokey-sdk-py/issues/124#issuecomment-4487976571) that we should still wait with the update and that they intend to release a stable nitrokey-sdk-py in the next weeks.

Then just mark the PR as draft and leave it open, so the bot does not create a new one.
