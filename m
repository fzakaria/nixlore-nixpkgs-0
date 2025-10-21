From: "Bazinga9000" <Bazinga9000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lovely-injector: 0.7.1 -> 0.8.0
Date: Tue, 21 Oct 2025 20:56:19 +0000
Message-ID: <446993.c3429523450@nixpkgs.nixlore.dev>
In-Reply-To: <446993@nixpkgs.nixlore.dev>
References: <446993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446993#issuecomment-3429523450
X-GitHub-Login: Bazinga9000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ❌ 1 package failed to build:
>
>    balatro


`balatro` failing to build is expected in the github action because it doesn't have access to unfree `Balatro.exe`. It builds and works locally.
