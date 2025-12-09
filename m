From: "typedrat" <typedrat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdePackages.dolphin: crash on start
Date: Tue, 09 Dec 2025 23:50:46 +0000
Message-ID: <465801.c3634760989@nixpkgs.nixlore.dev>
In-Reply-To: <465801@nixpkgs.nixlore.dev>
References: <465801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/465801#issuecomment-3634760989
X-GitHub-Login: typedrat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was caused by the in-repo flake for Vicinae being broken.
