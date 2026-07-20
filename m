From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] prismlauncher: 11.0.2 -> 11.0.3
Date: Mon, 20 Jul 2026 16:59:01 +0000
Message-ID: <542844.c5024878936@nixpkgs.nixlore.dev>
In-Reply-To: <542844@nixpkgs.nixlore.dev>
References: <542844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542844#issuecomment-5024878936
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like darwin failures are from the notoriously flaky `ResourceFolderModel` test. Changes LGTM
