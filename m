From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxHeaders: fix build on 32-bit systems with 64-bit inodes
Date: Sat, 02 Aug 2025 07:59:27 +0000
Message-ID: <430291.r3080954869@nixpkgs.nixlore.dev>
In-Reply-To: <430291@nixpkgs.nixlore.dev>
References: <430291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430291#pullrequestreview-3080954869
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Seems like a fine thing to do, although we'll be able to revert it when we have https://github.com/NixOS/nixpkgs/pull/420063.
