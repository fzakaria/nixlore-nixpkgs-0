From: "Chaostheorie" <Chaostheorie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] greenlight-stream: init at 2.4.2
Date: Tue, 19 May 2026 18:48:08 +0000
Message-ID: <521460.c4490970513@nixpkgs.nixlore.dev>
In-Reply-To: <521460@nixpkgs.nixlore.dev>
References: <521460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521460#issuecomment-4490970513
X-GitHub-Login: Chaostheorie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The git commit history looks mostly good, please squash all commits into one for the addition of the new package. 

You ticked `Module addition: when adding a new NixOS module` in the PR template, is a module required/planned for this application?

A somewhat open question for me is also why you decided to use the AppImage as base for package and not the upstream source?
