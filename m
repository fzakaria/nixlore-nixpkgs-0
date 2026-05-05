From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] python3Packages.openwakeword: init at 0.6.0
Date: Tue, 05 May 2026 18:05:11 +0000
Message-ID: <516731.rc3190558208@nixpkgs.nixlore.dev>
In-Reply-To: <516731@nixpkgs.nixlore.dev>
References: <516731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516731#discussion_r3190558208
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openwakeword/default.nix b/pkgs/development/python-modules/openwakeword/default.nix
> @@ -0,0 +1,79 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "An open-source audio wake word detection library";
> +    homepage = "https://github.com/dscripka/openWakeWord";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ ZachDavies ];
> +  };
> +}

```suggestion
})
```
