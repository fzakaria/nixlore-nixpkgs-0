From: "SystematicError" <SystematicError@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] normcap: fix QT_QPA_PLATFORM
Date: Fri, 24 Apr 2026 10:41:15 +0000
Message-ID: <507133.c4312550704@nixpkgs.nixlore.dev>
In-Reply-To: <507133@nixpkgs.nixlore.dev>
References: <507133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507133#issuecomment-4312550704
X-GitHub-Login: SystematicError
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The failures seem to be stemming from the jeepney python package failing to build.

Relevant issue: https://github.com/NixOS/nixpkgs/issues/493775
Relevant PR: https://github.com/NixOS/nixpkgs/pull/485980
