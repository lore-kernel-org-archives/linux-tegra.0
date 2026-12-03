Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796309711;
	b=NUdJu+CAfyPKZvGpH4OKn19nIOzJdKrwpgmypqBWEM+OoFtWJcCOirHF+U+nIm2+8cwc
	 K9nd+VNbIg5XZinVNUF1IxdvPp/qvX2e1cY9LYGMD4U2gP6krGMDUcCo9M9EWn+bTjpCh
	 48eHjyhhO7Woti6IB7ZSCX+/jmJY2o1XcpZHfYgriCyiFigqbiR5IGGI+RjxBE1yae2r9
	 a4sMmoWVcdeYdIBf6wja5FwTdqjvx0tmY9iuc0054aM572vW+7aScFz2CdcXbrEypc/S5
	 EkNJHb4ekupzOkzUXcuqRcBDkAdgUJR3dUNTUZvu/tkq7HUV1f/ZnizgLCSX9gm2S/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796309711;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=k0l3GyfSlO+h4PrpzM7tPAzxLSuEE6U0PTcyROe8Qtg=;
	b=mHsAEfhundAr2Qp79ynwjLu6e3bkfuq85vJASy+dWCLz1Hcrz5fauDieKNwrW2Whw7U8
	 Zo94Vi4zRv6N6XgTNqnrHUF3zf7akqLfyvBni+Fuq8u+tNb0vFBLrM0GPL98sZsiTKfz8
	 yfHMwizUTHadZu3hTKyO0Y6TzBk4J730mGalQ6pps5/10n3wOnGBiIfDbbXdoVwpeSVVW
	 50elexM6KAte7KdXLCkw6LANIX4+mVIqTfjZkUG/qNnPJtOpckBadLLintf5QdCDOVFAW
	 KtJObfakG1BTkefmGeNyTmJVHUOrnG3MIVKSWnb67i16CUDT4ERWFkfc4u4DNNLhstg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WjZuLa0S;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 890D8606A332;
	Thu,  3 Dec 2026 14:55:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WjZuLa0S
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 648381F0092A;
	Thu,  3 Dec 2026 14:55:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796309711;
	bh=k0l3GyfSlO+h4PrpzM7tPAzxLSuEE6U0PTcyROe8Qtg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=WjZuLa0SzitNC6agcbdz2sEtjE8HUjWndKITRs4DpGSuWgS3e68rvqYD+K3E5laK5
	 r8Im/hUfBRmgXwtu6FPChvBNSgbmJTL3bg0BSPMCnscGgVQ42Rilh9jPVcZSwE5Xam
	 ul7vAgUZAWHDQrbiFrBSUcipTylr/P1bmJQmuQoHF9RgBEXtNINtVo50jm076HUH9C
	 duUACqbI71RUrkvxvldVMxbVqX2rRvIZuxjmTDi26t6hMrbx8NbJR3lOhrp/wgoxqX
	 f+qcfyjS2WVoLRd/edChld10TdQojC+30XbUYR5agUte3WzxucEVxhocXceKJy+6sf
	 I9yChx9VDxGgg==
Date: Thu, 3 Dec 2026 15:55:08 +0100
From: Thierry Reding <thierry.reding@kernel.org>
To: Prateek Agarwal <praagarwal@nvidia.com>
Cc: Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Jon Hunter <jonathanh@nvidia.com>, Prathamesh Shete <pshete@nvidia.com>, linux-gpio@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-tegra@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 1/3] soc/tegra: Add Tegra268 Kconfig symbol
Message-ID: <axGCWUShpe3Vyjcm@orome>
References: <20261119065249.2425224-1-praagarwal@nvidia.com>
 <20261119065249.2425224-2-praagarwal@nvidia.com>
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
	protocol="application/pgp-signature"; boundary="m2j342cm7h5pr7w5"
Content-Disposition: inline
In-Reply-To: <20261119065249.2425224-2-praagarwal@nvidia.com>


--m2j342cm7h5pr7w5
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH v3 1/3] soc/tegra: Add Tegra268 Kconfig symbol
MIME-Version: 1.0

On Thu, Nov 19, 2026 at 06:52:47AM +0000, Prateek Agarwal wrote:
> From: Prathamesh Shete <pshete@nvidia.com>
>=20
> The NVIDIA Tegra268 SoC is an upcoming new chip. Add a Kconfig symbol to
> allow fine-grained selection of support code for this chip.
>=20
> Signed-off-by: Prathamesh Shete <pshete@nvidia.com>
> Signed-off-by: Prateek Agarwal <praagarwal@nvidia.com>
> ---
>  drivers/soc/tegra/Kconfig | 8 ++++++++
>  1 file changed, 8 insertions(+)

I don't think anything else is touching this file for this release, so
it should be fine to take it through the pinmux tree along with the rest
of this series:

Acked-by: Thierry Reding <treding@nvidia.com>

--m2j342cm7h5pr7w5
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEEiOrDCAFJzPfAjcif3SOs138+s6EFAmsRgswACgkQ3SOs138+
s6Fj2hAAvAY6TfGyg0AEsf8e90bcMKEESsN2/q8kg9/fMwYym6noQ2/wE1/v+BCH
cKtJF8BhR4xntHW3Ra1nIsfcpZETyAOGuEp0JQnQzKTCnXBlkgFGD8TuWkxwwwB9
jSzMBMWp6Zl/YOFd/foJZTZAFOzRgCD/lwaV/f5wUYc0pg1EB+rQ0/VkMC735OfG
E2Q1OaWoijbna3chsGPa4EC39kteNrvmZsMgz40mO86bNgmKFhCtH7oIkJRRkHgS
D6xsiD0g0rYK74IUQNy3wjrj6PA13j03WRz6NRC19/MktMYH+uIfnQFo7UkGUYny
0/7sn2jgVaZx2TnaERoFueMnq4JQoMx5goYfDhyfwrk18fY6gDmV+TchHohhbcP1
htrCb+4KNKcQcZgtL1KTqmWxaByUAabStifTtojTJ2CceKXCPMhmxDZNJNJDBCWY
xg7m6bkyvjM72l9OIBv25T9s12znfksZW5Y/7QK5DXYAs246qF/HB+6JioBwBDw0
RT5soDyVa2T3mYHBt1HY+1vEe8HZ7OD28XIPe2S+m6kwZd1KrsjVIr2lXQVOKE4f
OvTXz++kzNb+EPzkcj9Oqmk+6OIZMLVECKOYIbqhOKiMtAY+1nhpuEz2kF+ZTsr2
km8FB9VbSGR2LhISFuLJDbBtupGxgjGlZr05/JLBskwUuNGI+/Q=
=h+7N
-----END PGP SIGNATURE-----

--m2j342cm7h5pr7w5--
