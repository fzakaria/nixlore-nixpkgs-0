From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] seaweedfs: 4.24 -> 4.31
Date: Fri, 05 Jun 2026 11:46:53 +0000
Message-ID: <528356.c4631272735@nixpkgs.nixlore.dev>
In-Reply-To: <528356@nixpkgs.nixlore.dev>
References: <528356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528356#issuecomment-4631272735
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting a hash mismatch on darwin, specifically with the seaweedfs-4.31-go-modules

```
         specified: sha256-u4W0UCjIOvqzIXksWRAyXslscXAMei6J0TB37b40Jw0=
            got:    sha256-eB5fkFDGOqw4q2iHe4acLfIx2/a1Ys1EmARGX/vIN84=
```
