Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797839420;
	b=Cdu8wyc/WqYBbI9zJ2XgXBG/j86Rw7ji4Mfw6N3mwS2u9alwQ7/CQwV+mouKo2gsIofv
	 QlgOKnyxG+xs9+5Ppfzg0+IJ06FhnTsA8I9aLb4zmjckPBu52Rv8YE3A4TxTae/N5OxB6
	 vXCYdmlIgfDYgPAcFeOUQE3RN5ywbrTPzIZl6NhGK4YGh8FKbt1AaLavxAOkJjWQscqRA
	 cf1TpVQfVgb3hrl1afEWHY80b3WEnigbEVDh74E4tgU+sq18sNgD+SSzaMwsZEh79Hh2x
	 RgSvviR/5v4DRBGGHzFhEtVuuyoOhfzn80lfe53ZmFdSp4lxtMTWLcia9TLRuJclLUg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839420;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=yw9kozmw/B7E+j5G2J1ggy4m5B1H+spgSFbBj49xNdk=;
	b=s68VWw5z77gMycvm+o9TgLXVV+9FlCyznc99IxeOy6ti+FJmHQSyvn5uHWbVqRh5RYuo
	 UvgU/iEdNcxRcndU+bxHY2PSjlg8aXl3qfGjAI0coGkVHr/Qk0teAvo3FDtqKhmxcgXk8
	 7t3bK0qI/kgRygpLvWKQnbVEkig+8cr5RpK/C1ETbiE96BsLrG25P8G/rJbRavSBSTP3M
	 yQTanILtkAHDJJjv8KyaF0JZUYe42WsgMJPMqvjug6H28yKlazvr1Kh4MTutsTEIaOyY4
	 OGwMieZ9FjSwk+zALENac+hO3dzd0jt2cip1+jLL0uZbFsP8m3RxlBGmzv4edvZ5tLQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ISzoC+yi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11CF0606A33A
	for <linux-tegra@vger.kernel.org>; Mon, 21 Dec 2026 07:50:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11CF0606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ISzoC+yi
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38a2a394335so5104265eec.1
        for <linux-tegra@vger.kernel.org>; Sun, 20 Dec 2026 23:50:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797839419; cv=none;
        d=google.com; s=arc-20260327;
        b=UNZXGMjrhBeh8Lhg9QGRYZP0/5ocuJcpf2Gk2JN1uhltghf5gYek0Nw0ZTgqa+i/8f
         pMe7ikn4Rq/Ocnw4s58EV14fVHoKawqgcHVdO9No3RY39PUWS/VDnF3MnXqccfGCbsFy
         2QihqFMs3ndK7reqepK/6egnd3etUahBc+QWuiLrg1BHWSWv5rVMwG0dBcJXF8FZ11cs
         hI3bd/OWLvfpkB5Df4Yy7zLsqNAvM2xsHsyFdzjkcrHuoFUuEQHG5VTeydQH1SGNx+Ej
         WV3SMJekIMZYzw01P4L24ztYKfSntrQmbaQDySp7ziMtaNwSwERLJIL5QmYoAD8EB3z6
         H/LA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=yw9kozmw/B7E+j5G2J1ggy4m5B1H+spgSFbBj49xNdk=;
        fh=nObJds48ND2rgzvT5MKgd1DVbbCUUo5BgEBU4RcR/wk=;
        b=OWraHWfGTxaHl1k73GYNwHXkknYbwGf56SmsManJ0OKTNXAGFgArSYhrctr5ujTUQv
         iOPTS7vvsH+NGz5aedr2kw2yfJYVfnf1VICwwRNQxTcKz6tkie4549R9mwtQZLLS27Xd
         ggvU3NmJlR9073XdF5AXehW47BbYgtDFX5EclEZpMx+2nTjUPp+XSB6JmFvRMf5G2gUY
         UeNwbOUmkV74ijGSnsPQXJ6jPKQidcI06vhu8WGdTBLc36iYn7NasZAEmX+dwqCkn/Vk
         s1aFr2QJivM9zOzzH0iMRTiTE+fKRGuMlLY0DSqqfV7DmJUof0/jwYl4QZnOgDluQwN4
         w99g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797839419; x=1798444219; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yw9kozmw/B7E+j5G2J1ggy4m5B1H+spgSFbBj49xNdk=;
        b=ISzoC+yihV9mhYyzzPWbDoLIUBXOHPoxDnHzrKMIKKuTYE4KBwgR1vdSxCF2VR2m1n
         1zmj61TzZtF3ov9Y/uNx/C67zGPXdqPJj+NzeIHUnUjlK2HevGZD8Gt/fyFVeGOWLiJq
         V9/I+k7/V0xkcQ3UPfk08iZv9RuwN0bVBAukaJniCaOfhoVR6pEYQMjNYaOr3fe6aq9E
         pyRJ2jjOgt7muyixyj296ED8+O8M8PB00+cn/Aq174lwqmI4JlJ0SD9yU1txW1KkEwUM
         CJAGBwanwPaYRXzof1uSFf99NvePXaAkTckMVrFCFZpoW5UKRVwglPpK9HU8TO+5JLqR
         NWcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839419; x=1798444219;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yw9kozmw/B7E+j5G2J1ggy4m5B1H+spgSFbBj49xNdk=;
        b=XatfMymuyk52ynNPx0BC2GBQTUXjwOE7x8fc+fHSMG7JI5llFypTJAWmbGU/NtEnHj
         m98Fxo6YBuaoyTifxNg9SVDH3C8olnWkxmWq/ghDdbQu/XL4p+sErKmJkYGlvV8/mlBH
         yhW5JwgM8KiHecZ7ogkpdsw+jKyylbsVMUHFkXeopemChPQuZhhB3D5kH5+pRhnZ9WKD
         z7eqghOGpIW99zKdaJcq5gFZTqoCCOdz6WEOGZHeiU3fw6pr1TlihGeY8esDUrf/qMZN
         kjw7DDMSfW0OP0up7N/P+EPklR4hl5pikIuNogDFtYu+mv9vI2OMNaOyQiGi6cnbFcwe
         9F/Q==
X-Forwarded-Encrypted: i=1; AL+hErECoUX5aAzSGfCa3kc9QKOCWrodsonr0NEjYFEmpiPstPe2MpODTci5aEiAlwQ8OtOjJPs0q95xOViBWA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGq54oaR0BEEJuHdSM4Z5cf9aln+HMVyNtPCH3sZSNJFCFJYW4M
	yD7uVcvePuTwk6ymjtEMvMjz9/lgXG/NEFWJDj8mRP19zAIpfZSwD3sWl/TyNTi+eBUTbYEFnlc
	m3hl0lFLlKYCUIWHz7pVLklCfWWiiFIk=
X-Gm-Gg: AZFdTZfiGmTIY3vp4dzOAk+aWA7ruu0+5yd9juN9XBT2wI8dxWKv4UXQTA29dm46Gqn
	6oHdWayJFMmX0HYy/v/acTVeavEHcBEBX9Qk/ddgpvjRVasI9LecSEIcmq6Kr2Sf0RHy3MEVf2/
	A4O17cKGZ2qgGOWdqtvkAv3mpC4+TyD0DvwLm5y/B6NCL6BKuXJcP0wdhP3VVEAlh34q1JIfOGQ
	3/+hxvsS88ubEomj9wy9fhGXUjklbR6ZFUcg/HySbxVRV3jghdWmgsWg9lNotuZRj8Qd8d0H6uP
	itwYql/LeLBIPxRo1n4bJ2IdbFP4zsYwsO4AeladWPejC7jNemZvPBWEJlp7i2TRcK93EaqXVOg
	b9Tgt3SefHffdlGb726V/qNzBLKMad2W/fhBMoNM/6TgavT+5gev+RA+FXClI43Q5vqYwcE2Uq0
	mW9FWIFe1dD9Pr8s0lVG8iDkOCXz/fHNc7zUwDfSd/O5auHN7dsmlf
X-Received: by 2002:a05:693c:2295:b0:36f:4981:da16 with SMTP id
 5a478bee46e88-38a9a392ee6mr9288971eec.25.1797839418639; Sun, 20 Dec 2026
 23:50:18 -0800 (PST)
X-Mailing-List: linux-tegra@vger.kernel.org
List-Id: <linux-tegra.vger.kernel.org>
List-Post: <mailto:linux-tegra@vger.kernel.org>
List-Help: <mailto:linux-tegra+help@vger.kernel.org>
List-Subscribe: <mailto:linux-tegra+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-tegra+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-tegra+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261220-lg-lh500wx1-panel-v1-0-e4a5719727f0@gmail.com> <20261220-lg-lh500wx1-panel-v1-2-e4a5719727f0@gmail.com>
In-Reply-To: <20261220-lg-lh500wx1-panel-v1-2-e4a5719727f0@gmail.com>
From: Svyatoslav Ryhel <clamor95@gmail.com>
Date: Mon, 21 Dec 2026 09:50:06 +0200
X-Gm-Features: Aa3M54rL4HlSMRkIiCPHIwGbn6NsRKe-7cbh_VIry5GRY2M2opeUue-PWBQoMfY
Message-ID: <CAPVz0n3zJ7FjSryzrnug8VBJhVKfQ76yvMzz4odmVxpS6D1rEg@mail.gmail.com>
Subject: Re: [PATCH 2/4] drm/panel: Add LG LH500WX1-SD03 panel driver
To: azkali.limited@gmail.com
Cc: Neil Armstrong <neil.armstrong@linaro.org>, Jessica Zhang <jesszhan0024@gmail.com>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Thierry Reding <thierry.reding@gmail.com>, Sam Ravnborg <sam@ravnborg.org>, 
	Thierry Reding <thierry.reding@kernel.org>, Jonathan Hunter <jonathanh@nvidia.com>, 
	dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-tegra@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

=D0=BD=D0=B4, 20 =D0=B3=D1=80=D1=83=D0=B4. 2026=E2=80=AF=D1=80. =D0=BE 06:5=
5 Alexandre Hamamdjian via B4 Relay
<devnull+azkali.limited.gmail.com@kernel.org> =D0=BF=D0=B8=D1=88=D0=B5:
>
> From: Alexandre Hamamdjian <azkali.limited@gmail.com>
>
> The LG LH500WX1-SD03 is the 5" 720x1280 DSI panel of the NVIDIA SHIELD
> Portable. panel-simple only powers it up and relies on the bootloader
> setup, so the picture is smeared after a reset or power cycle.
>
> Add a driver with the init sequence from the NVIDIA downstream kernel,
> both supplies and the reset line. The reset line is left as the
> bootloader set it until prepare(), so the boot splash stays up.
>
> Remove the panel-simple entry, the SHIELD Portable is its only user.
>
> Signed-off-by: Alexandre Hamamdjian <azkali.limited@gmail.com>
> ---
>  drivers/gpu/drm/panel/Kconfig                  |  12 ++
>  drivers/gpu/drm/panel/Makefile                 |   1 +
>  drivers/gpu/drm/panel/panel-lg-lh500wx1-sd03.c | 241 +++++++++++++++++++=
++++++
>  drivers/gpu/drm/panel/panel-simple.c           |  31 ----
>  4 files changed, 254 insertions(+), 31 deletions(-)
>
> diff --git a/drivers/gpu/drm/panel/Kconfig b/drivers/gpu/drm/panel/Kconfi=
g
> index 40d186d41eae..30e62f70ff15 100644
> --- a/drivers/gpu/drm/panel/Kconfig
> +++ b/drivers/gpu/drm/panel/Kconfig
> @@ -598,6 +598,18 @@ config DRM_PANEL_LG_LH400WV3
>           To compile this driver as a module, choose M here: the module w=
ill
>           be called panel-lg-lh400wv3.
>
> +config DRM_PANEL_LG_LH500WX1_SD03
> +       tristate "LG LH500WX1-SD03 DSI panel"
> +       depends on OF
> +       depends on DRM_MIPI_DSI
> +       depends on BACKLIGHT_CLASS_DEVICE
> +       help
> +         Say Y here if you want to enable support for the LG LH500WX1-SD=
03
> +         5.0" 720x1280 MIPI DSI panel found in the NVIDIA SHIELD Portabl=
e.
> +
> +         To compile this driver as a module, choose M here: the module w=
ill
> +         be called panel-lg-lh500wx1-sd03.
> +
>  config DRM_PANEL_LG_SW43408
>         tristate "LG SW43408 panel"
>         depends on GPIOLIB
> diff --git a/drivers/gpu/drm/panel/Makefile b/drivers/gpu/drm/panel/Makef=
ile
> index 964d7c889c63..a73fe18cb7f9 100644
> --- a/drivers/gpu/drm/panel/Makefile
> +++ b/drivers/gpu/drm/panel/Makefile
> @@ -57,6 +57,7 @@ obj-$(CONFIG_DRM_PANEL_LG_LB035Q02) +=3D panel-lg-lb035=
q02.o
>  obj-$(CONFIG_DRM_PANEL_LG_LD070WX3) +=3D panel-lg-ld070wx3.o
>  obj-$(CONFIG_DRM_PANEL_LG_LG4573) +=3D panel-lg-lg4573.o
>  obj-$(CONFIG_DRM_PANEL_LG_LH400WV3) +=3D panel-lg-lh400wv3.o
> +obj-$(CONFIG_DRM_PANEL_LG_LH500WX1_SD03) +=3D panel-lg-lh500wx1-sd03.o
>  obj-$(CONFIG_DRM_PANEL_LG_SW43408) +=3D panel-lg-sw43408.o
>  obj-$(CONFIG_DRM_PANEL_LXD_M9189A) +=3D panel-lxd-m9189a.o
>  obj-$(CONFIG_DRM_PANEL_MAGNACHIP_D53E6EA8966) +=3D panel-magnachip-d53e6=
ea8966.o
> diff --git a/drivers/gpu/drm/panel/panel-lg-lh500wx1-sd03.c b/drivers/gpu=
/drm/panel/panel-lg-lh500wx1-sd03.c
> new file mode 100644
> index 000000000000..cd889b344180
> --- /dev/null
> +++ b/drivers/gpu/drm/panel/panel-lg-lh500wx1-sd03.c
> @@ -0,0 +1,241 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> +/*
> + * LG LH500WX1-SD03 5.0" 720x1280 DSI panel, found in the NVIDIA SHIELD
> + * Portable. The initialization sequence comes from the NVIDIA downstrea=
m
> + * kernel (arch/arm/mach-tegra/board-roth-panel.c).
> + */
> +

This comment does not offer any useful data, it can be removed.

> +#include <linux/delay.h>
> +#include <linux/gpio/consumer.h>
> +#include <linux/mod_devicetable.h>

This header is no longer required.

> +#include <linux/module.h>
> +#include <linux/regulator/consumer.h>
> +
> +#include <video/mipi_display.h>
> +
> +#include <drm/drm_mipi_dsi.h>
> +#include <drm/drm_modes.h>
> +#include <drm/drm_panel.h>
> +#include <drm/drm_probe_helper.h>
> +
> +static const struct regulator_bulk_data lg_lh500wx1_supplies[] =3D {
> +       { .supply =3D "vdd" }, { .supply =3D "vcc" },
> +};
> +
> +struct lg_lh500wx1 {
> +       struct drm_panel panel;
> +       struct mipi_dsi_device *dsi;
> +       struct gpio_desc *reset_gpio;
> +       struct regulator_bulk_data *supplies;
> +};
> +
> +static inline struct lg_lh500wx1 *to_lg_lh500wx1(struct drm_panel *panel=
)
> +{
> +       return container_of(panel, struct lg_lh500wx1, panel);
> +}
> +
> +static int lg_lh500wx1_init(struct lg_lh500wx1 *priv)
> +{
> +       struct mipi_dsi_multi_context ctx =3D { .dsi =3D priv->dsi };
> +
> +       /* DSI interface configuration */
> +       mipi_dsi_generic_write_seq_multi(&ctx, 0xe0, 0x43, 0x00, 0x80, 0x=
00, 0x00);
> +
> +       /* display control 1 and 2 */
> +       mipi_dsi_generic_write_seq_multi(&ctx, 0xb5, 0x34, 0x20, 0x40, 0x=
00, 0x20);
> +       mipi_dsi_generic_write_seq_multi(&ctx, 0xb6, 0x04, 0x74, 0x0f, 0x=
16, 0x13);
> +
> +       /* internal clock */
> +       mipi_dsi_generic_write_seq_multi(&ctx, 0xc0, 0x01, 0x08);
> +
> +       /* power control 1, 3 and 4 */
> +       mipi_dsi_generic_write_seq_multi(&ctx, 0xc1, 0x00);
> +       mipi_dsi_generic_write_seq_multi(&ctx, 0xc3, 0x00, 0x09, 0x10, 0x=
02, 0x00,
> +                                        0x66, 0x00, 0x13, 0x00);
> +       mipi_dsi_generic_write_seq_multi(&ctx, 0xc4, 0x23, 0x24, 0x12, 0x=
12, 0x60);
> +
> +       /* positive and negative gamma for red, green and blue */
> +       mipi_dsi_generic_write_seq_multi(&ctx, 0xd0, 0x21, 0x25, 0x67, 0x=
36, 0x0a,
> +                                        0x06, 0x61, 0x23, 0x03);
> +       mipi_dsi_generic_write_seq_multi(&ctx, 0xd1, 0x31, 0x25, 0x66, 0x=
36, 0x05,
> +                                        0x06, 0x61, 0x23, 0x03);
> +       mipi_dsi_generic_write_seq_multi(&ctx, 0xd2, 0x41, 0x26, 0x56, 0x=
36, 0x0a,
> +                                        0x06, 0x61, 0x23, 0x03);
> +       mipi_dsi_generic_write_seq_multi(&ctx, 0xd3, 0x51, 0x26, 0x55, 0x=
36, 0x05,
> +                                        0x06, 0x61, 0x23, 0x03);
> +       mipi_dsi_generic_write_seq_multi(&ctx, 0xd4, 0x41, 0x26, 0x56, 0x=
36, 0x0a,
> +                                        0x06, 0x61, 0x23, 0x03);
> +       mipi_dsi_generic_write_seq_multi(&ctx, 0xd5, 0x51, 0x26, 0x55, 0x=
36, 0x05,
> +                                        0x06, 0x61, 0x23, 0x03);
> +
> +       /* horizontal and vertical flip, BGR order */
> +       mipi_dsi_dcs_write_seq_multi(&ctx, MIPI_DCS_SET_ADDRESS_MODE, 0x0=
b);
> +
> +       /* OTP 2 */
> +       mipi_dsi_generic_write_seq_multi(&ctx, 0xf9, 0x00);
> +
> +       /* power control 2, stepped up */
> +       mipi_dsi_generic_write_seq_multi(&ctx, 0xc2, 0x02);
> +       mipi_dsi_msleep(&ctx, 20);
> +       mipi_dsi_generic_write_seq_multi(&ctx, 0xc2, 0x06);
> +       mipi_dsi_msleep(&ctx, 20);
> +       mipi_dsi_generic_write_seq_multi(&ctx, 0xc2, 0x4e);
> +       mipi_dsi_msleep(&ctx, 100);
> +
> +       mipi_dsi_dcs_exit_sleep_mode_multi(&ctx);
> +       mipi_dsi_msleep(&ctx, 140);
> +
> +       mipi_dsi_generic_write_seq_multi(&ctx, 0xf9, 0x80);
> +       mipi_dsi_msleep(&ctx, 20);
> +
> +       mipi_dsi_dcs_set_display_on_multi(&ctx);
> +
> +       return ctx.accum_err;
> +}
> +
> +static int lg_lh500wx1_prepare(struct drm_panel *panel)
> +{
> +       struct lg_lh500wx1 *priv =3D to_lg_lh500wx1(panel);
> +       int ret;
> +       struct device *dev =3D panel->dev;
> +
> +       ret =3D regulator_bulk_enable(ARRAY_SIZE(lg_lh500wx1_supplies), p=
riv->supplies);
> +       if (ret < 0) {
> +               dev_err(dev, "failed to enable power supplies: %d\n", ret=
);
> +               return ret;
> +       }
> +
> +       msleep(20);
> +
> +       gpiod_direction_output(priv->reset_gpio, 1);
> +       msleep(20);

This should not be needed. If you need dedicated reset, make it with
gpiod_set_value_cansleep() seq. Check probe comment.

> +
> +       gpiod_set_value_cansleep(priv->reset_gpio, 0);
> +       msleep(20);
> +
> +       ret =3D lg_lh500wx1_init(priv);
> +       if (ret) {
> +               gpiod_set_value_cansleep(priv->reset_gpio, 1);
> +               regulator_bulk_disable(ARRAY_SIZE(lg_lh500wx1_supplies), =
priv->supplies);
> +               return ret;
> +       }
> +
> +       return 0;
> +}
> +
> +static int lg_lh500wx1_unprepare(struct drm_panel *panel)
> +{
> +       struct lg_lh500wx1 *priv =3D to_lg_lh500wx1(panel);
> +       struct mipi_dsi_multi_context ctx =3D { .dsi =3D priv->dsi };
> +
> +       mipi_dsi_dcs_set_display_off_multi(&ctx);
> +       mipi_dsi_dcs_enter_sleep_mode_multi(&ctx);
> +       msleep(100);
> +
> +       gpiod_set_value_cansleep(priv->reset_gpio, 1);
> +       regulator_bulk_disable(ARRAY_SIZE(lg_lh500wx1_supplies), priv->su=
pplies);
> +
> +       return 0;
> +}
> +
> +static const struct drm_display_mode lg_lh500wx1_mode =3D {
> +       .clock =3D 67000,

nit: maybe would be better to present this as operation like (720 + 12
+ 4 + 112) * (1280 + 8 + 4 + 12) * 60 / 1000

> +       .hdisplay =3D 720,
> +       .hsync_start =3D 720 + 12,
> +       .hsync_end =3D 720 + 12 + 4,
> +       .htotal =3D 720 + 12 + 4 + 112,
> +       .vdisplay =3D 1280,
> +       .vsync_start =3D 1280 + 8,
> +       .vsync_end =3D 1280 + 8 + 4,
> +       .vtotal =3D 1280 + 8 + 4 + 12,
> +       .width_mm =3D 62,
> +       .height_mm =3D 110,
> +       .type =3D DRM_MODE_TYPE_DRIVER | DRM_MODE_TYPE_PREFERRED,
> +};
> +
> +static int lg_lh500wx1_get_modes(struct drm_panel *panel,
> +                                struct drm_connector *connector)
> +{
> +       connector->display_info.bpc =3D 8;

I understand that you transferred it from simple panel, but this
should not be needed.

> +
> +       return drm_connector_helper_get_modes_fixed(connector, &lg_lh500w=
x1_mode);
> +}
> +
> +static const struct drm_panel_funcs lg_lh500wx1_panel_funcs =3D {
> +       .prepare =3D lg_lh500wx1_prepare,
> +       .unprepare =3D lg_lh500wx1_unprepare,
> +       .get_modes =3D lg_lh500wx1_get_modes,
> +};
> +
> +static int lg_lh500wx1_probe(struct mipi_dsi_device *dsi)
> +{
> +       struct device *dev =3D &dsi->dev;
> +       struct lg_lh500wx1 *priv;
> +       int ret;
> +
> +       priv =3D devm_drm_panel_alloc(dev, struct lg_lh500wx1, panel,
> +                                   &lg_lh500wx1_panel_funcs,
> +                                   DRM_MODE_CONNECTOR_DSI);
> +       if (IS_ERR(priv))
> +               return PTR_ERR(priv);
> +
> +       ret =3D devm_regulator_bulk_get_const(dev, ARRAY_SIZE(lg_lh500wx1=
_supplies),
> +                                           lg_lh500wx1_supplies, &priv->=
supplies);
> +       if (ret < 0)
> +               return dev_err_probe(dev, ret, "failed to get supplies\n"=
);
> +
> +       ret =3D drm_panel_of_backlight(&priv->panel);
> +       if (ret)
> +               return dev_err_probe(dev, ret, "failed to get backlight\n=
");
> +
> +       /* keep the panel the bootloader left running until prepare() */
> +       priv->reset_gpio =3D devm_gpiod_get_optional(dev, "reset", GPIOD_=
ASIS);
> +       if (IS_ERR(priv->reset_gpio))
> +               return dev_err_probe(dev, PTR_ERR(priv->reset_gpio),
> +                                    "failed to get reset gpio\n");

If you need a smooth transition, use simple framebuffer. Calling
gpiod_direction_output in prepare will leave panel in an undefined
state, this is not desirable behavior tbh. I would call gpio_get()
with GPIOD_OUT_HIGH or at least GPIOD_OUT_LOW if you are determined to
preserve panel running.

> +
> +       priv->dsi =3D dsi;
> +       mipi_dsi_set_drvdata(dsi, priv);
> +
> +       dsi->lanes =3D 4;
> +       dsi->format =3D MIPI_DSI_FMT_RGB888;
> +       dsi->mode_flags =3D MIPI_DSI_MODE_VIDEO;

Panel does not support MIPI_DSI_MODE_LPM?

> +
> +       drm_panel_add(&priv->panel);

devm_drm_panel_add()

> +
> +       ret =3D mipi_dsi_attach(dsi);

devm_mipi_dsi_attach()

> +       if (ret < 0) {
> +               drm_panel_remove(&priv->panel);
> +               return dev_err_probe(dev, ret, "failed to attach to DSI h=
ost\n");
> +       }
> +
> +       return 0;
> +}
> +
> +static void lg_lh500wx1_remove(struct mipi_dsi_device *dsi)
> +{
> +       struct lg_lh500wx1 *priv =3D mipi_dsi_get_drvdata(dsi);
> +
> +       mipi_dsi_detach(dsi);
> +       drm_panel_remove(&priv->panel);
> +}
> +

This can be dropped.

> +static const struct of_device_id lg_lh500wx1_of_match[] =3D {
> +       { .compatible =3D "lg,lh500wx1-sd03" },
> +       { /* sentinel */ }
> +};
> +MODULE_DEVICE_TABLE(of, lg_lh500wx1_of_match);
> +
> +static struct mipi_dsi_driver lg_lh500wx1_driver =3D {
> +       .probe =3D lg_lh500wx1_probe,
> +       .remove =3D lg_lh500wx1_remove,
> +       .driver =3D {
> +               .name =3D "panel-lg-lh500wx1",
> +               .of_match_table =3D lg_lh500wx1_of_match,
> +       },
> +};
> +module_mipi_dsi_driver(lg_lh500wx1_driver);
> +
> +MODULE_AUTHOR("Alexandre Hamamdjian <azkali.limited@gmail.com>");
> +MODULE_DESCRIPTION("LG LH500WX1-SD03 DSI panel driver");
> +MODULE_LICENSE("GPL");
> diff --git a/drivers/gpu/drm/panel/panel-simple.c b/drivers/gpu/drm/panel=
/panel-simple.c
> index 4455de340c34..00a8d51e888d 100644
> --- a/drivers/gpu/drm/panel/panel-simple.c
> +++ b/drivers/gpu/drm/panel/panel-simple.c
> @@ -6424,34 +6424,6 @@ static const struct panel_desc_dsi boe_tv080wum_nl=
0 =3D {
>         .lanes =3D 4,
>  };
>
> -static const struct drm_display_mode lg_lh500wx1_sd03_mode =3D {
> -       .clock =3D 67000,
> -       .hdisplay =3D 720,
> -       .hsync_start =3D 720 + 12,
> -       .hsync_end =3D 720 + 12 + 4,
> -       .htotal =3D 720 + 12 + 4 + 112,
> -       .vdisplay =3D 1280,
> -       .vsync_start =3D 1280 + 8,
> -       .vsync_end =3D 1280 + 8 + 4,
> -       .vtotal =3D 1280 + 8 + 4 + 12,
> -};
> -
> -static const struct panel_desc_dsi lg_lh500wx1_sd03 =3D {
> -       .desc =3D {
> -               .modes =3D &lg_lh500wx1_sd03_mode,
> -               .num_modes =3D 1,
> -               .bpc =3D 8,
> -               .size =3D {
> -                       .width =3D 62,
> -                       .height =3D 110,
> -               },
> -               .connector_type =3D DRM_MODE_CONNECTOR_DSI,
> -       },
> -       .flags =3D MIPI_DSI_MODE_VIDEO,
> -       .format =3D MIPI_DSI_FMT_RGB888,
> -       .lanes =3D 4,
> -};
> -
>  static const struct drm_display_mode panasonic_vvx10f004b00_mode =3D {
>         .clock =3D 157200,
>         .hdisplay =3D 1920,
> @@ -6583,9 +6555,6 @@ static const struct of_device_id dsi_of_match[] =3D=
 {
>         }, {
>                 .compatible =3D "boe,tv080wum-nl0",
>                 .data =3D &boe_tv080wum_nl0
> -       }, {
> -               .compatible =3D "lg,lh500wx1-sd03",
> -               .data =3D &lg_lh500wx1_sd03
>         }, {
>                 .compatible =3D "panasonic,vvx10f004b00",
>                 .data =3D &panasonic_vvx10f004b00
>
> --
> 2.56.1
>
>
