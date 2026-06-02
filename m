From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Incus: Nil-Pointer Dereference via S3 Bucket Import
Date: Tue, 02 Jun 2026 19:38:33 +0000
Message-ID: <518012.c4606376852@nixpkgs.nixlore.dev>
In-Reply-To: <518012@nixpkgs.nixlore.dev>
References: <518012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/518012#issuecomment-4606376852
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `incus-lts` package on nixos-25.11 package has now been marked as vulnerable: #527134

The recommendation is to update to either 7.0 (which is even available via the `incus` package on nixos-25.11) or update to 26.05 and get 7.0 or 7.1 there.
