From: "mourogurt" <mourogurt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtcreator: Fix wrapper for Gnome environments
Date: Wed, 06 May 2026 13:23:26 +0000
Message-ID: <516030.c4388471094@nixpkgs.nixlore.dev>
In-Reply-To: <516030@nixpkgs.nixlore.dev>
References: <516030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516030#issuecomment-4388471094
X-GitHub-Login: mourogurt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Read nixpkgs docs: wrapGAppsHook to set up gnome hooks and dontWrapGApps to not double wrap application. LGTM. Tested locally - working on my machine. Will approve via gha (if the workflow succeed).
