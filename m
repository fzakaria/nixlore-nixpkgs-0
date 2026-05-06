From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tests.eval: init
Date: Wed, 06 May 2026 12:16:58 +0000
Message-ID: <477760.rc3195321330@nixpkgs.nixlore.dev>
In-Reply-To: <477760.patch.17cb143b8e44@nixpkgs.nixlore.dev>
References: <477760@nixpkgs.nixlore.dev> <477760.patch.17cb143b8e44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477760#discussion_r3195321330
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/eval/default.nix b/pkgs/test/eval/default.nix

Could we specify the tests solely with the Nix expression and limit the Bash part to test driver implementation?

(Commenting on a file is not working on newly-created file due to a GitHub bug. See https://github.com/orgs/community/discussions/182495)
