From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tauon: build and bundle lrclib-solver
Date: Mon, 18 May 2026 15:53:36 +0000
Message-ID: <521432.rc3260265951@nixpkgs.nixlore.dev>
In-Reply-To: <521432@nixpkgs.nixlore.dev>
References: <521432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521432#discussion_r3260265951
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tauon/0001-add-Cargo.lock.patch b/pkgs/by-name/ta/tauon/0001-add-Cargo.lock.patch
> @@ -0,0 +1,252 @@
> [...]
> + 1 file changed, 233 insertions(+)
> + create mode 100644 Cargo.lock
> +
> +diff --git a/Cargo.lock b/Cargo.lock
> +new file mode 100644
> +index 00000000..874aa218
> +--- /dev/null
> ++++ b/Cargo.lock

Please just copy the plain file. That's easier than adding the entire file via a patch.
