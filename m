From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libreoffice: 26.2.1.2, 25.8.5.2 -> 26.2.5.2
Date: Tue, 11 Aug 2026 01:51:45 +0000
Message-ID: <551328.c5248120227@nixpkgs.nixlore.dev>
In-Reply-To: <551328@nixpkgs.nixlore.dev>
References: <551328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551328#issuecomment-5248120227
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A typical example of auto-formatter damage to semantics: sorting aliases alphabetically destroys the fact that `-qt` has a different kind of meaning than `-fresh`/`-still`/`-stable`
