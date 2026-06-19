From: "mfed3" <mfed3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/llama-cpp: Failed to create //.cache for shader cache (Read-only file system)---disabling.
Date: Fri, 19 Jun 2026 17:29:42 +0000
Message-ID: <441531.c4753607661@nixpkgs.nixlore.dev>
In-Reply-To: <441531@nixpkgs.nixlore.dev>
References: <441531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/441531#issuecomment-4753607661
X-GitHub-Login: mfed3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the fix here. For whoever is going back in and editing the wiki, might want to take note on the section right above it, as some of those params changed. 26.05 uses modelsPreset = { and unstable now uses settings = {.
