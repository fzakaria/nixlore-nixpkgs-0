From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] rustplatform.cargoSetupHook: force common system libs
Date: Tue, 06 Oct 2026 16:37:22 +0000
Message-ID: <537108.c6020889004@nixpkgs.nixlore.dev>
In-Reply-To: <537108@nixpkgs.nixlore.dev>
References: <537108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537108#issuecomment-6020889004
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good thing I did more testing as currently due to a typo it does nothing. `preConfigureHook` -> `preConfigureHooks`
