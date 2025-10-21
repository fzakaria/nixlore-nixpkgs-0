From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] funkwhale: init dependencies
Date: Tue, 21 Oct 2025 18:20:00 +0000
Message-ID: <453976.c3428613192@nixpkgs.nixlore.dev>
In-Reply-To: <453976@nixpkgs.nixlore.dev>
References: <453976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453976#issuecomment-3428613192
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You might need `__darwinAllowLocalNetworking = true` for typesense.
Not sure about python-ffmpeg.
