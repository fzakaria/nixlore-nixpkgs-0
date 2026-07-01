From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onlyoffice-documentserver: use icu78
Date: Wed, 01 Jul 2026 07:55:53 +0000
Message-ID: <537160.c4851751892@nixpkgs.nixlore.dev>
In-Reply-To: <537160@nixpkgs.nixlore.dev>
References: <537160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537160#issuecomment-4851751892
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Beware that on the current staging-next https://github.com/NixOS/nixpkgs/pull/535855 nodejs uses icu 77 again 🤕   So after this merges, I expect we revert it on staging-next.
