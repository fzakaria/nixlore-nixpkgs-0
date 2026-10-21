From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/61] nixos: Drop scripted stage 1
Date: Wed, 21 Oct 2026 20:50:49 +0000
Message-ID: <573038.c6326266084@nixpkgs.nixlore.dev>
In-Reply-To: <573038@nixpkgs.nixlore.dev>
References: <573038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573038#issuecomment-6326266084
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Caused minor eval failure in `multipath-tools.tests`. Proposed possible fix as:
- https://github.com/NixOS/nixpkgs/pull/577007
