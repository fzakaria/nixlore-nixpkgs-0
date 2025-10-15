From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torch-geometric: 2.6.1 -> 2.7.0
Date: Wed, 15 Oct 2025 09:15:15 +0000
Message-ID: <452192.c3405389144@nixpkgs.nixlore.dev>
In-Reply-To: <452192@nixpkgs.nixlore.dev>
References: <452192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452192#issuecomment-3405389144
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`compressai` is broken on `x86_64-darwin` because of an unrelated dependency failure (`sbcl`).
