From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/mango: rename from mangowc
Date: Wed, 08 Jul 2026 04:14:36 +0000
Message-ID: <539030.rc3541164038@nixpkgs.nixlore.dev>
In-Reply-To: <539030.patch.2822a3accefa@nixpkgs.nixlore.dev>
References: <539030@nixpkgs.nixlore.dev> <539030.patch.2822a3accefa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539030#discussion_r3541164038
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2605.section.md b/nixos/doc/manual/release-notes/rl-2605.section.md
> @@ -84,7 +84,7 @@
>  
>  - [PdfDing](https://www.pdfding.com/), manage, view and edit your PDFs seamlessly on all your devices wherever you are. Available as [services.pdfding](#opt-services.pdfding.enable).
>  
> -- [mangowc](https://github.com/DreamMaoMao/mangowc), a lightweight and feature-rich Wayland compositor based on dwl. Available as [programs.mangowc](#opt-programs.mangowc.enable).
> +- [mango](https://github.com/mangowm/mango), a lightweight and feature-rich Wayland compositor based on dwl. Available as [programs.mango](#opt-programs.mango.enable).

Do we plan to backport this? If not, we shouldn't change the release notes.
