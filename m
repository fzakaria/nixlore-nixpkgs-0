From: "chrisportela" <chrisportela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openclaw: init at 2026.2.26
Date: Fri, 27 Feb 2026 17:58:51 +0000
Message-ID: <485407.c3974279950@nixpkgs.nixlore.dev>
In-Reply-To: <485407@nixpkgs.nixlore.dev>
References: <485407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485407#issuecomment-3974279950
X-GitHub-Login: chrisportela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

New version. 

- Adds rolldown to nixpkgs to fix build failure introduced upstream. 
- Enabled update-script for easier updating.
- Uncommented vuln warning that was committed on accident during testing new versions
