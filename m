From: "74k1" <74k1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/open-webui: try to fix the database readonly issue
Date: Wed, 06 Aug 2025 09:16:38 +0000
Message-ID: <431395.r3091549861@nixpkgs.nixlore.dev>
In-Reply-To: <431395@nixpkgs.nixlore.dev>
References: <431395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431395#pullrequestreview-3091549861
X-GitHub-Login: 74k1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Attribute `statedir` is missing. You probably meant to write `stateDir`.
