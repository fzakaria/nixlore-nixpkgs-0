From: "antonmosich" <antonmosich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pimsync: 0.5.9 -> 0.5.10
Date: Sat, 20 Jun 2026 19:14:53 +0000
Message-ID: <533689.c4759728691@nixpkgs.nixlore.dev>
In-Reply-To: <533689@nixpkgs.nixlore.dev>
References: <533689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533689#issuecomment-4759728691
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that this update is breaking my (home-manager) configuration, because the `type` directive needs to be the first directive in a storage block.
