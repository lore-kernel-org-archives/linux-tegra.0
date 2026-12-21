Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797884612;
	b=vPOuyaNJyz4lmjQ0WxtL/rsKIsghF0XV7Q2NuN1A01MbpZSZwKPf7XJKs88w1O4p8Tz2
	 2w7xzoiFVGsoa0iFXXICChNBdA+GvZaH3LX4BKjWmvAuL7qnHER/tDiSGSEQwaNX8kX8D
	 7Bymmf12GV4m+NhmSryz9Wh76yeGr0hPkj6BrTad+jiI0EbOeXVf07bvgO6fixf5bl+Ng
	 fq4fuWJToHMtUOalgYKax3N11yxGe4KiwoU4kSAZrtIrZ5iiFzQnTj/eup0Sn6A/8seqP
	 3fgBEhLIt1bLA7IqC/fm2MgCEoYyJa5q+WTQN3SasYUjwvNkmc8rF26P+3QRbe2dNjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797884612;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Ax7GKRBEEWEKZtY8jMjt5CEuw9FIiW+6G04buku9II4=;
	b=nVB3oACjD+ASiGa0xUCvXPdkiZo5MpkX4UUoljZGjioUGrxwt4vI5JRXxwUwC+G0UHoR
	 h2HrevDk/+tZdzz0iId9SIU5pW5/6+PEEpp5nOrwd6Lfnghk5RWZCGNZCpemGNI9qY1l3
	 134EidhuYo94BiyVg8/i8DM8PwfrrxCRrUZTCIt0f9EFm0RoZGDqUW24L8uO0u1JFsc6c
	 6gLGL26twYLi5qFA9+tt+msD4SXE9OfkpPLhFF7pgjuxAMSmoGPC8C+jqZZALYuFFvxv/
	 nCNE9+6X1XKQcEWTtw7IypEJxBqyH6DBAqwyZPgOHN83TV/WRdkn13nQKpCEDvCypDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J4XQO1Eu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7054B606A31A;
	Mon, 21 Dec 2026 20:23:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J4XQO1Eu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 593871F000D9;
	Mon, 21 Dec 2026 20:23:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797884612;
	bh=Ax7GKRBEEWEKZtY8jMjt5CEuw9FIiW+6G04buku9II4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=J4XQO1EupryjgzjKu2VT6syyiSVVQZOAc5ZpRd7YD1jdY3U/W2LLP86ughPR49tuA
	 5RpJsuIuJiyDmaBEWEMCkn5hEU7h9Xqyna7odGozY+0Q8fYrcCRPthXFt7z5+4V3ZT
	 kJw27Xsk34+LFCZVB/I3kf2ZSjGXqx2e+S9NQhboGuJcaPV7sGqYVq853fgMua5OIH
	 NtHwhgFxfmnSC8pPLn01KVZXl3FanHJiXK7tz72hvXfUGh9qh06KMmg0xtIF28Hd0J
	 Uch/KjWOsU0kf7srw8bRNxaTAUqD6+Yx59IDpYVyPtePsOUhqN8C/MFC4aw/nyAH7r
	 ft40nD5OX7VfQ==
Date: Mon, 21 Dec 2026 20:23:28 +0000
From: Conor Dooley <conor@kernel.org>
To: azkali.limited@gmail.com
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Matthias Kaehlcke <mka@chromium.org>, linux-tegra@vger.kernel.org,
	linux-usb@vger.kernel.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/2] dt-bindings: usb: Add the NVIDIA SHIELD Portable
 controller
Message-ID: <20261221-skeptic-tarantula-1549b5f8848a@spud>
References: <20261219-shield-portable-controller-v1-0-3cd2ef619009@gmail.com>
 <20261219-shield-portable-controller-v1-1-3cd2ef619009@gmail.com>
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
	protocol="application/pgp-signature"; boundary="OtMG5RegtJ/CT9ZZ"
Content-Disposition: inline
In-Reply-To: <20261219-shield-portable-controller-v1-1-3cd2ef619009@gmail.com>

--OtMG5RegtJ/CT9ZZ
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

--OtMG5RegtJ/CT9ZZ
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaymKwAAKCRB4tDGHoIJi
0mZyAP99iaiROA0QeK5WAP20uP2ipIyg91VaIgz7WkWJ4C9R7wEA5JB4z53+9NRe
pfihlTr5iiK7uH5gw1WSY4VravqxbA8=
=Q9TG
-----END PGP SIGNATURE-----

--OtMG5RegtJ/CT9ZZ--
