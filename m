From: "arthsmn" <arthsmn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] azahar: 2122.1 -> 2123.1
Date: Tue, 19 Aug 2025 22:37:44 +0000
Message-ID: <434282.c3202505267@nixpkgs.nixlore.dev>
In-Reply-To: <434282@nixpkgs.nixlore.dev>
References: <434282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434282#issuecomment-3202505267
X-GitHub-Login: arthsmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@marcin-serwin this update isn't working, it seems that this zstd_seekable is the problem. Maybe we need to get this in nixpkgs before updating.
