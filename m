From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vaporizer2: init at 3.5.0-unstable-2024-09-14
Date: Thu, 18 Sep 2025 14:11:05 +0000
Message-ID: <442953.rc2359520350@nixpkgs.nixlore.dev>
In-Reply-To: <442953.patch.2d31447b2525@nixpkgs.nixlore.dev>
References: <442953@nixpkgs.nixlore.dev> <442953.patch.2d31447b2525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442953#discussion_r2359520350
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/va/vaporizer2/package.nix b/pkgs/by-name/va/vaporizer2/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +  '';
> +
> +  meta = {
> +    description = "Wavetable synthesizer";
> +    longDescription = ''
> +      Hybrid wavetable additive / subtractive VST / AU / AAX synthesizer / sampler workstation plugin
> +    '';
> +    homepage = "https://github.com/VASTDynamics/Vaporizer2";

```suggestion
    homepage = "https://www.vast-dynamics.com/?q=Vaporizer2";
```
