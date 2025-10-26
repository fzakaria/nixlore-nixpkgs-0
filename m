From: "alois31" <alois31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lixPackageSets.lix_2_94: init at 2.94.0, lixPackageSets.git: 2.94.0-pre-20251018_6e2edbff930d -> 2.95.0-pre-20251121_b707403a3080
Date: Sun, 26 Oct 2025 08:50:07 +0000
Message-ID: <455756.c3448221147@nixpkgs.nixlore.dev>
In-Reply-To: <455756@nixpkgs.nixlore.dev>
References: <455756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455756#issuecomment-3448221147
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The static build failure due to a dependency issue is not new. Fixing that issue (https://github.com/NixOS/nixpkgs/pull/455309) also fixes the static build of the new version.
