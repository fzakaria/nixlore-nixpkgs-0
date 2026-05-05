From: "hetraeus" <hetraeus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] morphe-cli: init at 1.9.0
Date: Tue, 05 May 2026 18:40:40 +0000
Message-ID: <486632.c4382023895@nixpkgs.nixlore.dev>
In-Reply-To: <486632@nixpkgs.nixlore.dev>
References: <486632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486632#issuecomment-4382023895
X-GitHub-Login: hetraeus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Added the notice
- dropped let block
- added libGL and wrapGAppsHook3 to use the new GUI. It works and does patch successfully, ~~but freezes after that~~ seems to work fine
