Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797928745;
	b=AkhSJv9P/dHo6RBFyUVnSzdt+Sb5jiIDqksyt8W3YiNmJ6DhVa22NhbAPMvByXaeUOnL
	 UPU29FEOnj/G2JXXLXAjBsE2IhIZxA0u4aly4rCTz0Nzk31rIZHlOPoqGej+vZdTpH0rP
	 25oQQABRbmEXBil0OKPrOGDrB27wrAAZvNYt8Q4StJwFNo5/u/PSltO9Uj8KqTyJKKjLn
	 EzIdG/YVkvdFZF+psYtNodDvAbdK2dVqybmEF8u4WzZKdUXRoXG/BflW64fs8BW8TMHS6
	 BveqwWabbrnPwyvZqqjIJQvffHTc1QkQbkFK9THZMZadOJ3q90oFj8klt5oYXQ33diQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797928745;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=MAmqYURDygxhTb0zlB/GGhyPCXZR6zGDX0gsAye9Nk8=;
	b=XaC2dLpcqCPnl3qsNxMtytjWGSV5aXRnl3x18DfKe6V5L/1zTYKX1J9WK4ly3tCA0d2P
	 McGY1sVfuPhwwEeu3oHKTihVMZtMKZcLKVQYXEdNexrRFb8fO/q2tPhVv04POGPQp7nOG
	 txXRJ3CBXCxtPSOpHtX/Q0N999f08UBaQizZljUgFAdmIPEo881ciNLig378AgbbaXfM2
	 i/rCcSyrYHf0zKD6eklTiYsGtdaqXHTWyhyVYNVfDL4jjzN33JnsOIzhVH4yeNwGb4qm4
	 A9BYXCOopdBT9KLXM04oryDsO6dC9M3EcSHb3k0l03kit6Uenzw6UakZ7PtzExql4Yg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FEg5s2DQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AA9C606A31A
	for <linux-tegra@vger.kernel.org>; Tue, 22 Dec 2026 08:39:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1AA9C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FEg5s2DQ
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-387486ad5abso1101996eec.0
        for <linux-tegra@vger.kernel.org>; Tue, 22 Dec 2026 00:39:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797928744; cv=none;
        d=google.com; s=arc-20260327;
        b=WgrTWCbmsSezOYK2/Dov3CWVOb3l6upq8wBE7MNO4cVoaa9uuSoyfnTY/Teyq0/VYN
         mrQFhttgBYiF2rPA1TbmzsTMRHlSXlsGtUBtt6lFI/HHKvxYrTDwRKrSY2SNTDLUGuf0
         oheDZ/QGZY1cZPpAY93/CWeW8N6YU9cPsPCuos6Ql/1/JbHnuafJlNDfm0VzMyvZUIUt
         ktw5Pr/0kqvCRlIq6LDBEbYTefNpYB0twlSFWp61ozesT/Vm85jmbR142/IFY8TvqU9j
         fLL8a+LmIm6WeC4qZwBmkMMkCzfEianXlPb+za3ZIj/FJXwGYWmvPxzVcerJXo30pIUr
         i0vw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=MAmqYURDygxhTb0zlB/GGhyPCXZR6zGDX0gsAye9Nk8=;
        fh=IvjO8TRS27yWS2KdIzqEmcFpsXEM5tqVCaZzVvczD4Y=;
        b=E2y5Xd8IhvzY1TldHam5rp/T7xMeeJgucWoN39f83eBpnppTH6p7gY4N4YviKxbacZ
         oV0ZzxEyiq5JfnxXR+CsbB0wk0DYR6ohxgMerajOHhcq+xkUd/CpRxwrmKIY6hmr2Of1
         0Nek+jGNXDxeg5m6di0kMEIlgFPlPSRl7i4A0NVWZAQJDOkJEt71+ukS6bSF+BNrKNAk
         lW+PEBp4ZPCEEJ4WrfWgjD69Vqh+3fvcmPV1JbmOWJooJlieBk06Il4Xy8EmNnP5SUQl
         2zg15CYE9oPR1yONp4MG9pBR5YJdblqEDPR8DN0asmPVrS6JX5CsSYkA9Hi+cL52v4lS
         sc4g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797928744; x=1798533544; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=MAmqYURDygxhTb0zlB/GGhyPCXZR6zGDX0gsAye9Nk8=;
        b=FEg5s2DQ2yWwxQ+ovlQlMSvLuIuHow75Mms8zsj17rGbU0sDRrSK0U9t4Rnu+Y4uSo
         D1wSqC9jrEuSFhztEp/gwYu+BxXQhiDG8b+PkqySVzfbrQl4aIoqookooj+Hem5ikV/Q
         KXpKWiCwNVuNXNJlADkN+AqZDQ2IOd1+Ew612oF0wdJ4hN6BK4JaE45Bp7m+YyTeraZq
         kS/DeV4WONh1qmKHQyUG6u8n9UHLlKyOMC86nml6TNySfPfN4ImROBmvyXDBIiK6zKxS
         d11VyUDJBtuDioiG736chjdGXIsR30YdOvsTGV3U5zIGWqHUOOP84mYMQq97T2TELRZy
         zPlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797928744; x=1798533544;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MAmqYURDygxhTb0zlB/GGhyPCXZR6zGDX0gsAye9Nk8=;
        b=WT+sh0z+yxfKgIfmMRx2wA3j3kgJXZ1KcONn+jYop7q3l6bNq0LaMMM4mX91cTssEK
         O9++53R3d0lyE5Mnwj6xxFvgowJ2ajyv0eyk8vyA0TuK9kPDg7zNyVwafLOqGowCI8YV
         OPI/d52FNYbNVMsyYQJICCL2c4Z9aVlEGIoH9t8LsBKvy+giq7Od09u92v8TSqL4fDzd
         ETAOO02UX2zfbbthSZeXMS86ko4oagSPbAX86wE+8f+aRCp5r/2EHe8EuL/374GcXA5L
         x2FOhsB2oDXhXCgB7RPhNSCejEgicVMtOCaxVth6xn3F7Vix8ns627PBqis4b8QXkn2o
         LZ5Q==
X-Forwarded-Encrypted: i=1; AL+hErFR5+aDPXUw8ogrrOpXeazdEwRi57vErodbin2wfpVx0TUdf3YCBuKGxbN3brGIa0zf0FiRrPfgWm6E9g==@vger.kernel.org
X-Gm-Message-State: AB4q+uH+ddOHlIwEyYu9RQvgvyl06Oz1iL87oCCiPIqGtjRSbuMBSPln
	rWIzyhs4tYU2bz4eNMxAHssHCu0aL4IfVwS4Meir3SfL8t3dMHoItLbapgcriOhWPmgHP1fdA3G
	FA2p8Ebw4ARUBOKZlpt4nwFiI0b03uDQ=
X-Gm-Gg: AZFdTZfDC/OiCF8r9NMLifEPfpfqx5+4zB6OnuZpN1XGhGWfhQUKUXojB9UUMLEVjKy
	FEtQBCfZZSf2N15NOJ5++CZ3KwmRW4BZ9x8pAaTHQ8PrdSCFHJhdB27+UgAtW4zeen6TbaDahgJ
	SJc+VvCRjZWkWaN/Wombs/KtpbLmrxfA0tqV1vGm7K0xWWkrm4LmlzkwBDRHD7lJoix0hJkF3PA
	IBuwZAzdDNLpFnYjxU8ssr8/zZgl6tyFvyF9W7fS20PTukhEpnDUn3uQJwE4fNnWeuhL0+7i+UB
	a/PWkT6xGA6mTgJ/msPLuFDAn63W6D1J3Ho5hM+Q0rv2jkm3UxpAqi5sGGi+CWdUmm7J4Om1q4t
	5RZkEuyVmNVxdnIUhnYh+ifsC83CD7PPzaloG9/W95uBK7x/j0FQA8UhYErj9fMWy3stiufqES+
	fCpR01G5hbolnLMEHDly5DNspZeKL8KwU+Gbu479yuMYcwy0ZQwP0=
X-Received: by 2002:a05:7300:6917:b0:38a:c571:98e0 with SMTP id
 5a478bee46e88-38b27877a58mr1594260eec.25.1797928744051; Tue, 22 Dec 2026
 00:39:04 -0800 (PST)
X-Mailing-List: linux-tegra@vger.kernel.org
List-Id: <linux-tegra.vger.kernel.org>
List-Post: <mailto:linux-tegra@vger.kernel.org>
List-Help: <mailto:linux-tegra+help@vger.kernel.org>
List-Subscribe: <mailto:linux-tegra+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-tegra+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-tegra+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261222-tegra-dsi-dphy-ps-v1-1-8b21cb036ae1@gmail.com>
In-Reply-To: <20261222-tegra-dsi-dphy-ps-v1-1-8b21cb036ae1@gmail.com>
From: Svyatoslav Ryhel <clamor95@gmail.com>
Date: Tue, 22 Dec 2026 10:38:52 +0200
X-Gm-Features: Aa3M54qI9eSbh17Ixhitqdb52QiXVp7d2mQQZgT1-zRB_fhSDs1PoB4Gy3meJjE
Message-ID: <CAPVz0n0kZK9x4-bGB5mFzXpPM5WsXQXDf1HRHCYvMXWUh1KZRw@mail.gmail.com>
Subject: Re: [PATCH] drm/tegra: dsi: Compute D-PHY timings in picoseconds and
 fix T_CLK-PRE
To: azkali.limited@gmail.com
Cc: Thierry Reding <thierry.reding@kernel.org>, Mikko Perttunen <mperttunen@nvidia.com>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Jonathan Hunter <jonathanh@nvidia.com>, Thierry Reding <treding@nvidia.com>, 
	dri-devel@lists.freedesktop.org, linux-tegra@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

=D0=BF=D0=BD, 21 =D0=B3=D1=80=D1=83=D0=B4. 2026=E2=80=AF=D1=80. =D0=BE 19:5=
3 Alexandre Hamamdjian via B4 Relay
<devnull+azkali.limited.gmail.com@kernel.org> =D0=BF=D0=B8=D1=88=D0=B5:
>
> From: Alexandre Hamamdjian <azkali.limited@gmail.com>
>
> tegra_dsi_encoder_atomic_check() computes state->period in integer
> nanoseconds via DIV_ROUND_CLOSEST(NSEC_PER_SEC, plld), which introduces
> a 50% quantization jump from 2 ns to 3 ns at plld =3D 400 MHz. In
> addition, mipi_dphy_timing_get_default() hardcodes timing->clkpre to 8
> (ns) instead of 8 * period (8 UI per MIPI D-PHY spec v1.2, Section 6.9,
> Table 14).
>
> Whenever the byte clock period exceeds 16 ns (plld < 400 MHz),
> DSI_TIMING_FIELD(timing->clkpre, byte_period, 1) evaluates
> DIV_ROUND_CLOSEST(8, byte_period) - 1 =3D 0 - 1, wrapping & 0xff to 0xff
> (255 byte clocks) in DSI_PHY_TIMING_2 and causing DSI command transfers
> to time out (-ETIMEDOUT).
>
> Convert state->period (using DIV_ROUND_CLOSEST_ULL(1000000000000ULL,
> plld)) and the Tegra-private mipi-phy timing table/validator to
> picoseconds, and express clkpre as 8 * period.
>
> This is a complementary fix for the LG LH500WX1-SD03 panel driver series
> (v2), whose 60 Hz mode (66347 kHz, plld =3D 399 MHz) triggers the bug.
> Tested on an NVIDIA SHIELD Portable (tegra114-roth) across boot and
> DPMS off/on cycles.
>
> Fixes: dec727399a4b ("drm/tegra: Add DSI support")
> Signed-off-by: Alexandre Hamamdjian <azkali.limited@gmail.com>
> ---
> I wrote the timing conversion and T_CLK-PRE changes. An AI assistant
> helped diagnose the integer-ns rounding and T_CLK-PRE underflow, drafted
> this commit message, and ran the builds and on-device tests.
> ---
>  drivers/gpu/drm/tegra/dsi.c      | 19 ++++++-----
>  drivers/gpu/drm/tegra/mipi-phy.c | 72 ++++++++++++++++++++--------------=
------
>  drivers/gpu/drm/tegra/mipi-phy.h |  2 +-
>  3 files changed, 47 insertions(+), 46 deletions(-)
>
> diff --git a/drivers/gpu/drm/tegra/dsi.c b/drivers/gpu/drm/tegra/dsi.c
> index b5806a53e75a..fd37ef3bb80d 100644
> --- a/drivers/gpu/drm/tegra/dsi.c
> +++ b/drivers/gpu/drm/tegra/dsi.c
> @@ -785,18 +785,19 @@ static void tegra_dsi_soft_reset(struct tegra_dsi *=
dsi)
>                 tegra_dsi_soft_reset(dsi->slave);
>  }
>
> -static struct drm_connector_state *
> -tegra_dsi_connector_create_state(struct drm_connector *connector)
> +static void tegra_dsi_connector_reset(struct drm_connector *connector)
>  {
> -       struct tegra_dsi_state *state;
> +       struct tegra_dsi_state *state =3D kzalloc_obj(*state);
>
> -       state =3D kzalloc_obj(*state);
>         if (!state)
> -               return ERR_PTR(-ENOMEM);
> +               return;
>
> -       __drm_atomic_helper_connector_state_init(&state->base, connector)=
;
> +       if (connector->state) {
> +               __drm_atomic_helper_connector_destroy_state(connector->st=
ate);
> +               kfree(connector->state);
> +       }
>
> -       return &state->base;
> +       __drm_atomic_helper_connector_reset(connector, &state->base);
>  }
>
>  static struct drm_connector_state *
> @@ -816,10 +817,10 @@ tegra_dsi_connector_duplicate_state(struct drm_conn=
ector *connector)
>  }
>
>  static const struct drm_connector_funcs tegra_dsi_connector_funcs =3D {
> +       .reset =3D tegra_dsi_connector_reset,
>         .detect =3D tegra_output_connector_detect,
>         .fill_modes =3D drm_helper_probe_single_connector_modes,
>         .destroy =3D tegra_output_connector_destroy,
> -       .atomic_create_state =3D tegra_dsi_connector_create_state,

This is a stray change reverting commit c5c0e4821938 ("drm/tegra:
Convert to atomic_create_state")

>         .atomic_duplicate_state =3D tegra_dsi_connector_duplicate_state,
>         .atomic_destroy_state =3D drm_atomic_helper_connector_destroy_sta=
te,
>         .late_register =3D tegra_dsi_late_register,
> @@ -1013,7 +1014,7 @@ tegra_dsi_encoder_atomic_check(struct drm_encoder *=
encoder,
>          * Compute bit clock and round up to the next MHz.
>          */
>         plld =3D DIV_ROUND_UP(state->bclk * 8, USEC_PER_SEC) * USEC_PER_S=
EC;
> -       state->period =3D DIV_ROUND_CLOSEST(NSEC_PER_SEC, plld);
> +       state->period =3D DIV_ROUND_CLOSEST_ULL(1000000000000ULL, plld);

Since there is not PSEC_PER_SEC definition, you can either use PICO
from units.h or define PSEC_PER_SEC locally with TODO note. And
DIV_ROUND_CLOSEST_ULL seems not enough, you would need
DIV64_U64_ROUND_CLOSEST here.

>
>         err =3D mipi_dphy_timing_get_default(&state->timing, state->perio=
d);
>         if (err < 0)
> diff --git a/drivers/gpu/drm/tegra/mipi-phy.c b/drivers/gpu/drm/tegra/mip=
i-phy.c
> index 4fe05f2df637..60f0c34e2265 100644
> --- a/drivers/gpu/drm/tegra/mipi-phy.c
> +++ b/drivers/gpu/drm/tegra/mipi-phy.c
> @@ -17,20 +17,20 @@ int mipi_dphy_timing_get_default(struct mipi_dphy_tim=
ing *timing,
>                                  unsigned long period)
>  {
>         timing->clkmiss =3D 0;
> -       timing->clkpost =3D 70 + 52 * period;
> -       timing->clkpre =3D 8;
> -       timing->clkprepare =3D 65;
> -       timing->clksettle =3D 95;
> +       timing->clkpost =3D 70000 + 52 * period;
> +       timing->clkpre =3D 8 * period;
> +       timing->clkprepare =3D 65000;
> +       timing->clksettle =3D 95000;
>         timing->clktermen =3D 0;
> -       timing->clktrail =3D 80;
> -       timing->clkzero =3D 260;
> +       timing->clktrail =3D 80000;
> +       timing->clkzero =3D 260000;
>         timing->dtermen =3D 0;
>         timing->eot =3D 0;
> -       timing->hsexit =3D 120;
> -       timing->hsprepare =3D 65 + 5 * period;
> -       timing->hszero =3D 145 + 5 * period;
> -       timing->hssettle =3D 85 + 6 * period;
> -       timing->hsskip =3D 40;
> +       timing->hsexit =3D 120000;
> +       timing->hsprepare =3D 65000 + 5 * period;
> +       timing->hszero =3D 145000 + 5 * period;
> +       timing->hssettle =3D 85000 + 6 * period;
> +       timing->hsskip =3D 40000;
>
>         /*
>          * The MIPI D-PHY specification (Section 6.9, v1.2, Table 14, Pag=
e 40)
> @@ -43,14 +43,14 @@ int mipi_dphy_timing_get_default(struct mipi_dphy_tim=
ing *timing,
>          * not parameterize on anything other that period, so this code w=
ill
>          * assumes that reverse-direction HS mode is supported and uses n=
 =3D 4.
>          */
> -       timing->hstrail =3D max(4 * 8 * period, 60 + 4 * 4 * period);
> +       timing->hstrail =3D max(4 * 8 * period, 60000 + 4 * 4 * period);
>
> -       timing->init =3D 100000;
> -       timing->lpx =3D 60;
> +       timing->init =3D 100000000;
> +       timing->lpx =3D 60000;
>         timing->taget =3D 5 * timing->lpx;
>         timing->tago =3D 4 * timing->lpx;
>         timing->tasure =3D 2 * timing->lpx;
> -       timing->wakeup =3D 1000000;
> +       timing->wakeup =3D 1000000000;
>
>         return 0;
>  }
> @@ -62,60 +62,60 @@ int mipi_dphy_timing_get_default(struct mipi_dphy_tim=
ing *timing,
>  int mipi_dphy_timing_validate(struct mipi_dphy_timing *timing,
>                               unsigned long period)
>  {
> -       if (timing->clkmiss > 60)
> +       if (timing->clkmiss > 60000)
>                 return -EINVAL;
>
> -       if (timing->clkpost < (60 + 52 * period))
> +       if (timing->clkpost < (60000 + 52 * period))
>                 return -EINVAL;
>
> -       if (timing->clkpre < 8)
> +       if (timing->clkpre < 8 * period)
>                 return -EINVAL;
>
> -       if (timing->clkprepare < 38 || timing->clkprepare > 95)
> +       if (timing->clkprepare < 38000 || timing->clkprepare > 95000)
>                 return -EINVAL;
>
> -       if (timing->clksettle < 95 || timing->clksettle > 300)
> +       if (timing->clksettle < 95000 || timing->clksettle > 300000)
>                 return -EINVAL;
>
> -       if (timing->clktermen > 38)
> +       if (timing->clktermen > 38000)
>                 return -EINVAL;
>
> -       if (timing->clktrail < 60)
> +       if (timing->clktrail < 60000)
>                 return -EINVAL;
>
> -       if (timing->clkprepare + timing->clkzero < 300)
> +       if (timing->clkprepare + timing->clkzero < 300000)
>                 return -EINVAL;
>
> -       if (timing->dtermen > 35 + 4 * period)
> +       if (timing->dtermen > 35000 + 4 * period)
>                 return -EINVAL;
>
> -       if (timing->eot > 105 + 12 * period)
> +       if (timing->eot > 105000 + 12 * period)
>                 return -EINVAL;
>
> -       if (timing->hsexit < 100)
> +       if (timing->hsexit < 100000)
>                 return -EINVAL;
>
> -       if (timing->hsprepare < 40 + 4 * period ||
> -           timing->hsprepare > 85 + 6 * period)
> +       if (timing->hsprepare < 40000 + 4 * period ||
> +           timing->hsprepare > 85000 + 6 * period)
>                 return -EINVAL;
>
> -       if (timing->hsprepare + timing->hszero < 145 + 10 * period)
> +       if (timing->hsprepare + timing->hszero < 145000 + 10 * period)
>                 return -EINVAL;
>
> -       if ((timing->hssettle < 85 + 6 * period) ||
> -           (timing->hssettle > 145 + 10 * period))
> +       if ((timing->hssettle < 85000 + 6 * period) ||
> +           (timing->hssettle > 145000 + 10 * period))
>                 return -EINVAL;
>
> -       if (timing->hsskip < 40 || timing->hsskip > 55 + 4 * period)
> +       if (timing->hsskip < 40000 || timing->hsskip > 55000 + 4 * period=
)
>                 return -EINVAL;
>
> -       if (timing->hstrail < max(8 * period, 60 + 4 * period))
> +       if (timing->hstrail < max(8 * period, 60000 + 4 * period))
>                 return -EINVAL;
>
> -       if (timing->init < 100000)
> +       if (timing->init < 100000000)
>                 return -EINVAL;
>
> -       if (timing->lpx < 50)
> +       if (timing->lpx < 50000)
>                 return -EINVAL;
>
>         if (timing->taget !=3D 5 * timing->lpx)
> @@ -127,7 +127,7 @@ int mipi_dphy_timing_validate(struct mipi_dphy_timing=
 *timing,
>         if (timing->tasure < timing->lpx || timing->tasure > 2 * timing->=
lpx)
>                 return -EINVAL;
>
> -       if (timing->wakeup < 1000000)
> +       if (timing->wakeup < 1000000000)
>                 return -EINVAL;
>
>         return 0;
> diff --git a/drivers/gpu/drm/tegra/mipi-phy.h b/drivers/gpu/drm/tegra/mip=
i-phy.h
> index 41889a75035c..47a1dc2485de 100644
> --- a/drivers/gpu/drm/tegra/mipi-phy.h
> +++ b/drivers/gpu/drm/tegra/mipi-phy.h
> @@ -13,7 +13,7 @@
>   * Alliance Specification for D-PHY, Section 5.9 "Global Operation Timin=
g
>   * Parameters".
>   *
> - * All parameters are specified in nanoseconds.
> + * All parameters are specified in picoseconds.
>   */
>  struct mipi_dphy_timing {
>         unsigned int clkmiss;
>
> ---
> base-commit: 4ec6bc80cce1534fe02ad10f031a47952b7affa7
> change-id: 20261222-tegra-dsi-dphy-ps-37047da1dcd0
>
> Best regards,
> --
> Alexandre Hamamdjian <azkali.limited@gmail.com>
>
>
