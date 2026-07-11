From: "taranarmo" <taranarmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] databricks-cli: 1.2.1 -> 1.7.0
Date: Sat, 11 Jul 2026 09:53:29 +0000
Message-ID: <530725.c4944582346@nixpkgs.nixlore.dev>
In-Reply-To: <530725@nixpkgs.nixlore.dev>
References: <530725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530725#issuecomment-4944582346
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as I understand, the 0.290.2 which is now in 26.05 doesn't have this CVE thus we can skip backporting (otherwise we'll bring breaking changes introduced in 1.x into 26.05)
