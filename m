From: "dabao1955" <dabao1955@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruri: 3.8 -> 3.9.1
Date: Sun, 17 Aug 2025 07:05:20 +0000
Message-ID: <434384.c3194183276@nixpkgs.nixlore.dev>
In-Reply-To: <434384@nixpkgs.nixlore.dev>
References: <434384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434384#issuecomment-3194183276
X-GitHub-Login: dabao1955
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If you don't specify `DESTINATION`, then the files will be installed under respective subdirectories such as /bin or /lib under `CMAKE_INSTALL_PREFIX` which is the standard behavior.
> 
> I don't see why not deviating from the standard, customizable behavior is a problem. Could you elaborate?
> 
> https://cmake.org/cmake/help/latest/command/install.html#common-options https://cmake.org/cmake/help/latest/variable/CMAKE_INSTALL_PREFIX.html#cmake-install-prefix

I see.
