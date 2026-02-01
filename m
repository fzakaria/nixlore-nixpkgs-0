From: "JuliusFreudenberger" <JuliusFreudenberger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-tauri: hook fix darwin builds and add dontTauriFixup documentation
Date: Sun, 01 Feb 2026 14:19:02 +0000
Message-ID: <485921.c3831118043@nixpkgs.nixlore.dev>
In-Reply-To: <485921@nixpkgs.nixlore.dev>
References: <485921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485921#issuecomment-3831118043
X-GitHub-Login: JuliusFreudenberger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I used my WIP derivation which previously was not building on darwin. I am testing using GitHub Actions.
I made a branch for my derivation based on this one and the build ran through for the darwin: https://github.com/JuliusFreudenberger/nixpkgs-build-gha/actions/runs/21563792273
