From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-webui: patch imports for langchain v1
Date: Fri, 21 Nov 2025 20:52:10 +0000
Message-ID: <463538.c3564557359@nixpkgs.nixlore.dev>
In-Reply-To: <463538@nixpkgs.nixlore.dev>
References: <463538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463538#issuecomment-3564557359
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Correction: let's rename this PR as "open-webui.tests: patch imports for langchain v1" and file upstream if you can.

Just saw your edit. Are you sure the rename makes sense? I'm not making a change to the tests but to the open-webui derivation itself. The tests failing is only a symptom of the underlying problem with open-webui.
