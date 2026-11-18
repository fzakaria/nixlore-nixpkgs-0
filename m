From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] markdownfmt: init at 1.1-unstable-2023-10-25
Date: Wed, 18 Nov 2026 21:41:29 +0000
Message-ID: <572543.rc4621245950@nixpkgs.nixlore.dev>
In-Reply-To: <572543.rc4579547667@nixpkgs.nixlore.dev>
References: <572543@nixpkgs.nixlore.dev> <572543.rc4579547667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572543#discussion_r4621245950
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/markdownfmt/package.nix b/pkgs/by-name/ma/markdownfmt/package.nix

You should see the CI output here: https://github.com/NixOS/nixpkgs/actions/runs/42487425036/job/128752349509?pr=572543

To run the test yourself you could use [nixpkgs-vet](https://github.com/NixOS/nixpkgs-vet/wiki/). Usually it is easier to just verify the few checks it does manually.
