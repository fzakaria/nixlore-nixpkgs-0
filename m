From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go_1_{24,25}: Fully bootstrap from source on supported platforms
Date: Fri, 22 Aug 2025 01:01:14 +0000
Message-ID: <435345.c3212605958@nixpkgs.nixlore.dev>
In-Reply-To: <435345@nixpkgs.nixlore.dev>
References: <435345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435345#issuecomment-3212605958
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Honestly not happy with adding all of this just for bootstrap on linux but I suppose a small benefit of needing to keep the binary bootstrap for other platforms is that it'll be simple to switch linux back.
