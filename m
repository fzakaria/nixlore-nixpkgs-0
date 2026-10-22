From: "colepearson27" <colepearson27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neuro-karaoke-wrapper: init at 1.8.1
Date: Thu, 22 Oct 2026 18:34:08 +0000
Message-ID: <564974.rc4352090673@nixpkgs.nixlore.dev>
In-Reply-To: <564974.rc4351769147@nixpkgs.nixlore.dev>
References: <564974@nixpkgs.nixlore.dev> <564974.rc4351769147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564974#discussion_r4352090673
X-GitHub-Login: colepearson27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/neuro-karaoke-wrapper/package.nix b/pkgs/by-name/ne/neuro-karaoke-wrapper/package.nix

On second thought strictDeps might not be required, I would add both and see if the next reviewer says anything about needing it or not.
