From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildMozillaMach: build without local AI dependencies?
Date: Wed, 10 Dec 2025 07:00:07 +0000
Message-ID: <469501.c3635671913@nixpkgs.nixlore.dev>
In-Reply-To: <469501@nixpkgs.nixlore.dev>
References: <469501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/469501#issuecomment-3635671913
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you're building locally, you probably have cudaSupport enabled? There's a separate cache for that.
