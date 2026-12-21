Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797881412;
	b=ojvkkKtEeUpj+QTPh6Jrpd8geYtfzEakOiUWQb7EJUuhLafQBZea5tu+sHOBkX90Ib6B
	 k2M1pvba0ZqCgsmlhbtt0IBETILoDJaHcy+3bJqHWI2PJcsPXHhoufdATWuLw67tGEbkG
	 PztIN6pRsf1x5E+quSNYWbVlbSsrORgltoX1RisZbr2tVp5CxoSChSB8EbkcnmVMrp2wC
	 nSfn4A6sLXBNBC298tZzFZzY5UIiC3CDIB3JsaZJDuhouJdxRWG3c8klu79pn9OclZ8n3
	 6zi2GogaO33BfEKDDJhjZzuIeiH7HnHEoKpZxW71XRj/QtjpqCWK4AztAawcJsn+WGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797881412;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=rblQtYV59rXqG44KDGGbemJr4JzTfEhXxgvUvrhys3o=;
	b=OJdNMRnberaZuLoEJz748/l+mFLkN2LichMC05dhKnULzdAfWQNUv1zrXegU0+4CY+Oj
	 NGnWzJgMelWC5i2dNF4ciT4aYe56VgfYLGsc/BDFgCf/4S08/Ywx20LE3fgyvzeWf199/
	 WoNcWSUJ+Q539AOQClGVm/EQaLODCCWacAPxrtE1uhPuE6310FFLXa0XKp6UIF99qylpS
	 tzcxpoKLBFkc7x1yfWR6COA3ckXZ2RXfWKyE6i1v9ASfk4oR9blW0gxZA4RR1Nqd08CbT
	 Nxtwawt+YkOMhT+cclPvgrO9S0c+Wl2uGPugPWg/1oZjSus1b4wuF00DGkJ+RyLLnUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pxqx5WKY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E0E8606A336;
	Mon, 21 Dec 2026 19:30:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pxqx5WKY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DE7431F000D9;
	Mon, 21 Dec 2026 19:30:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797881411;
	bh=rblQtYV59rXqG44KDGGbemJr4JzTfEhXxgvUvrhys3o=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Pxqx5WKYGxRrY0PSQWg+1RCJXV9sWKgHWV6sqUds349Ho37kEp0U/90/U2kXSrVhl
	 7yZoZKdqaahgeOZwWEwMqnMiKusGBqXu/UrmKY0w2JdS2r1HJch1E3u0TVyjvlIvo0
	 b9MvPLOEU91jR4YPoeJfyqKTFX5EkNS3raFMqlcsgFA1VuQ+0YQbYFJPXXL8ACIgIa
	 YQRDVi5mV2Y8H/uWZqOHkjXf7EMVnlnQ1E7CMjfEO4Dl5OaDPJpFLGQyLC7V4i7R/r
	 rj5maqioDYADnQC1oXolBlfbVC40eooFeA1SuKL8nPa7kZsQMSo0SOo1Di3kWdlV+y
	 A7qiReF0bD2Bw==
Date: Mon, 21 Dec 2026 19:30:05 +0000
From: Conor Dooley <conor@kernel.org>
To: azkali.limited@gmail.com
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Thierry Reding <thierry.reding@gmail.com>,
	Sam Ravnborg <sam@ravnborg.org>,
	Thierry Reding <thierry.reding@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>,
	Svyatoslav Ryhel <clamor95@gmail.com>,
	Uwe =?iso-8859-1?Q?Kleine-K=F6nig?= <u.kleine-koenig@baylibre.com>,
	dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-tegra@vger.kernel.org
Subject: Re: [PATCH v2 1/4] dt-bindings: display: panel: Document LG
 LH500WX1-SD03 properly
Message-ID: <20261221-wrongdoer-header-478cbc762f06@spud>
References: <20261222-lg-lh500wx1-panel-v2-0-6d3c57df97a5@gmail.com>
 <20261222-lg-lh500wx1-panel-v2-1-6d3c57df97a5@gmail.com>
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
	protocol="application/pgp-signature"; boundary="Q0LlveYNQmwPmY43"
Content-Disposition: inline
In-Reply-To: <20261222-lg-lh500wx1-panel-v2-1-6d3c57df97a5@gmail.com>

--Q0LlveYNQmwPmY43
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

--Q0LlveYNQmwPmY43
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCayl+PQAKCRB4tDGHoIJi
0pY2AP0cjeWIAnDwH1JIf1mpAttSUGRoiwFvtjTGYSvJEHDm/AEAxvaERN7xLUVp
wIyCpWtHRUKfECAnRwsQDTIXGPR7Vgw=
=Bk4R
-----END PGP SIGNATURE-----

--Q0LlveYNQmwPmY43--
