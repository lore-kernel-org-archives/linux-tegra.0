Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796648840;
	b=DCH7533HQil1rremWSuIjIBobNBiDt09CroU40YoExMGsBwj2nNydgvjwVgROvDsGt2L
	 3S2mRahpDredGKsKDTmiFFj4Ome0XIEtPo4z0LIDlIXxm/qZugmshvrQm3d4dWrkj2pgw
	 QyKCb8M8qUual5hW2ldKDP/IOlZfv5tgB5xN9vWKHZUmqgfu6aOWmkdIlwWnz9rv5ZtPo
	 e8TeqKCWDDGbKewuKVIPOkRgYvc9carkCckqk2mV1iKIlVz5cUDtg40XWdpaQFu5oYsdL
	 EUJ6/UycSL5eL9E6WUUP2+/Xdt+CTSufSQvVpsY6oPLheuhcBohAelcv9+fKhH59K7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796648840;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=cHSH5nL8DtKr2cRgQKnrSmVK9acXgY5b8G9VFxmqNxQ=;
	b=jINOuawyceyBXvvH4xX0zVYxxsnIwTym9CN55kS1JQ5UndGBZuRYF6PIdoG0bEmzfqIh
	 tTXMdFjb/4BYLcJ8A+A3hbAp9cwMveVwgxo5OHGKfymY4L90SBaj2tI8TMESxFCxbdOW+
	 usYlHQzQioiFaqXbI5hl10rA5FJc7To66OWJxvfAcRE3SuC1DdYf/W2H8/Xfmb2p2VzD6
	 6LuWvhNKV1aWuRefssQO0o2aQg8X6JH6SEFn0J0+XYPBym0poIQP7O0M1R+QjBltSWDFN
	 CiWohfKrP4cUtvb2KqYnLDTfUs3LF6/tZ6ISGdSFfjShk/5DRYO80TnWu9Afa0o0cSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=osCFAp7N;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60226606A31D;
	Mon,  7 Dec 2026 13:07:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=osCFAp7N
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 79CAF1F00936;
	Mon,  7 Dec 2026 13:07:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796648840;
	bh=cHSH5nL8DtKr2cRgQKnrSmVK9acXgY5b8G9VFxmqNxQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=osCFAp7Nx/Lak7XCFgJm75acgC6nKB5CyyU1vA4c6cW65yXb56Iq2mbmpYYlmhwZw
	 DIxDzWftjdlnp0MuGTfa7BocEsnMdhdOMj1Vg+J8SUZDt1ueK6dcZtGPHn+fAyOmQp
	 B/pg0NjOJf5kHHedULKo6MC0Uqldle/XNwpl7JMXjMrXDRa8lfMMi7y9h/3WYURWf6
	 Jh8B/B1bvCNkcy4oYV55cuLGRAMslBs6BNDTsWVYL1mP5oSgbJ4LDJ+ha0oKTghyTI
	 mIJjz77/ik3MB6ubOhzFjwsxO63DOL9n2jNO+xw7RdeePZpZcP4wL7r5X6T97O8gaB
	 qFcCrz900t1KQ==
Date: Mon, 7 Dec 2026 13:07:14 +0000
From: Mark Brown <broonie@kernel.org>
To: admin@tsv-stahl-riesa.de
Cc: Liam Girdwood <lgirdwood@gmail.com>, Ion Agorria <ion@agorria.com>,
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
	Thierry Reding <thierry.reding@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>,
	Dmitry Osipenko <digetx@gmail.com>,
	Svyatoslav Ryhel <clamor95@gmail.com>, Sheetal <sheetal@nvidia.com>,
	linux-sound@vger.kernel.org, linux-tegra@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] ASoC: tegra: Don't report jack events to a freed jack
Message-ID: <4fefe5a6-34b8-4842-b0a5-4c0bf081fd22@sirena.org.uk>
References: <20261207-upstream-tegra-asoc-jack-v1-1-462865a0d2cb@tsv-stahl-riesa.de>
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
	protocol="application/pgp-signature"; boundary="x1Zht4ImfiQttS/U"
Content-Disposition: inline
In-Reply-To: <20261207-upstream-tegra-asoc-jack-v1-1-462865a0d2cb@tsv-stahl-riesa.de>
X-Cookie: Mother Earth is not flat!


--x1Zht4ImfiQttS/U
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 07, 2026 at 12:17:18AM +0100, Patrick Fischer via B4 Relay wrot=
e:
> From: Patrick Fischer <admin@tsv-stahl-riesa.de>
>=20
> Unbinding the codec driver while the Tegra sound card is registered
> frees the card and its struct snd_jack, but the jack detection GPIOs
> keep reporting to it: snd_soc_jack_add_gpios() ties the GPIO, its IRQ
> and its delayed work to the platform device of the machine driver,
> which stays bound. On a Tegra Note 7 (Tegra114, RT5639) with a v7.3
> based kernel and slub_debug=3DFZP, unbinding the codec and then toggling
> the detection GPIO gives

This doesn't apply against current code, please check and resend.

--x1Zht4ImfiQttS/U
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsWr4IACgkQJNaLcl1U
h9Accwf/cxVQKdC2vgYqgNJL7jGft/a767IFm7aPDJMlOhfxhGzLMzyoelPhRB4M
1d0X5IpggcuzaYYnOI4b/jFDdf819QzAWprLF0j25k5F2tldta44Nu/N/eM9CJJ0
xpM8/CSG3FuobPqvcTGBntrYyed1/cK8LPBM7sQhM9JuEKN4FDAR82RIbfwbDm8P
9qHkNC+EXtIuJ3ZnZ1TxNTLxjILAATdRDXILp5mekxIu2jTI6sD7XCZO8/gRZ7jc
j34xWWB6CBGSaUkCTPRN4yTQs8eBNhWDUi7cUDgbvihoHxBCDRYkfUeOtQ3wxCmI
jD4PeALHLSWgAd7Cdtz1jjnu26w1vg==
=ihsR
-----END PGP SIGNATURE-----

--x1Zht4ImfiQttS/U--
