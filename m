From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cc-wrapper: make availability warnings into errors
Date: Mon, 22 Sep 2025 13:50:46 +0000
Message-ID: <445119.c3319170250@nixpkgs.nixlore.dev>
In-Reply-To: <445119@nixpkgs.nixlore.dev>
References: <445119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445119#issuecomment-3319170250
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added the MoltenVK fixes. MoltenVK was the only package I encountered that had failures due to the way it does checks.
