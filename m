Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797687898;
	b=X2MJ6c2AvWwCTtfkaWRxHo327Txb7KQRW+LY51aqKjKYiuj95ESoQ3hsPpB6klM+2lX5
	 HoyTQwwc831G1BIXqQH2mtamtJK6HDKBCq+yq7L3MwGB79n+Amqlc297HZd2Ny4KFdjcx
	 I8yKN0pg3N/28L/aTh/UZ3FdxAjqXcFaXtAeYPPF5jwVcSwaG05gLcuiMuYGCUFvcm8H7
	 mCrix0J5l5D3RTZEkPmyxK4xs2VD/489alN/dAYsKy98GB7OgY2RR4Nrren1wRrf2c5hx
	 oDrxubSm3zkDchXTvl69fwC39dbL3a+CBOFn9+Y/KUFCKFlqEet+UC4OvJ88nyvthow==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797687898;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=TqTf8KqQoRxg/JRZqrAHuUXdJNFuO7Skcl6Icpr4z9k=;
	b=MbTvtVSfQZCkkMapmoV3N18f2UZllArHs+DT8fwiTzHS+2PXxUYRV0F6cgoPujY/9i6r
	 yBV2ELLUmysFwDdosHGWCxo/6RVJ/P0g7Ut805rjbSbBp/Q4KezwiNkid8dPUVtB6OOw/
	 kIPk5N55YI06Ss4Lu0GazT8FIcIKhsbK9cElySbVt2CWOSEDbz3NI5H5/D+0CtzAA4n3c
	 pYIqtSpq3ZhPs5LgSLQsedxR13z9gd7i6R3E+NLo2K1ezOOeXdoSDOjYnUZkRWDDe/X25
	 UjT44K1vl/spbTe9V33Du9EwjbzbCxF9mfviuIarGGODc8OylCwShTYWc+E4e3evJKA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cF6PkQqL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E89A6606A332
	for <linux-tegra@vger.kernel.org>; Sat, 19 Dec 2026 13:44:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E89A6606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cF6PkQqL
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38a4e434818so1390405eec.0
        for <linux-tegra@vger.kernel.org>; Sat, 19 Dec 2026 05:44:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797687897; cv=none;
        d=google.com; s=arc-20260327;
        b=LOaeHsv1aJLgsQ4THW4VLOxUBAanAkOAOrtZPO57y2hxrFgvmlIzJuPaIBEsIDuWSG
         cVpj4RvSa19BlkqAkuA48PcIMnEX4mcU91ANo0nIpeRGEvOSgTsMLPTVcEIXDcZY47Ou
         o/7DN8/4n9coH4AuXkcU63tt8RMQjEIKptdev9jZDKIKLuIv/HDzR5nVIfyQLs7PiiXv
         9Hadm5zwNAkvF08U0Ez36hflt5ETd6JjA+LsTR4OMSmsYNXDv2eKKErP+j0RDSvhfkL0
         evvPk4YSupOH9B+ecNdAg/HZtmTP0EZXY9rAQNEjxdgPZHmCwpQazuIXWb5SvowKL37p
         NG3Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=TqTf8KqQoRxg/JRZqrAHuUXdJNFuO7Skcl6Icpr4z9k=;
        fh=Ir64H5bLu35r1WgwmWj+Ui2eEdSIJhz6O10Py2Lx3Oo=;
        b=PbkLpw+5nrcsC1W8zjTgIGGMG5Ex+tKL006qKbbNiwSBVvqdxmvrwCA+ia33wkSL5P
         cWC3l9GWIvljUpRPMZMyAvDcbmOM0b/fMysEjF7B2SwY9itxHTNQrG5wbDKg/EmHtRFG
         +bS7fHI0SRSP1zs32RI5igaZ9aCvvrxElDGkJvORdH/aCDfvmsORbAZ1FPYsi1pQNpLb
         bv4lDY4pbqXxMMX7TqZbtry5AAQqgNNxTCWTP3/cWZae7MqH0qZhNJ+Ert67VP+sGDSU
         +MHCu+5+51Qz/DLDWc8ViETuHKH7gAjLFJcaxjFzo9cwn6NPTy0uK29Yu0B2CkALbRLe
         sIrw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797687897; x=1798292697; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TqTf8KqQoRxg/JRZqrAHuUXdJNFuO7Skcl6Icpr4z9k=;
        b=cF6PkQqLQipbqacJywsRWtydjy2h39ST2gKZlbISXR53fInq3QNnASxhl6XlgURjzz
         EXsKhSHRciDXFwNvcWlAHoOotUy6LHqz+cdgKtHPQ9q6N1wGR1PBFfF8x3SmUXTVoht8
         80LkK7jKFfdFkzOwOg1jsPMlTD09rn69+ZuqiWfT7yUECZv/GT9Ctm+8WuM6OCNqHpfF
         FZ+O/zRDzPSTeYqYvicGhFiq8NOt04/YxvhBq6HMKiYrjPh1DuCga1EtqWKU3iJ6fAOC
         NiZbg6o8fwOx5L7ZI5dJNi2kHsGz99lprN2qDhGKKFaV3yKv91wLOZFEjOwrrX08pzJX
         DvDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797687897; x=1798292697;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TqTf8KqQoRxg/JRZqrAHuUXdJNFuO7Skcl6Icpr4z9k=;
        b=SbKOu7IlDPawTW8KDBuHl4a6Fo/p4TxREhOerlttto8mjE9aHaUlkaaO7+t+SpWTt1
         bI5g93EAzl5sN6/0pyIi4oFNS6EVPvsQGYIkCV7hhV48ywMbwzDWYwUSWZjRNDVH+3Ed
         pvx5H9G+7IPklHJOZp4a6UHpCAB4i4LXb/Ikd6iGflKN3KRahTUMAZ5AZi1mT51XQtDx
         6895oIqGSF2GLtfkrIaqEn/GMjqltVhQgl+BnceCHia9+3fN/H/RgGHOuZXxPBhWGly0
         WtF1Eb17iP2BirjTJC9oVsRbyAxWpiA9jxloWsn1AudZu0sLQ4AsEX1Av47Eih01VX0e
         Ba1w==
X-Forwarded-Encrypted: i=1; AL+hErGZIksIIlP8WLMQQvBB3qK5MALfrunSJ5J50BIRZqbN6TwuyDLa0qyLR0y05TYQOdSaAHhzbye8JdreAg==@vger.kernel.org
X-Gm-Message-State: AB4q+uH8f7JyQgBtoENvrdO4SR60xizVKp7nw/qHXzk04YzBrAcjVtbP
	sUC/UbJxdBo2Yq+selkAD85YpJFuXfk47uJd/zoainZiAgrehO9BPmQUGLSqiyklbyGazHzIx9+
	hvdAlhpQS2fKQFhQ54zZJwnVoCpSh6ycu6X/3
X-Gm-Gg: AZFdTZeqDnvr8uDe7RgGmf9kCV6K1kTJ2YnE7LyrY29Y5UKujMVzYrbJH0kgUB7DQWx
	xtLw0Rh8aP2j+dsEJOlWkE6RWMDZFeoGaiq9wbtDOibe5EyIhlEC65efqPbCT8efbbaqzJDGRTr
	egWiJHW6iUU1kp55+ZoLYRpke457w8b/ffJ6zUkh3KwWft9Zkoj+V4gwQWHyMGibbIFXfz85R3K
	mDNWAwANk8GfG9JOpmEBz72H7n4SX8rVGWZUmGIlYN5mPsuWOQ7HltsrIgbRU7+56hH6sUmNPbw
	L3cCMODVcUtnm+olooVJeDohd30lcQ6fK2tLsJhOxzq5zEEiX5ZhflmMc491s5TDT40Jkgyyuy+
	wwa5ufFXbL4eXaIGDz9L4Re1v9LqgTFgpQ0Qe7g4EK1teVRueISyAbCRJglCd+xpykWJFHtMDgR
	SCXetaQCNJ697sFZD48pUdgLzkYYaCqvljkRglr22X/Of1+gEm0AM4zp5d9exSFcCjYk2Aq9ZY
X-Received: by 2002:a05:7300:4794:b0:36c:a3ae:936e with SMTP id
 5a478bee46e88-38a921e394amr4476648eec.5.1797687897091; Sat, 19 Dec 2026
 05:44:57 -0800 (PST)
X-Mailing-List: linux-tegra@vger.kernel.org
List-Id: <linux-tegra.vger.kernel.org>
List-Post: <mailto:linux-tegra@vger.kernel.org>
List-Help: <mailto:linux-tegra+help@vger.kernel.org>
List-Subscribe: <mailto:linux-tegra+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-tegra+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-tegra+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261219-tegra114-mipi-cal-parent-v1-1-de4abf356c2f@gmail.com>
In-Reply-To: <20261219-tegra114-mipi-cal-parent-v1-1-de4abf356c2f@gmail.com>
From: Svyatoslav Ryhel <clamor95@gmail.com>
Date: Sat, 19 Dec 2026 15:44:45 +0200
X-Gm-Features: Aa3M54rtC_vv33zsGNGEfAJfODnvgKJfYgxm-qVXEppmdsxHzB7U2pKi68y1KcM
Message-ID: <CAPVz0n3+5k8YUq3x83VC7W=LDm=Oe3bb2K9q9nQL_O-BB7Uqyg@mail.gmail.com>
Subject: Re: [PATCH] clk: tegra114: Parent mipi-cal to pll_p_out3
To: azkali.limited@gmail.com
Cc: Prashant Gaikwad <pgaikwad@nvidia.com>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, 
	Thierry Reding <thierry.reding@kernel.org>, Jonathan Hunter <jonathanh@nvidia.com>, 
	linux-clk@vger.kernel.org, linux-tegra@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

=D1=81=D0=B1, 19 =D0=B3=D1=80=D1=83=D0=B4. 2026=E2=80=AF=D1=80. =D0=BE 13:5=
9 Alexandre Hamamdjian via B4 Relay
<devnull+azkali.limited.gmail.com@kernel.org> =D0=BF=D0=B8=D1=88=D0=B5:
>
> From: Alexandre Hamamdjian <azkali.limited@gmail.com>
>
> The MIPI calibration logic on Tegra114 runs from PLL_P_OUT3. The
> downstream kernel enables it as "mipi-cal-fixed" next to the mipi-cal
> gate. Mainline has the gate under clk_m, so nothing turns PLL_P_OUT3 on
> and the DSI calibration times out unless the bootloader left it running:
>
>   tegra-dsi 54300000.dsi: MIPI calibration failed: -110
>
> Parent the gate to pll_p_out3, the way Tegra124 has it under clk72mhz.
> Drop CLK_SET_RATE_PARENT with it, the gate has no business changing the
> rate of a PLL output that other clocks share.
>
> Signed-off-by: Alexandre Hamamdjian <azkali.limited@gmail.com>
> ---
> Seen on the NVIDIA SHIELD Portable (roth), where the bootloader leaves
> PLL_P_OUT3 off. With this change the calibration passes at boot and on
> every panel power up, and PLL_P_OUT3 is on only while it runs.
>
> This uncovers a clock enable leak in the MIPI calibration driver that
> keeps PLL_P_OUT3 on after the first panel power down. The fix is at
>
>   https://lore.kernel.org/r/20261219-tegra-mipi-clk-leak-v1-1-92b329c6a8c=
2@gmail.com
>
> and has no dependency on this patch.
>
> Tested on top of v7.4-rc7, build tested on linux-next.
>
> I wrote the change. The Claude AI assistant found the second clock by
> comparing with the downstream kernel, drafted this commit message and ran
> the builds and the tests on the device.
> ---
>  drivers/clk/tegra/clk-tegra114.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/clk/tegra/clk-tegra114.c b/drivers/clk/tegra/clk-teg=
ra114.c
> index 392eacf91e35..53899f2b1772 100644
> --- a/drivers/clk/tegra/clk-tegra114.c
> +++ b/drivers/clk/tegra/clk-tegra114.c
> @@ -1061,8 +1061,8 @@ static __init void tegra114_periph_clk_init(void __=
iomem *clk_base,
>                                     &emc_lock);
>         clks[TEGRA114_CLK_MC] =3D clk;
>
> -       clk =3D tegra_clk_register_periph_gate("mipi-cal", "clk_m", 0, cl=
k_base,
> -                                            CLK_SET_RATE_PARENT, 56,
> +       clk =3D tegra_clk_register_periph_gate("mipi-cal", "pll_p_out3", =
0,
> +                                            clk_base, 0, 56,
>                                              periph_clk_enb_refcnt);
>         clks[TEGRA114_CLK_MIPI_CAL] =3D clk;
>
>
> ---
> base-commit: 4ec6bc80cce1534fe02ad10f031a47952b7affa7
> change-id: 20261219-tegra114-mipi-cal-parent-e00669271c29
>
> Best regards,
> --
> Alexandre Hamamdjian <azkali.limited@gmail.com>
>
>

NAK

Existing patch sent 30th of Sep 2026:
https://lore.kernel.org/all/20260930-b4-dalmore-fixes-mipical-clk-v1-1-0518=
be6c7979@nvidia.com/

Yet again, maybe you should consider checking LKML beforehead?
