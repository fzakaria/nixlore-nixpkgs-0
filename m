From: "Stebalien" <Stebalien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: calibre has a Path Traversal Leading to Arbitrary File Corruption and Code Execution
Date: Fri, 13 Feb 2026 15:30:12 +0000
Message-ID: <488052.c3897831381@nixpkgs.nixlore.dev>
In-Reply-To: <488052@nixpkgs.nixlore.dev>
References: <488052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/488052#issuecomment-3897831381
X-GitHub-Login: Stebalien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sempiternal-aurora I tried that first but it's not simple as several of calibre's dependencies use python internally and need their own overrides.
