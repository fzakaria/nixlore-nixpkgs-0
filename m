From: "nekohasekai" <nekohasekai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sing-box: support naive outbound
Date: Mon, 02 Mar 2026 00:25:09 +0000
Message-ID: <495515.c3981397880@nixpkgs.nixlore.dev>
In-Reply-To: <495515@nixpkgs.nixlore.dev>
References: <495515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495515#issuecomment-3981397880
X-GitHub-Login: nekohasekai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`with_naive_outbound` is incorrectly marked as non-default. However, it actually is. I will fix this bug in the next release.
