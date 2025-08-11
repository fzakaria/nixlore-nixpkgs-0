From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build(deps): bump actions/download-artifact from 4 to 5
Date: Mon, 11 Aug 2025 15:25:30 +0000
Message-ID: <432841.r3106415060@nixpkgs.nixlore.dev>
In-Reply-To: <432841@nixpkgs.nixlore.dev>
References: <432841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432841#pullrequestreview-3106415060
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The breaking change in here does not affect us, because we're not downloading artifacts by ID - at least not via this action.

Reviewed-by: wolfgangwalther <wolfgangwalther@users.noreply.github.com>
