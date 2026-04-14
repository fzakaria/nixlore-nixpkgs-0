From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vivaldi: fix Vulkan ICD discovery
Date: Tue, 14 Apr 2026 02:27:22 +0000
Message-ID: <509225.r4102995053@nixpkgs.nixlore.dev>
In-Reply-To: <509225@nixpkgs.nixlore.dev>
References: <509225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509225#pullrequestreview-4102995053
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM. However, due to some issues with the NVIDIA driver on my laptop, it is using llvmpipe, so I cannot fully test it. But Chrome uses a similar approach, so this should not be a proble

Reviewed-by: wineee <wineee@users.noreply.github.com>
