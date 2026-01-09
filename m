From: "kkkykin" <kkkykin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: litellm: missing prisma client
Date: Fri, 09 Jan 2026 02:43:51 +0000
Message-ID: <432925.c3726800263@nixpkgs.nixlore.dev>
In-Reply-To: <432925@nixpkgs.nixlore.dev>
References: <432925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/432925#issuecomment-3726800263
X-GitHub-Login: kkkykin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With dbeecham's hint I managed to solve the issue (helped by gpt :).
If it helps anyone later, you can also refer to my NixOS module here:
https://github.com/kkkykin/nix-config/blob/main/modules/nixos/litellm.nix
