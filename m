From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rectangle: build from source
Date: Mon, 13 Apr 2026 07:46:10 +0000
Message-ID: <509331.c4234677181@nixpkgs.nixlore.dev>
In-Reply-To: <509331@nixpkgs.nixlore.dev>
References: <509331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509331#issuecomment-4234677181
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wow, this is fantastic work, thank you so much! Just two comments:

- `rectangle.src` has a hash mismatch on my machine. On my machine, the hash is `sha256-M/qZo2dWsFQxiBD5ypKh0M7AdHdLkY/rx4Lx01OBSlc=`.
- Given the complexity of the build script, I'm not sure if I can handle future updates, and I wonder if @Intuinewin shares the opinion. Would you like to add yourself as a maintainer of the package?
