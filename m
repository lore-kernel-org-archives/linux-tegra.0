Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796387360;
	b=ZZ957QQGz4SQuEmmAeK7qdNIvJ5pMywwDymP3MYxjdlQGyO42vhWwSNwrqUXPb8lFk7u
	 wlMWDq4cvhxt/UGeqfK7ZMC35/uKNTARSN3jb39eZov8cE2VIQggPFg0r7UWnSptVK9Qg
	 wf/ZGOrI3ZILTItYO8l4I/ti7QZqVfG0ewoYKJmDx1z5+P5Lxe8xgjFBF6RScquUfwpC0
	 +STS3uZSQjh2Q7lhxgKt91Ym3oAvUDcOL0oXqEKJdpqKKq58eogwZUBBmWfXWXi2gyd91
	 2EWsSqXRL4BT/PNFT0vtqBjmmEg4jq38a0miegey2gNSmOtVbk2QSkheIbvaClTVD7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796387360;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=gecEkEYd/c9fLzub6Ub7ydO7gRhwEk9SHB5EEfARQ7s=;
	b=Z4KM1ToAcAjxZhTg4IQLsIAIJa+YBEykUagJ8RdysdXJHvXn6z54Z9sQmLUhORbH602c
	 FMIlwxvEKccZLevVd3Xcx+WatSb8diHFRbVijmui4KF/o6hAe1vAOZk/vrFm1cSQVoraV
	 vCiWfEMf1wFoSii4kvSwD9B0Y4Iu/EUOh0PnaN/Fxe9XhzcODLAR10RmFPvhzRiFhrclT
	 pJz4BCSBAggWkL2bSkbpTJ8aWmLlTyzWNPQeRf/Vh8ecsOGm3ZF4L4QheayIS5ZNt4TW4
	 GVIGlr3pT2IyDL9eBcRQUdcit+DS1QFGCFMDLTo0jF7SzZcQ97/AZKVuNUcY45Zw/8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="a9bFb/HC";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADA2C606A337;
	Fri,  4 Dec 2026 12:29:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a9bFb/HC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C603E1F00933;
	Fri,  4 Dec 2026 12:29:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796387360;
	bh=gecEkEYd/c9fLzub6Ub7ydO7gRhwEk9SHB5EEfARQ7s=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=a9bFb/HCOdHuBjDJdkdLTmJqpx583Th/NDVQurtBlgiUuhw8VlxDpVlDoZsWSy5hz
	 cv5psuEO/u8KI6aRBdYFU559QuLZ55Y8vYs6u9oJH//HHbVYOvgbJ8v3AShyWirz5g
	 MhlnB4HYxot5joTo/kmFWnf79/aYRelaUwgITlysXLdedheEuMECebRzJOjVAvtD/e
	 RiiuPlf5s7PlFZr2sWWoB1QAn9XjWJRcoTjbdlWc7ghCqmD95N2sCCdTV7oUIlZJ3C
	 44v0ybiVrgkKWobqJdzTTYmvPISAzugG411LhQxv8h+axYI+xH0PbpvPulKjgWDtRC
	 V1gQNUZWU+5RQ==
Date: Fri, 4 Dec 2026 13:29:17 +0100
From: Thierry Reding <thierry.reding@kernel.org>
To: phucduc.bui@gmail.com
Cc: Mark Brown <broonie@kernel.org>, 
	Jonathan Hunter <jonathanh@nvidia.com>, Liam Girdwood <lgirdwood@gmail.com>, 
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, Sheetal <sheetal@nvidia.com>, 
	Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>, Takashi Sakamoto <o-takashi@sakamocchi.jp>, 
	Kees Cook <kees+treewide@kernel.org>, u.kleine-koenig@baylibre.com, Danilo Krummrich <dakr@kernel.org>, 
	Rosen Penev <rosenp@gmail.com>, Piyush Patle <piyushpatle228@gmail.com>, 
	Chen Ni <nichen@iscas.ac.cn>, HyeongJun An <sammiee5311@gmail.com>, 
	Anupama Kunkulagunta <akunkulagunt@nvidia.com>, Peter Ujfalusi <peter.ujfalusi@linux.intel.com>, 
	Bjorn Helgaas <bhelgaas@google.com>, linux-tegra@vger.kernel.org, linux-sound@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 00/11] ASoC: tegra: Use devm_pm_runtime_enable()
Message-ID: <axKyFuX6XbvMc7m1@orome>
References: <20261204112220.63695-1-phucduc.bui@gmail.com>
X-Mailing-List: linux-tegra@vger.kernel.org
List-Id: <linux-tegra.vger.kernel.org>
List-Post: <mailto:linux-tegra@vger.kernel.org>
List-Help: <mailto:linux-tegra+help@vger.kernel.org>
List-Subscribe: <mailto:linux-tegra+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-tegra+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-tegra+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="7arsxgg3gh546iuv"
Content-Disposition: inline
In-Reply-To: <20261204112220.63695-1-phucduc.bui@gmail.com>


--7arsxgg3gh546iuv
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH 00/11] ASoC: tegra: Use devm_pm_runtime_enable()
MIME-Version: 1.0

On Fri, Dec 04, 2026 at 06:22:09PM +0700, phucduc.bui@gmail.com wrote:
> From: bui duc phuc <phucduc.bui@gmail.com>
>=20
> Hi all,
>=20
> Use devm_pm_runtime_enable() in the Tegra drivers and drop
> the corresponding remove callbacks.
>=20
> Compile-tested only.
>=20
> Best regards,
> Phuc
>=20
> bui duc phuc (11):
>   ASoC: tegra: asrc: Use devm_pm_runtime_enable()
>   ASoC: tegra: tegra186_dspk: Use devm_pm_runtime_enable()
>   ASoC: tegra: tegra210_adx: Use devm_pm_runtime_enable()
>   ASoC: tegra: tegra210_ahub: Use devm_pm_runtime_enable()
>   ASoC: tegra: tegra210_amx: Use devm_pm_runtime_enable()
>   ASoC: tegra: tegra210_dmic: Use devm_pm_runtime_enable()
>   ASoC: tegra: tegra210_i2s: Use devm_pm_runtime_enable()
>   ASoC: tegra: tegra210_mixer: Use devm_pm_runtime_enable()
>   ASoC: tegra: tegra210_mvc: Use devm_pm_runtime_enable()
>   ASoC: tegra: tegra210_ope: Use devm_pm_runtime_enable()
>   ASoC: tegra: tegra210_sfc: Use devm_pm_runtime_enable()
>=20
>  sound/soc/tegra/tegra186_asrc.c  | 12 ++++--------
>  sound/soc/tegra/tegra186_dspk.c  | 12 ++++--------
>  sound/soc/tegra/tegra210_adx.c   | 12 ++++--------
>  sound/soc/tegra/tegra210_ahub.c  | 16 +++++-----------
>  sound/soc/tegra/tegra210_amx.c   | 12 ++++--------
>  sound/soc/tegra/tegra210_dmic.c  | 12 ++++--------
>  sound/soc/tegra/tegra210_i2s.c   | 12 ++++--------
>  sound/soc/tegra/tegra210_mixer.c | 12 ++++--------
>  sound/soc/tegra/tegra210_mvc.c   | 12 ++++--------
>  sound/soc/tegra/tegra210_ope.c   | 12 ++++--------
>  sound/soc/tegra/tegra210_sfc.c   | 12 ++++--------
>  11 files changed, 45 insertions(+), 91 deletions(-)

Reviewed-by: Thierry Reding <treding@nvidia.com>

--7arsxgg3gh546iuv
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEEiOrDCAFJzPfAjcif3SOs138+s6EFAmsSsh0ACgkQ3SOs138+
s6FjyA/8CdPdRnXlccF4cNxx14kEG6iPih3yMAwhARBj0ipGoGZFKot5SbVvwj9g
qJmYhgciU+jj88MgtldThAlFoGPZtKUOfoSBkqAzgZL2kbkXBMVUyTLGGuFmfJU9
ZcQ68JB+YDwL9I8lSyEqmUvTvtYJ5kVYaUoUnzN2iDNGyNx8BJkTE8SM10vERRSS
1DfgBYE54AEGLWW2Z+HAo0Ci9DnnmgLfELHezU0ce7m8gZDc3RtzQFskjQKfCUIj
DI+vlkQg9J+6r7pJ2upXM/CM/2gtOzweiqth7A6oQZHKtfyka/7KzwfWSsTHe9jp
7K84TvcJi58N2aVFQcF0If7xqWj/TVV93117n2XhOVglFkZzsVwh+Y4m1MUeyQmu
UFBcA0KBtqELkh+HpgvgydMGKThN0ywEUXOZJDKSSGNAMusSGlVNPgRoxvIrlqLZ
KaUdV6dqtusYIaCMaPHkbfwJU7RkN+ioK77dGMkh1Ee+EDHpp3Nihkl9U22W/JEO
2ItP0oB0HE/rh3QOZFdQGVsY5wx4QAny9JVOHbOttPDdIItmF3Ix9wtk1+z1fHsF
Y0Rz/lUKF1uN5ofWPn91F8BKUmTs8w6qQpXP38sw+joIO9wCGqHjWMjbo3TDidpB
Fkm2v2zWBfZcyCy3jA/cg3Iyf05NI+pR/Y7sZz+JsEEh7dBa/w0=
=KLDy
-----END PGP SIGNATURE-----

--7arsxgg3gh546iuv--
