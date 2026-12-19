Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797687498;
	b=c8Gwv1qL7wDETsFpKkEnL80nkxpTJkwOjgXN0PcLCzxs3/jtbQTBVOkOzCPuiqtwVufP
	 6EAM1PL90x20xC36jzK7E2ZXmFlD2p57zyuN9zKQ7Wgc9s9QaVGTC1HbI7Yyr7g2oRNcW
	 gt7iTUfzdH+ILEOmrfMPlh6/+NkWB+yZIMJKV/4ozn3KKaFhnylBZ5uAr0He8ZBwADnLe
	 L3fgse+R+Or0tXtew9tVE0mnebvTQgtduT+we5xOAxInEWNSCTxtw7ues4KenvN5R3Ema
	 sm0Qm2N936RZUc9nKSVLFTFho/jf0fE03Hyvrd5aXmuAkAPm9Q8ay95jILY6F6SavFA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797687498;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=v1VY3h8R/SQnAxwy1jUD7ehmWuOqeLnssRwA6zHIQuk=;
	b=f4G4Whv04McJs0PBerD+iaJhDZFMg6rkSpkBr0KfHfaxOg+d4hqAnPMDz8OVpRlOZJFD
	 svnjND2ixgjEgek/fxUefzpPjUsh2MfSJ2ybL8+oyuJ9ynBd+EC9yzvUlRSdT5gqszvwK
	 WqUp4roxxUV5JaxvYbx31/7QdTgCA4Z68MFinAHtSA+D1bAeLxnGd/XWe3ZUTuJx7Zuuo
	 2Di/56PKZdqDHKba8hA1HUODb8V6vUPyjxTf/7TvGt8NUtWvbnZcMq+jqw16HikrVc2uO
	 IDXgeTh6JaY2bXDGRxPcoLiRfVf5pm7VhAhoZQ56bVc8JOvHgZ+HFZ2CjYvPE4E5vIw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gjufRJJ0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEB08606A32F
	for <linux-tegra@vger.kernel.org>; Sat, 19 Dec 2026 13:38:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEB08606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gjufRJJ0
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-386bd881d39so5868984eec.1
        for <linux-tegra@vger.kernel.org>; Sat, 19 Dec 2026 05:38:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797687497; cv=none;
        d=google.com; s=arc-20260327;
        b=eYxTv7vXTsU22R6gdBeWpPgLlh/cGH/yo5KUjLzhekcDjHW5s5CfnhBmV84QkuTdj+
         p/axKsVjJmiOm8HQPufsN04BMyFFaUI0xdFuKPRjFI0iQDKxn2o8ae85KXtHtsb/Kgpc
         TpiaiJZHCB+d2lI+rESqmciSSQyCV0sdAmJy4UTPUB6jVGkoaGh2Uhk78zji5S4Y6hZh
         Ie5WPpDKT58dUkNnWrUXha7ccHU0YcVg3B0o8SLjz76ANyosCNr4icptKZdfsDhTawQn
         fj3ya8W4cPowId01EyoqCZN2tws+YtEjbXEdQ2D8sb4f+O+KCnhzJj/d+Lc/9unYSIYq
         ctHQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=v1VY3h8R/SQnAxwy1jUD7ehmWuOqeLnssRwA6zHIQuk=;
        fh=9Nr+NOGUeDmadMhzzjuA15TgdATmxmRUJEFBuxtQS/o=;
        b=XxsS6jJom4Sc1N0Wav3t8mROh6PEFKBUHZavvC+q+UwU3I/FHaQn1AImR6f4N6H6RP
         Z9zfGRc09hwun3+w6Lzp9i/Ty1LivbLmXexcFbhzNHn91/nlcp8yiCoWNobPDEnYEWKH
         upJnNIzIV/RgBXN2jR5g7eQ1xCtbSid0rfJfugsb2+QCOCe+49N+8TXHbF1T5Xc9VEvq
         65YQJAqYEtpJnIi5TjzUNAZ6Us4/BATAdMSJAJR6mgo7HJwos0c49uN07g0eQnTAFaTa
         XFK2U07xVJMeh4wEY+qhSaqufLhaWge40NJXhMKHUvzfwl5+doDE2wgrqMaXP7vSxpji
         WKYA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797687497; x=1798292297; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=v1VY3h8R/SQnAxwy1jUD7ehmWuOqeLnssRwA6zHIQuk=;
        b=gjufRJJ0qHv7fPmgc07f48VxOAxRLKLUlVI1iukyPktbIlMDbyDoeNzVRQDzhEkF7s
         0aecr6Wqc4jDph8u1h/OnhMXFzmzr7GPmj4/0TBANLIkA2PLavOTgz5cciGGgwh6v8oP
         SWVNVpgzNO36pfo+RI2TNGo/fkTNbl5NtTFfxYOSwBrochtbuSVLD8n7ijmGvuVFu59j
         9euZDhbawWa4QU5evO4LukoxzE8hQWNOUzPLKX59WLc8OuCPVYVHCrx2gvwzEDlZFYpB
         2HqYlSd0MAaUktCfTiYKZodehn4K2wGHco0WhTmUSs4zv4yB2n65J+pdSHHCLyvhNf0+
         7x+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797687497; x=1798292297;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v1VY3h8R/SQnAxwy1jUD7ehmWuOqeLnssRwA6zHIQuk=;
        b=eaoqW+dMpTikpVxbADKbz+1QULHCngdku6Ncf1D7fYk/FXy0GWoMfEtESMhE4EqSHO
         QbKqkgX6f8SK8BLfCki5McQ1kHozv+iu8HnFWC1dKW/aKBQnvpP2DdAQqXrXkhr5YRdM
         6ywNSTJ1UKV+xGJ58nz/eG3nQAEv7+AtinhRLEUS3jmeBBVMWIVGJs9cm+x9+sm1pAEA
         SQmn7m/h5kz6496HUG6vG9va3BOkmtleNNOeMHv8nC+3EtGm/Hgo2jdktOFCTsdvjJfQ
         WE5STsuox1gMXriHIJsbPO7sL1mK1empFFiv/5AYrO4xdUMqsJVe5qkBPBPsahl8p9p/
         wNyg==
X-Forwarded-Encrypted: i=1; AL+hErFL/t7J6nwk+FM+SJDmq/d/D3LCU8QvMy6e/Y5LwOH9V5fVYHzTezJXREYOE4aN9PuYa2UWmow4IiqAXw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHcjZgEwXoNJWz85WlNoRJpLdESf+sD2c12KJAOK0zj5u7pV+Zx
	aAipnhQGut6pQ8v81WPvqCWEmYFSba6F/he+5XPh6WIHazHtIJhp0yqeT1tnA9tXTH4xHhtAetT
	NxQeDudyX0OM24o+3y1t4dbC4dZICv4o=
X-Gm-Gg: AZFdTZfKqd/55oR3g35vjxbfn32ZrInMbH5/btYzIBeddKCcZtVtPluLRZK6HdnS1Pj
	ot+Qk4YgFp11tWLWb336w9SPDpZpdV46uRZDs+y1j6II+8Rl2b11IVLXCoGmGVGgcdxn8IS9RC7
	74GHY9XKcO4o4AJcHehLrAirEUlYeHDERhFtrntv0twJ+1J3FfT+TzWL6xMFMJ2UF13xkUaH266
	A+/L2/ngQvVu4GIAsLDfJwzxWfyTO1HSsrelaf7n7bitZoKKKNT/c3yIHNAj7Tpegj4E8yyisuC
	fx1gmFgVo/HywYvQBTyZfvn92nNhXYR7MWfEM+udRxt6h0Cpx+vLaqeyRHU+yUfdL9yJcP+Ye6Y
	/Jrf0zneea7vanvqNLTFoeBkgYQhO8wofdE6hQWQ4T36WJbk0Ba13WVftRdc+hzr1WK8KlJPBtL
	YsqrVoVUpgZdESmNcmV6iHbm3jUTUStHY2Z/brh3Evwx79yAAWM8c=
X-Received: by 2002:a05:7300:6d2c:b0:38a:3d57:ad5 with SMTP id
 5a478bee46e88-38a9cf41fc0mr2364171eec.11.1797687496875; Sat, 19 Dec 2026
 05:38:16 -0800 (PST)
X-Mailing-List: linux-tegra@vger.kernel.org
List-Id: <linux-tegra.vger.kernel.org>
List-Post: <mailto:linux-tegra@vger.kernel.org>
List-Help: <mailto:linux-tegra+help@vger.kernel.org>
List-Subscribe: <mailto:linux-tegra+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-tegra+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-tegra+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261219-tegra-mipi-clk-leak-v1-1-92b329c6a8c2@gmail.com>
In-Reply-To: <20261219-tegra-mipi-clk-leak-v1-1-92b329c6a8c2@gmail.com>
From: Svyatoslav Ryhel <clamor95@gmail.com>
Date: Sat, 19 Dec 2026 15:38:05 +0200
X-Gm-Features: Aa3M54qhVQBn8mH9MIxVlqwEugg7K3i1ZmBA6rAdReuk1VY3P8dEHvB-dNckWCo
Message-ID: <CAPVz0n0X7385BMjPerbSm8kbL7vyH+y940QK15_+D56mTxn0vA@mail.gmail.com>
Subject: Re: [PATCH] gpu: host1x: mipi: Release the clock on power down
To: azkali.limited@gmail.com
Cc: Thierry Reding <thierry.reding@kernel.org>, Mikko Perttunen <mperttunen@nvidia.com>, 
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Jonathan Hunter <jonathanh@nvidia.com>, Thierry Reding <treding@nvidia.com>, 
	dri-devel@lists.freedesktop.org, linux-tegra@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

=D1=81=D0=B1, 19 =D0=B3=D1=80=D1=83=D0=B4. 2026=E2=80=AF=D1=80. =D0=BE 13:5=
8 Alexandre Hamamdjian via B4 Relay
<devnull+azkali.limited.gmail.com@kernel.org> =D0=BF=D0=B8=D1=88=D0=B5:
>
> From: Alexandre Hamamdjian <azkali.limited@gmail.com>
>
> tegra114_mipi_power_down() enables the calibration clock to write the
> pad registers and never disables it again. Every power down leaks one
> enable and the clock stays on for good.
>
> Fixes: 15372d4be7f0 ("gpu: host1x: mipi: Power down regulators when unuse=
d")
> Signed-off-by: Alexandre Hamamdjian <azkali.limited@gmail.com>
> ---
> Found on the NVIDIA SHIELD Portable (Tegra114) by watching the enable
> count of the mipi-cal clock in clk_summary: it went up by one on every
> panel power down. With this change it is back to 0 after boot and after
> each panel off/on cycle, and the panel still comes back.
>
> Nobody noticed so far as mipi-cal sits under clk_m on Tegra114. A
> separate patch for the clock driver moves it under PLL_P_OUT3, which then
> stays on because of this leak.
>
> Tested on top of v7.4-rc7, build tested on linux-next.
>
> I wrote the change. The Claude AI assistant spotted the growing enable
> count while testing, drafted this commit message and ran the builds and
> the tests on the device.
> ---
>  drivers/gpu/host1x/tegra114-mipi.c | 2 ++
>  1 file changed, 2 insertions(+)
>
> diff --git a/drivers/gpu/host1x/tegra114-mipi.c b/drivers/gpu/host1x/tegr=
a114-mipi.c
> index 49ed05d1a623..06130d453b9e 100644
> --- a/drivers/gpu/host1x/tegra114-mipi.c
> +++ b/drivers/gpu/host1x/tegra114-mipi.c
> @@ -197,6 +197,8 @@ static int tegra114_mipi_power_down(struct tegra_mipi=
 *mipi)
>         value |=3D MIPI_CAL_BIAS_PAD_PDVCLAMP;
>         tegra_mipi_writel(mipi, value, MIPI_CAL_BIAS_PAD_CFG0);
>
> +       clk_disable(mipi->clk);
> +
>         return 0;
>  }
>
>
> ---
> base-commit: 4ec6bc80cce1534fe02ad10f031a47952b7affa7
> change-id: 20261219-tegra-mipi-clk-leak-069460561ad1
>
> Best regards,
> --
> Alexandre Hamamdjian <azkali.limited@gmail.com>
>
>

NAK

Existing patch sent 25th of Oct 2026:
https://lore.kernel.org/lkml/20261025-upstream-host1x-mipi-clk-v1-1-6bc6e75=
5b4cb@tsv-stahl-riesa.de/

Reviewed by me and Mikko.

Maybe you should consider checking LKML before sending your AI slop?
