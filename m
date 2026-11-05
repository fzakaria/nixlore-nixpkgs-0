From: "ProxyVT" <ProxyVT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libplacebo: 7.360.1 -> 7.387.0
Date: Thu, 05 Nov 2026 21:17:54 +0000
Message-ID: <579081.r5792268962@nixpkgs.nixlore.dev>
In-Reply-To: <579081@nixpkgs.nixlore.dev>
References: <579081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579081#pullrequestreview-5792268962
X-GitHub-Login: ProxyVT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Unfortunately, nixpkgs-review-gha crashes on `x86-64-linux` and `aarch64-linux`, and I don't have the resources or hardware to perform a local review.

Since the new version of mpv is already out (#583691), I believe we should push it now. If any dependent packages hit critical build errors or issues, feel free to tag me and we'll look into it together.

Reviewed-by: ProxyVT <ProxyVT@users.noreply.github.com>
