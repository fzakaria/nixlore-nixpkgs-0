From: "Kiyotoko" <Kiyotoko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.oracle.oracle-java: init at 24.1.2
Date: Tue, 14 Oct 2025 21:24:03 +0000
Message-ID: <452061.rc2430512297@nixpkgs.nixlore.dev>
In-Reply-To: <452061.rc2430484205@nixpkgs.nixlore.dev>
References: <452061@nixpkgs.nixlore.dev> <452061.rc2430484205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452061#discussion_r2430512297
X-GitHub-Login: Kiyotoko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
> @@ -6,6 +6,7 @@
>    config,
>    fetchurl,
>    jdk,
> +  jdk24,

Yes, you are right. I am currently just irritated why it can not find jdk24. Because I don't think that I will be able to find it out today, I converted it to a draft for now.
