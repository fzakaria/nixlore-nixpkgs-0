From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] installIconsHook: init
Date: Wed, 01 Jul 2026 19:16:51 +0000
Message-ID: <527753.r4612230405@nixpkgs.nixlore.dev>
In-Reply-To: <527753@nixpkgs.nixlore.dev>
References: <527753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527753#pullrequestreview-4612230405
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not exactly sure of what name we'd want for this one, but we probably want some key for the nonstandard (EDIT: as in unusual, they are spec compliant) icons that live directly in `$out/share/icons/<name>.png`

`fallback` potentially? 🤷
