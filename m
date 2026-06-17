From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eclipses.eclipse-modeling: 4.39 -> 4.40
Date: Wed, 17 Jun 2026 20:29:30 +0000
Message-ID: <530562.c4735016262@nixpkgs.nixlore.dev>
In-Reply-To: <530562@nixpkgs.nixlore.dev>
References: <530562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530562#issuecomment-4735016262
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

due to the way multiple eclipses are derived from the same JSON file, the bot produces several duplicate PRs; closing this in favor of #530565.
