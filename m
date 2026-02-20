From: "Nivalux" <Nivalux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] synology-drive-client: test added
Date: Fri, 20 Feb 2026 14:30:27 +0000
Message-ID: <480057.c3935215523@nixpkgs.nixlore.dev>
In-Reply-To: <480057@nixpkgs.nixlore.dev>
References: <480057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480057#issuecomment-3935215523
X-GitHub-Login: Nivalux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I removed the integration test for a more light weight alternative.
Running it does validate, that the background process of the `synology-drive-client` is running.
