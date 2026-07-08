From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] media-downloader: add more extraPackages
Date: Wed, 08 Jul 2026 16:09:39 +0000
Message-ID: <517753.c4916805528@nixpkgs.nixlore.dev>
In-Reply-To: <517753@nixpkgs.nixlore.dev>
References: <517753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517753#issuecomment-4916805528
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doesn't this require `wget2` instead of `wget` https://github.com/mhogomchungu/media-downloader/blob/185fbe912fa021f14209d6cc52c74a9e84c5edcd/extensions/wget.json#L54? Does not providing `lux` or `quickjs` restrict any features?
