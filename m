From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] widelands: 1.3 -> 1.3.1
Date: Mon, 06 Jul 2026 04:48:15 +0000
Message-ID: <492904.c4889181286@nixpkgs.nixlore.dev>
In-Reply-To: <492904@nixpkgs.nixlore.dev>
References: <492904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492904#issuecomment-4889181286
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It has empty `hydraPlatforms` because it contains a lot of assets (which would take up cache space) for not that long of a build.
