From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prettier-plugin-tailwindcss: init at 0.7.2
Date: Thu, 12 Feb 2026 11:50:54 +0000
Message-ID: <478435.rc2798443224@nixpkgs.nixlore.dev>
In-Reply-To: <478435.patch.4df4ce11f7e5@nixpkgs.nixlore.dev>
References: <478435@nixpkgs.nixlore.dev> <478435.patch.4df4ce11f7e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478435#discussion_r2798443224
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prettier-plugin-tailwindcss/package.nix b/pkgs/by-name/pr/prettier-plugin-tailwindcss/package.nix

```suggestion
    homepage = "https://github.com/tailwindlabs/prettier-plugin-tailwindcss";
    changelog = "https://github.com/tailwindlabs/prettier-plugin-tailwindcss/releases/tag/v${finalAttrs.version}";
```
