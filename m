Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798180340;
	b=yG9N720N8NlQBIO9vJ8bIXMVm+/AI+Egegc3Jd+BvyHr/CYErCvD5x0xKqakl178Ehmz
	 k6KWWH+UifwSE/wYienKw2xaLuH469t8V/nUSn8QCSo2WyRH1kKc1+vSAWCRkBfi7cGPR
	 rSvEMfm5y6oI0UPtaC4oK1PJqg5iE3p+Y7Qw6uijRmb3L5rDsoBR76ZgW/SK6fDBMMwtQ
	 MtyPnZZJb3S0gm3hrqk5OgLJn5n+1CRNBT3ZQ4nt6+UrvDi7eGyVyH94PArWs72//Dzmm
	 5B3n+IeKtIlAwe3c+Q6v6yPeqY96PakJovlWB+69Qb7QYY3T81M3WDie8crZ1fDkUaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798180340;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=XhMH65wMvV/VToNCfguL0+FBs748DCJHxQ2Du96sDOg=;
	b=wIZ10dc7ry8ezOcb6Yp4rsiYbWsRbW+Dy97/GqGk+FJAWrHKsreQrdN2RS9PLvmFkzJM
	 T78OCWShaPCZjry+WyuWHHAOSLkqcTTDvVsaVjugM9Ao6tMdSXnd7rI4sgOndW0EKTtCG
	 oviCV1fn/jkkU2PY67pErXVaiDh15FtssjbZ40ysKst62+BqYUl6cgi2f8Es+TAu15Y2G
	 3PD0epA9T6NFB4fcqoJBOW6eCc2i7qkC7PCoSWcDmiC1mFaW4RRToh2jP5j3xW+O+wiyO
	 w6bAueNU7F+eY/rKQo7729AKvtgShre+ZBbsnR07JjQwFU2QNrgjpMgRpPDi416SxLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C8VjMgEr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DBC7606A31A
	for <linux-tegra@vger.kernel.org>; Fri, 25 Dec 2026 06:32:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C8VjMgEr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 079631F000DA;
	Fri, 25 Dec 2026 06:32:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798180340;
	bh=XhMH65wMvV/VToNCfguL0+FBs748DCJHxQ2Du96sDOg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=C8VjMgErM8qxK78yFqRRTzLsUhbIphjh6yQq8ePmDrReJ7AnO3EhSHrsSurUKsIld
	 777WxvAIOMH7NfyKNH42ae/1ujPfr2iOLzmP6gmmTiO0gC40Tm/wv1w1uCZN+s7fYo
	 PjMNSzDLfkI4Hs11LnvNbGttGJzT+4n+mtyufwYshWYvMpirDHIGia0ECBbjBdOfHH
	 8bjgW7/jNpErl+nA4OA7098fB3EBaKA+anz2oQ28RYRdRr+jJ8MxmG2Er6Oz+5fTEB
	 yov1dZu+1iqEtEvrUJ/eOgcE4Dh7eWUrgruv82a8py9r4X0o5a3xevIc9d9hdEPPft
	 8a2gdiYbzseuA==
Message-ID: <sashiko-outbox-287952@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] i2c: tegra: Fix HS mode clock calculations
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiangtian Feng" <jiangtianfeng@linux.alibaba.com>
Cc: linux-tegra@vger.kernel.org
In-Reply-To: <20261225062052.112463-1-jiangtianfeng@linux.alibaba.com>
References: <20261225062052.112463-1-jiangtianfeng@linux.alibaba.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-tegra@vger.kernel.org
List-Id: <linux-tegra.vger.kernel.org>
List-Post: <mailto:linux-tegra@vger.kernel.org>
List-Help: <mailto:linux-tegra+help@vger.kernel.org>
List-Subscribe: <mailto:linux-tegra+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-tegra+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-tegra+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Fri, 25 Dec 2026 06:32:19 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] i2c: tegra: HS master-code SCL exceeds 400 kHz in
  tegra_i2c_init()
--

commit 3dc9dcee9fd461327193e502b9e40d702916245c
Author: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>

i2c: tegra: Fix HS mode clock calculations

This commit calculates the non-HS clk_multiplier before overwriting tlow
and thigh with HS timings, and uses clk_divisor_hs_mode for clk_multiplier
when configuring High-Speed mode.

> diff --git a/drivers/i2c/busses/i2c-tegra.c b/drivers/i2c/busses/i2c-tegr=
a.c
> index eb58dcc2cd93e..084d551cc05f4 100644
> --- a/drivers/i2c/busses/i2c-tegra.c
> +++ b/drivers/i2c/busses/i2c-tegra.c

[ ... ]

> @@ -985,9 +991,10 @@ static int tegra_i2c_init(struct tegra_i2c_dev *i2c_=
dev)
>  			FIELD_PREP(I2C_HS_INTERFACE_TIMING_TLOW, tlow);
>  		i2c_writel(i2c_dev, val, i2c_dev->hw->regs->hs_interface_timing_0);
>  		i2c_writel(i2c_dev, tsu_thd, i2c_dev->hw->regs->hs_interface_timing_1);
> -	}
> =20
> -	clk_multiplier =3D (tlow + thigh + 2) * (non_hs_mode + 1);
> +		clk_multiplier =3D (tlow + thigh + 2) *
> +				 (i2c_dev->hw->clk_divisor_hs_mode + 1);
> +	}
> =20
>  	err =3D clk_set_rate(i2c_dev->div_clk,
>  			   t->bus_freq_hz * clk_multiplier);

[Severity: Medium]
Does leaving non_hs_mode unchanged push the HS master-code SCL clock above
the 400 kHz Fast-mode limit on Tegra256 and Tegra264?

Both HS and non-HS clocks derive from div_clk, while tegra_i2c_init()
programs the non-HS registers with Fast-mode timings and
clk_divisor_fast_mode.  When HS mode raises div_clk above the Fast-mode
rate, the master-code SCL exceeds 400 kHz and can break arbitration.

At 3.4 MHz on tegra256_i2c_hw, clk_multiplier is (3 + 2 + 2) * (9 + 1) =3D =
70,
requesting a 238.0 MHz div_clk; with the Fast-mode factor of
(4 + 2 + 2) * (0x40 + 1) =3D 520, master-code SCL reaches 457.7 kHz.  On
tegra264_i2c_hw, 54.4 MHz / ((2 + 2 + 2) * (0x15 + 1)) gives 412.1 kHz.

This also contradicts the commit message claim that keeping non_hs_mode
unchanged keeps the master code within the Fast-mode limit.

In HS mode, raising non_hs_mode to at least
DIV_ROUND_UP(div_clk_rate, I2C_MAX_FAST_MODE_FREQ * (tlow + thigh + 2)) - 1
(using Fast-mode tlow and thigh) before writing clk_divisor would keep the
master-code clock within spec.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225062052.1124=
63-1-jiangtianfeng@linux.alibaba.com?part=3D1
