From: "justDeeevin" <justDeeevin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plasma-login-manager: init at 6.6.0
Date: Tue, 17 Feb 2026 17:01:45 +0000
Message-ID: <491439.c3915910115@nixpkgs.nixlore.dev>
In-Reply-To: <491439@nixpkgs.nixlore.dev>
References: <491439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491439#issuecomment-3915910115
X-GitHub-Login: justDeeevin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently not building. CMake is failing to find PlasmaQuick. I've only been able to find PlasmaQuick under plasma-framework, which is qt5.
