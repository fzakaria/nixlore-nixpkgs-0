From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plezy: 1.17.0 -> 1.30.0; darwin support
Date: Sun, 05 Apr 2026 05:00:00 +0000
Message-ID: <506695.c4188289860@nixpkgs.nixlore.dev>
In-Reply-To: <506695@nixpkgs.nixlore.dev>
References: <506695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506695#issuecomment-4188289860
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can Darwin also be built from source in Nix?

It is difficult. I tried to patch buildFlutterPackage to support darwin multiple times without real progress. See issue https://github.com/NixOS/nixpkgs/issues/433310
