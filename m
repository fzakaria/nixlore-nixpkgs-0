From: "andresilva" <andresilva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aquamarine: 0.10.0 -> 0.11.0
Date: Sun, 26 Apr 2026 21:19:52 +0000
Message-ID: <513663.c4323026609@nixpkgs.nixlore.dev>
In-Reply-To: <513663@nixpkgs.nixlore.dev>
References: <513663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513663#issuecomment-4323026609
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think all of these plugins have been broken since the hyprland update to 0.54 due to API changes (some were broken even before that). AFAIK aquamarine itself shouldn't cause any build issues with plugins. See https://github.com/NixOS/nixpkgs/pull/504639#issuecomment-4149743154 for example.
