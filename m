From: "dschrempf" <dschrempf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.ws-butler: avoid `fetchFromSavannah`
Date: Thu, 08 Jan 2026 15:58:28 +0000
Message-ID: <477666.c3724523173@nixpkgs.nixlore.dev>
In-Reply-To: <477666@nixpkgs.nixlore.dev>
References: <477666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477666#issuecomment-3724523173
X-GitHub-Login: dschrempf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have replaced the override with the one fixing the URL. Building works for me, even with `--rebuild`. I will go ahead and update the URL also on MELPA.
