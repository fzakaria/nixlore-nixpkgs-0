From: "ReeSilva" <ReeSilva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6.qtbase: fix darwin permissions for statically linked plugins
Date: Mon, 15 Jun 2026 12:48:40 +0000
Message-ID: <530890.c4708079646@nixpkgs.nixlore.dev>
In-Reply-To: <530890@nixpkgs.nixlore.dev>
References: <530890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530890#issuecomment-4708079646
X-GitHub-Login: ReeSilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue also affects qutebrowser in Mac, and use `09061f748ee21f68a089cd5d91ec1859cd93d0be` for nixpkgs does solve the issue too, as instructed by @n8henrie
