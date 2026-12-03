Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796308681;
	b=lnpFPdaINz266u1feTCOdpoNpVRlUGoYb39fuiMvaUL+HPegwmbtbOTMrYG3CvcX8nk/
	 GoIcOCpxOUuPoca3BeGZJXTWqcPGx7wGoR4+5JZ+RhUBzueosRrDDJUV1fUx82/3NsbY/
	 g0iyyYx2Y0DiVmnr2Qj+m/5Aix7zU1fda7460rm3x4JrAidBOt/QY+zbbdtnBjyo/rh9w
	 wOLasI9ndg5MIANf3k7fxdhLcESw5ueGXbOCJOrHwnEXh56MCGZtcnKIN7oZEIkRkJSeo
	 Hq4GFG8HgD/z77/1VAN2ze9oLcMDY7pBQ1RazEN9fBdw6wdJ4AxPZag99m1tzTS5Hew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796308681;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=0vcWC6PyZzAfbObZ3zgcH9N0ytJ/PaNmJIaUNsP716o=;
	b=ReNwFeQugzM1vAgbSZdM58Ji0HypKmRfm8Y9z9H/BqptMGaQk7hXQ/oSy85bSZ9zFv1g
	 ecBofwV31PlnXQvTPBc1IXyo1XySmgqz8ZdOksaljYbsAV1q7kgmnCTMqDSacJd4KCGSa
	 kxYqOtPLQcHY2o+mYo4F/ZNWYLWV9MreXQ6kBeTLq8WTg3UUbtWX+vPPJ2deLh7wSuM0w
	 lVcIFTBPE2+sYniQz1CpPGs4WMA55cjq4uBL4JhobHcVOg+lpTxkNvJWNpPHys0o1SWCr
	 5Jr3AhGCkrUfJD5iXsi0KH8Puaz5xT81wStmPGz1krpl1KF7IlP0wIu/U8KUwdf3UQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Icp+tqC9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBD7D606A322
	for <linux-tegra@vger.kernel.org>; Thu,  3 Dec 2026 14:38:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Icp+tqC9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A1B201F0089A;
	Thu,  3 Dec 2026 14:38:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796308681;
	bh=0vcWC6PyZzAfbObZ3zgcH9N0ytJ/PaNmJIaUNsP716o=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Icp+tqC9LsYalP/cGttV4b54mKq372UIClUFGAXfBLDlDgsPaSt2t1AHe+HvEclRi
	 br/G6wQTuiFsQqNK5lzQoZyFGV7ZoiJox1BJJdZPYjexq9GbD3ZAqe5mbaxTCbnzys
	 8qH+JC8pLnwsdpqrFH9bHF4OZnrvj6JctgKh7cckvnrOe/UZlUJMOww5FDLdc9loH5
	 JoxaIEWalJVUNvN10Hdqr+cI1BE4ItoblE5KC/TyYfPWgX/PemSQtia1+F+HDAuf0Q
	 5l9fr03q1/u69UybFo1nub4gTM1E1ikVI2YdCzmPWOdkpNM4/gsb6xuH4t06gMfB4i
	 4htg4+JLPJn3A==
Date: Thu, 3 Dec 2026 15:37:58 +0100
From: Thierry Reding <thierry.reding@kernel.org>
To: Jon Hunter <jonathanh@nvidia.com>
Cc: JC Kuo <jckuo@nvidia.com>, Vinod Koul <vkoul@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Manivannan Sadhasivam <mani@kernel.org>, 
	linux-tegra@vger.kernel.org, linux-phy@lists.infradead.org, Wayne Chang <waynec@nvidia.com>
Subject: Re: [PATCH v2 1/2] soc/tegra: fuse: Add USB fuse calibration
 registers for Tegra264
Message-ID: <axF-u2Y5NAO5G8Ou@orome>
References: <20261202-tegra-phy-tegra264-v2-0-2ef15ed73f2c@nvidia.com>
 <20261202-tegra-phy-tegra264-v2-1-2ef15ed73f2c@nvidia.com>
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
	protocol="application/pgp-signature"; boundary="edo5f7hkmly57hqi"
Content-Disposition: inline
In-Reply-To: <20261202-tegra-phy-tegra264-v2-1-2ef15ed73f2c@nvidia.com>


--edo5f7hkmly57hqi
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH v2 1/2] soc/tegra: fuse: Add USB fuse calibration
 registers for Tegra264
MIME-Version: 1.0

On Wed, Dec 02, 2026 at 02:52:17PM +0000, Jon Hunter wrote:
> From: Wayne Chang <waynec@nvidia.com>
>=20
> Add definitions for the FUSE_USB_CALIB_EXT2 and FUSE_USB_CALIB_EXT3
> registers which are used for USB calibration on the Tegra264 device.
>=20
> Signed-off-by: Wayne Chang <waynec@nvidia.com>
> Signed-off-by: Jon Hunter <jonathanh@nvidia.com>
> ---
>  include/soc/tegra/fuse.h | 2 ++
>  1 file changed, 2 insertions(+)

Acked-by: Thierry Reding <treding@nvidia.com>

--edo5f7hkmly57hqi
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEEiOrDCAFJzPfAjcif3SOs138+s6EFAmsRfsMACgkQ3SOs138+
s6Fk2g//WmwrMU7Fqh3uodQ5/VrDbWy4K5x54RWAFsogH6Nr18GatEEuJ3xLpcNw
kO+xQwXgManhURN9hIelvJUnQwVvaTlGxrCHk2eAQp8NO3wzvZpliFKHBNUMlVTx
lANogV1OyQeqdZpnBG7DICDffoBglLDL39xkvYho8gxreQT7Qy2xGRsAJwYXD97I
J07K8vAOdcv4ZwVAJszhWnLMFzweh3Mu4KNSVF2yEwreO3R/jOGaSvdyGyVY1Tqc
cyPTSsCK7pu7YIQDwJd7mATihOFtPYRe5yBxUPVn8kMqUfgIqP+jFYrzlk1HbEbR
fX2OKKnZeVrrlZSAi9NuFTcaKJCKuUy6M4iXzxLl0tXJjUwjCRJ6qeeP/trqwy/4
XwrdO5WYXe21hGSRm9Ge7v5QpsFdgoi2PQ7i3uP+lgJWBUnub1SZpfIxwbfOAuor
/oiusw5+G9Lju40OXOGSZV8/HzE7WrbOJO4aCbdipKfAat57H6rAl0hAOgpJObXn
1NPBZkIbQj2bGgSWFtIeIXo62PmsKCppPeBGp4ctpDWMJTdnKYwRvHrgvyto4rjR
hbnyt709LpLErBKvSHDNArdIDcRlEIBWfThh9dANr60csQMz0QP7cGnoEYo9DXcI
kpABDI9SCgG8gadne7lrkwrwSzijQ1Tj+SG0HzlQT6D4EXKFnnk=
=EgP9
-----END PGP SIGNATURE-----

--edo5f7hkmly57hqi--
