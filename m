From: "joostn" <joostn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluida-lv2: new package (FluidSynth as an LV2 plugin)
Date: Mon, 15 Dec 2025 11:55:29 +0000
Message-ID: <457790.c3655224805@nixpkgs.nixlore.dev>
In-Reply-To: <457790@nixpkgs.nixlore.dev>
References: <457790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457790#issuecomment-3655224805
X-GitHub-Login: joostn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Renamed package name to 'fluida-lv2'. Upstream is named 'Fluida.lv2', so this seems the most appropriate.
- Sorted attributes alphabetically
- Use mktemp to create the temporary installation folder
