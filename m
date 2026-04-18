From: "azban" <azban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mkYaziPlugin: Allow to specify dependencies
Date: Sat, 18 Apr 2026 21:27:40 +0000
Message-ID: <511091.c4274594188@nixpkgs.nixlore.dev>
In-Reply-To: <511091@nixpkgs.nixlore.dev>
References: <511091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/511091#issuecomment-4274594188
X-GitHub-Login: azban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, you can just set `buildInputs` for each plugin with the code as-is to install the binaries.
