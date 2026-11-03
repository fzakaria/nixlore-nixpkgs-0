From: "kleinbem" <kleinbem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] claude-desktop: init at 4.4212.0
Date: Tue, 03 Nov 2026 17:27:57 +0000
Message-ID: <537215.c6610905381@nixpkgs.nixlore.dev>
In-Reply-To: <537215@nixpkgs.nixlore.dev>
References: <537215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537215#issuecomment-6610905381
X-GitHub-Login: kleinbem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've opened a PR against @minegameYTB's branch (minegameYTB/nixpkgs#2) updating the package to 4.4212.0 and simplifying the FHS wrapper architecture (bundled virtiofsd fallback without ASAR patching, Ozone Wayland flags, and passing nixpkgs-vet).
