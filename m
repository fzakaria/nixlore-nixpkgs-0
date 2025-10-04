From: "andre4ik3" <andre4ik3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cockpit: 347 -> 348
Date: Sat, 04 Oct 2025 05:36:48 +0000
Message-ID: <448451.c3367924687@nixpkgs.nixlore.dev>
In-Reply-To: <448451@nixpkgs.nixlore.dev>
References: <448451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448451#issuecomment-3367924687
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tests look to be a little flakey, they were failing on a slower VM due to a timeout on curl. But on a faster bare metal machine they succeeded.
