From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stirling-pdf: 2.10.1 -> 2.14.2
Date: Fri, 31 Jul 2026 13:17:41 +0000
Message-ID: <547458.c5143277107@nixpkgs.nixlore.dev>
In-Reply-To: <547458@nixpkgs.nixlore.dev>
References: <547458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547458#issuecomment-5143277107
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM mostly, left an extra change request.

Other than that, the jpdfium patch could be a bit more documented, but I have looked through it and now I understand what it's doing exactly. Since it will be going away in a new release in the near future, I am fine with it as-is.
