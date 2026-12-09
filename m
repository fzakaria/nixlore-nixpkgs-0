From: "David-Moody" <David-Moody@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [26.05] nextflow: 25.10.2 -> 25.10.6, fix CVE-2026-48722
Date: Wed, 09 Dec 2026 02:07:10 +0000
Message-ID: <563884.c7537802087@nixpkgs.nixlore.dev>
In-Reply-To: <563884@nixpkgs.nixlore.dev>
References: <563884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563884#issuecomment-7537802087
X-GitHub-Login: David-Moody
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Due to the new CVE in issue: https://github.com/NixOS/nixpkgs/issues/599274, this is now no longer needed as will need to update to > 26.10.7. CVEs are of similar severity, so not useful to merge this older one now.
