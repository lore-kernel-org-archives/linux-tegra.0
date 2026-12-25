Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798184129;
	b=JwjKV0kQQ4aC0M0CC17accRteWYS+tgl26IwCnHRY5FG3C9JdGQVEN9UQ96oSEBM2B6e
	 5UvJvHPIc+DyDQ7gX916ZKpOoO+3tn9bSvv7m/DOAzL4i8TCIEtNj6LGSA/IMz8USU99Z
	 1jEPjMoASZwRCF+90lyYFhUl4gZgunwXDmPtjx5XfdXsJglCHPE0Gl8jN1rYVu4geegXs
	 QwSyDB0VebR7tbFPcUPeLVns+syEspN8kIXYjTOCnqKomKPrf/6h14MAr/u79LUCnFS6L
	 aMGz5HPxQtrYlHsE2pHZCcxoGkg75CnqGlhRJQh8BpTRdgfmRSZZPrbqH2r/ZogdfnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798184129;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ukFpIviPTPijna8SmrjDH/iXamUHLFO4tjaKhRFomSc=;
	b=GOoWF76BSfYLAKCsnGsLSRQBR0BE/XZSfyCY2En8ryaL0mTeObY5dyRIlxp7VY6Qde4S
	 iAEHRbTe7BIKALY0/OPkeLVXPV6rlS2zN4EHNXLJxl8msSHsLHIp8Cc1sTPBvxpIPxpjg
	 EkmE4fVMuiSl/EhebqayYd0iR9gQOedGoBTQkNnu4RssPYfJ9Gd2Tow38G7s95GQXNJLN
	 HxspBzQPKzwxfcXru6nHT1cpfKrF1XbKfjqptpWWC0/9KZoA3j4UTKE4vcAmKjZte7GxT
	 34zPK96yLUD/m0IB/mXiZL7qfNLu+VWd1p9AT9U0ZwEKXj0IDqBfhogrZBAUrZEGegQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jlBPmMzP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD496606A31A;
	Fri, 25 Dec 2026 07:35:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jlBPmMzP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6A2DF1F000D9;
	Fri, 25 Dec 2026 07:35:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798184129;
	bh=ukFpIviPTPijna8SmrjDH/iXamUHLFO4tjaKhRFomSc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jlBPmMzPgsURgTzFYxPVOfbF4EomUhRgA3Za8xxiARG1um/XYKyKINkXE8q8SLJQ3
	 dnEh2bFG0OnBdzMAnURLFtnddIcO65g+lWa4olyAc3WFRVE9xhxoFyHwE4I84Kg3DV
	 T3g8GCo+sac/GyYaSZ/Je1uaiJJZ4hIlsqfrgG2FW1dI1v3IdXcxglR/fuskpELcD0
	 lZ4nTSH+FlM+e8xMfZIWAF4s6EvwaYPVHoxNuyPSFop8OP6NFJSa8LhmwPBM+mdyqq
	 d8SnYkvXkPfNperEMg7xcqpXztlT2EBpF3KeGCROA59EcR7c8RGUEfr76GirLL0dA6
	 IPw/6v0SFf1nA==
Message-ID: <sashiko-outbox-287998@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/4] drm/panel: Add LG LH500WX1-SD03 panel driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexandre Hamamdjian" <azkali.limited@gmail.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, linux-tegra@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261225-lg-lh500wx1-panel-v3-2-bba2e4f7432e@gmail.com>
References: <20261225-lg-lh500wx1-panel-v3-0-bba2e4f7432e@gmail.com>
 <20261225-lg-lh500wx1-panel-v3-2-bba2e4f7432e@gmail.com>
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
Date: Fri, 25 Dec 2026 07:35:28 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] drm/panel: lg_lh500wx1_probe() drops power-supply breaking
  existing DTBs
- [Medium] drm/panel: lh500wx1 clock change triggers Tegra DSI clkpre
  underflow
- [Low] drm/panel: moving lg,lh500wx1-sd03 drops ARM defconfig support
--

commit fad3aa3c252311e168b97f1f3511154145bc100f
Author: Alexandre Hamamdjian <azkali.limited@gmail.com>

drm/panel: Add LG LH500WX1-SD03 panel driver

This commit adds a dedicated MIPI-DSI driver for the LG LH500WX1-SD03
panel with its initialization sequence, power supplies, and reset GPIO,
and removes its entry from panel-simple.

> diff --git a/drivers/gpu/drm/panel/Kconfig b/drivers/gpu/drm/panel/Kconfig
> index 40d186d41eae7..30e62f70ff159 100644
> --- a/drivers/gpu/drm/panel/Kconfig
> +++ b/drivers/gpu/drm/panel/Kconfig
> @@ -598,6 +598,18 @@ config DRM_PANEL_LG_LH400WV3
>  	  To compile this driver as a module, choose M here: the module will
>  	  be called panel-lg-lh400wv3.
> =20
> +config DRM_PANEL_LG_LH500WX1_SD03
> +	tristate "LG LH500WX1-SD03 DSI panel"
> +	depends on OF
> +	depends on DRM_MIPI_DSI
> +	depends on BACKLIGHT_CLASS_DEVICE

[Severity: Low]
Does moving lg,lh500wx1-sd03 out of panel-simple behind a new
default-disabled Kconfig option drop display support in tegra_defconfig
and multi_v7_defconfig?

Both defconfigs enable CONFIG_DRM_PANEL_SIMPLE, which previously built
support for this panel, and neither enables
CONFIG_DRM_PANEL_LG_LH500WX1_SD03.  Without a bound DSI panel driver
calling mipi_dsi_attach(), tegra_dsi_host_attach() never runs and
output->panel stays NULL on the NVIDIA SHIELD Portable.

[ ... ]

> diff --git a/drivers/gpu/drm/panel/panel-lg-lh500wx1-sd03.c b/drivers/gpu=
/drm/panel/panel-lg-lh500wx1-sd03.c
> new file mode 100644
> index 0000000000000..fbe5cef784076
> --- /dev/null
> +++ b/drivers/gpu/drm/panel/panel-lg-lh500wx1-sd03.c

[ ... ]

> +static const struct regulator_bulk_data lg_lh500wx1_supplies[] =3D {
> +	{ .supply =3D "vdd" }, { .supply =3D "vcc" },
> +};

[Severity: Medium]
Will dropping power-supply break existing NVIDIA SHIELD Portable DTBs?

panel-simple previously acquired power-supply, which existing DTBs use for
vdd_lcd.  Because lg_lh500wx1_probe() only requests vdd and vcc, vdd_lcd
is left with zero consumers and regulator_late_cleanup() disables it at
late init, cutting 1.8 V logic power to the panel.

Commit "ARM: tegra: roth: Add panel reset GPIO and power supplies" updates
the in-tree DTS later in this series, but pre-existing DTBs and bisecting
across this commit still hit this regression.

[ ... ]

> +static const struct drm_display_mode lg_lh500wx1_mode =3D {
> +	.clock =3D (720 + 12 + 4 + 112) * (1280 + 8 + 4 + 12) * 60 / 1000,
> +	.hdisplay =3D 720,

[Severity: Medium]
Does changing the pixel clock from 67000 kHz to 66347 kHz trigger an
underflow in tegra_dsi_set_phy_timing()?

On 4-lane RGB888, 66347 kHz lowers plld in
tegra_dsi_encoder_atomic_check() from 402 MHz to 399 MHz, flipping
state->period from 2 ns to 3 ns and the byte-clock period to 24 ns.
mipi_dphy_timing_get_default() sets timing->clkpre to 8 ns, so:

drivers/gpu/drm/tegra/dsi.h:
#define DSI_TIMING_FIELD(value, period, hwinc) \
	((DIV_ROUND_CLOSEST(value, period) - (hwinc)) & 0xff)

With value =3D 8, period =3D 24, and hwinc =3D 1, (0 - 1) & 0xff wraps to 0=
xff
in bits 15:8 of DSI_PHY_TIMING_2, programming 256 byte-clock cycles
(~5.13 us) instead of 1 cycle for T_CLK_PRE on every modeset enable.
Keeping .clock =3D 67000 avoids exposing this underflow.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225-lg-lh500wx=
1-panel-v3-0-bba2e4f7432e@gmail.com?part=3D2
