From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.wandb: 0.25.1 -> 0.26.0
Date: Sat, 18 Apr 2026 09:46:30 +0000
Message-ID: <509750.c4273365422@nixpkgs.nixlore.dev>
In-Reply-To: <509750@nixpkgs.nixlore.dev>
References: <509750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509750#issuecomment-4273365422
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm targeting `staging-next` because it has `protobuf` 34.1, and `wandb` is incompatible with 34.0 (on `master`).
