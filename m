Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797618808;
	b=Ac0ZoZU3+eJKnUHOTDRKJ9ir+aHN3J0CgUUnSNmkVuAWTC+qC7fL7sS13ucVAIk9CDQJ
	 8iLuMB9e2B8Ao5dZEqOPsF0TLe1xk1/qmRUEuBnnA8j2iIAQwWvDegPhuXy7X5tuflez6
	 k8e2u6Yp3r5gf/xm/oAXlyzoxVUeKPm/EXNs8khOl0tHYByg+EGBqN70AXl7TIF0cHy2t
	 Av6PzcgYzzIv/LZKpeXLUy7u3t9zm8wi4/qd26UJWKs/j1crLKEY55SD7Il7RACb9lnAx
	 ZitbJ9DVkraV63VoSnWTND4KlBojWnVzpQJMMHjRZ01cImi/t59wRIjtIq8DwM9spLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797618808;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=7QpGamnLPXUTTEg1V6VBT/E9VG0+daEFxoeN/ndS3FY=;
	b=0NDTD8nwOHn6oFRDGskZGp0dWGE6R0BfdlZEQqHfTUBX/04UVU/d1V+ayKDjgbiKg8MU
	 pidbP/i0AFwYVcM2pSnwG7lMm6HiIz4RWKB3FgGzZiPcNFMF0obadunltD9rnPWclmUdH
	 p4B4xEUC67HYD1p+zUP67VXHllUfEFsR+u6MFuX3gURIprI02PcGfvNg68cQK7fmYCQfs
	 TtIw0g5zAgz7U6U8BZoaMCfsDelhrus7S/PZzQgfahIJOXo0SoRM9thxNUZbUj8ulHVHu
	 Sk64/Almq4M2wdnhx6q177PV5O3dwoZo9s1Fpt1WaZq1XbEu8e6fJrwppn9Z2EyuRgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ayPbb2FR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 306C7606A32E;
	Fri, 18 Dec 2026 18:33:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ayPbb2FR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AE39C1F000DD;
	Fri, 18 Dec 2026 18:33:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797618807;
	bh=7QpGamnLPXUTTEg1V6VBT/E9VG0+daEFxoeN/ndS3FY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ayPbb2FRg5UtPIR9Ix6OU90hxGBQjULjv3k/momrZwsHeSiU8riLpKlWXHUJqh4Fo
	 49XfQz878q1oUbXORAUPsLBsx/ps/NKl7MWnLVkN/Lpxh8n0PaSODANDRWdRl/Y0zS
	 KV/1xIxzAcKilLeA1/mO6YSadBgnErRUwRYLLgqxT/s6Q5IoccF+46H0bE4fnSrSnu
	 Als45sn+Pm4k49CegE9msCs0YaQ2ReMMj/g9zda14pZaYNDVI1e6/Ry71xjGmjCpoM
	 VL8z34viX1qvYubszR32Wz3B90OXENE+9EaijU6T7y9b8T6hQa2wuKAKZxN7XJSu8n
	 86JmkMchJTsZA==
Date: Fri, 18 Dec 2026 18:33:23 +0000
From: Conor Dooley <conor@kernel.org>
To: azkali.limited@gmail.com
Cc: Stephan Gerhold <stephan@gerhold.net>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, linux-sound@vger.kernel.org,
	devicetree@vger.kernel.org, linux-tegra@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] ASoC: dt-bindings: nxp,tfa989x: Add TFA9887
Message-ID: <20261218-green-captivate-7b6b21efb545@spud>
References: <20261218-tfa9887-binding-v1-1-4f0f3c6c4096@gmail.com>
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
	protocol="application/pgp-signature"; boundary="2vJm5WYRuwNQ2opy"
Content-Disposition: inline
In-Reply-To: <20261218-tfa9887-binding-v1-1-4f0f3c6c4096@gmail.com>

--2vJm5WYRuwNQ2opy
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

--2vJm5WYRuwNQ2opy
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCayV8cwAKCRB4tDGHoIJi
0vB+AP4tiyha7rLngm+0L8YFIUE/rqy47qdFhQtN2BcLyZJFXAD+MQWa/74nsqJc
LT+jIL+CaHZZKKXu0dcytz8B3eR9FQw=
=VECP
-----END PGP SIGNATURE-----

--2vJm5WYRuwNQ2opy--
