Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797928354;
	b=NAH2a2WzG/7Za6B4+8waxC6+wleZHIjYiLBznSLZd1Ud4fVEFj8ouS4X7aNa4lo6kw3H
	 umFhDMp/UWSxDxx26YeHirfAomPsXCdKxeqCYx8Od4XCISSiJw0Czo0+QHm3dd+2NLrJC
	 AsgcbT/zDLLj6k17JnJegEtznPaUbHDf/zXaie3XYYOoGAH4bmO8KB7Vtq0kQQ26vraw5
	 GXSoKrQrhX2pTa3j/3yy0jurw4JcdMHWdXKyVGPloxujWlwXUBfXpr7MJGjIJYdqhH0D4
	 CwvEJgy0vIEnzvcbEqm2Ud5HUVzSlBH+cDRVm0UemgdYOpNm86iEpS7+3iYs7q3ynYA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797928354;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ty1gd2pGTeh+wwQ7HsBs6Otkkmpj7q4oW8pOvCsfpD4=;
	b=mVv7K6ZT8jAdPXTqa3sabfW5QGHCofWv4MN2jVpN4pp+HpTILHfYPJJaUeQ1PXsIDY6l
	 4W+o7N2SZ+Lsw9Aa9XoazzsIB84MePH1RGUrVgdXOQiBWN7yLkhAJ+1+15xhOqZLoIKwJ
	 xNQIYjgxkcmnxDViXlIMN2iU39BQQ4ERn4d6ldDBQGcZrRkOuzYA9C4M5BosL+V5mkP4T
	 tQLn7UeS3d1FyBC57HKXLyja5mYCHK1SjfWRRa1ufbj3FbaXImBcP6QuSWNxLqu+05CUj
	 pFq0X+HyE8gQM74iMRuRJBouv0xXmw//UgIFNkuN0xlBwdEjU2sKhPYLF4iwyXJ9esg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zP6j1aET;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C790606A334
	for <linux-tegra@vger.kernel.org>; Tue, 22 Dec 2026 08:32:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C790606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zP6j1aET
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38ab327ff1bso346245eec.0
        for <linux-tegra@vger.kernel.org>; Tue, 22 Dec 2026 00:32:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797928353; cv=none;
        d=google.com; s=arc-20260327;
        b=JtpaXvDZXQhR+Q7RjVSAsRRNwS4aav126Zjkrfb+8T+u7Yuy20IGD73TBD1rxoWSo+
         ih03onAWM2QhGJa6QuannvkoBo0slVVy9UVdTECaDK5N47t/64fMvdzXYNEIHl6IpBl8
         E/B0ahaMtdLoxsCnDMLEE1Ol4GUUhxYo1mQh9xMfJBEA9X+R3qYZKmIA9EsZtjfhHJPY
         J5YeMmmIkUh4w7S90orvTC0G+/aneMC7g52LcSEfWvcbLid2f2aFxOgbOwqcC3n6Ix2Z
         tk0qJ7wjgK4U5ewmKaJBTgPEEHhJu0xS8LWdzaRMbCa4G+7rdpDYYBAvJeUiGNzvx+EP
         MACw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ty1gd2pGTeh+wwQ7HsBs6Otkkmpj7q4oW8pOvCsfpD4=;
        fh=IPKNyzWNFKFp7KvSxPZ/JyTrf7f4LyKSWHjJulYqot4=;
        b=OYLO1tjGyl1h07s7WOFMduuPQm1o/kypY0q4kCNL5Smcr0nausd1kLtn0tR4zVddGr
         oRaoe5pzTzhgfUCR8MnvPqmD6kSokUBb2Z71jR/Ow3uFO0UuLtRbuuyc0ED4exrZCIjO
         BKwILKJhbQrCbbmwWDPeU8hb2Ne8cGCF5Ox+o+tE6Ym6Tz5zZTKJngG4VDIhlYFhK2of
         HyZOOMKTbqyEpvUEODouDjHNGoArs0pEzOlBwr2p/4AEMKw1Op0VQDICxHtR94OyNINY
         sid7Rk+3+MwfRmvbAgP1T5Sve/Rrstsx6R4d7Yy0ZgjmlsXpN/4uqYjEKgAJWBlMVG5x
         Krww==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797928353; x=1798533153; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ty1gd2pGTeh+wwQ7HsBs6Otkkmpj7q4oW8pOvCsfpD4=;
        b=zP6j1aET4feWO7nIyo7WsSInLZ2c4fdGHBDoKT0LaVxANxcj8WHxDpZy2TvKShj/XE
         R012hF1Cg41ofq6J4ryVn8T8uaOhfjQYiBCu9tQJNEw7bi1luzW1TosMLW87ZVo6CzQe
         mZ3xniP6sLQxNgni94mMz+aqxQJk+Bg6ip4XyXSv9riDBEF9FR5m7tkIBr2TZvXIAT3l
         jm8LNO9xXk/wTvEoTQg6jhZCcH6GzwHcUpu7qnBpomoS+YbE2RkO3FnqKHKGaUgootpL
         EnNOef9+aMgorCoHn12X0U7TMOeGjUBut4iYA0VMQWvLQeNy2lS8lmsn+ILsctiCr+t2
         Wyag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797928353; x=1798533153;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ty1gd2pGTeh+wwQ7HsBs6Otkkmpj7q4oW8pOvCsfpD4=;
        b=YucWcDrhqc9Zf2woGJKydrihn6fX948ExrAaJJTaR08/KslUJ40AGI75pOVLSz7Gxd
         B7oZxThoatrx+KoAqOdoJHXJNIkVYVTZTaiZQHoOXQExz5CMWG4gxSaFXhg2e+7gHUJf
         lYWYq5djfqube8sL9Iv/UQug1H1lAc8r4N39xBlKnNp++trmE6rpz7KORUylByx16XXm
         l+MV0jmAt2a7AsOSHR2631uyP0SHZs4icErk2R+fhznA9bF5BZsrJAiuoFpzVBhdrX8u
         t900mSbwLtLbwUquyLK72jPY9aY1rX51U9KmLWKsYpiUOzDdljckahg2UrHDQVqRHBe/
         hWhw==
X-Forwarded-Encrypted: i=1; AL+hErEsZ6zuY9ozZy6stsmmSsDXO+fC7eifeYnKgaY+Z6auspLPlfxwOsCeTJu3D7N5FNKDgecf/NOed4V+jg==@vger.kernel.org
X-Gm-Message-State: AB4q+uEpR2DRpDnlEOOg+hpIGBriP2r36KWgHs5QhS0LVyMnlOjuiY+e
	kMhcVFzi1koTRL8iN6TMCN1W7i75VverOl+gVHiBrN1g+mencWIbdPbd69IsVXCr5UwH2djgKqn
	DEqmtxlG+0pGoCiTOPJLJulpWLvfU7+Y=
X-Gm-Gg: AZFdTZc7b7f9rmUpmNj6Nmt7Sf+PBJb0+bDG+YV8QjMh0djMqvyCsZD37vec7vLl1l7
	uTRUloc4sI2DwV//9+z52A0PI9xZOmbxH5J5UyxeT5p0e4Wu8j2XA/vQOd7QqxiIMwjd8T2+Bi5
	MS8xnbKYppwGwzdG4NsW2P1Qr2SV3Q6u95L5sGjwC3yNmu6B6fUc9dm86dSebFNOMs2WrWx3Eyq
	jW/7azTRsMn9WkoDYCVKbnZxrZDnyo7tr+vTjZk7jToNY/mVJ/LUAr+tTwnaFw1H2KQDMzoV79+
	gn4JMLhPE7vadiNlnR41kdsMcthuWjDBSbKH+2/c1Q1dJNrevxsQP3HebvxNRlAm5scliPkDAgl
	bjcRYx3Oa65xXoX7iamP0kAGvPMt8x0Un3CZsl/znAQS/u3mYeeti6po1FNAVDxxMwdRGysv1tn
	6j5tg2j+ZsNstdr+4YQl1yPnaw1e5QJuiQRAYoLmZannigiObnwqok
X-Received: by 2002:a05:7300:4305:b0:38a:a118:b2bb with SMTP id
 5a478bee46e88-38b278ad987mr1944488eec.5.1797928353041; Tue, 22 Dec 2026
 00:32:33 -0800 (PST)
X-Mailing-List: linux-tegra@vger.kernel.org
List-Id: <linux-tegra.vger.kernel.org>
List-Post: <mailto:linux-tegra@vger.kernel.org>
List-Help: <mailto:linux-tegra+help@vger.kernel.org>
List-Subscribe: <mailto:linux-tegra+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-tegra+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-tegra+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261222-lg-lh500wx1-panel-v2-0-6d3c57df97a5@gmail.com> <20261222-lg-lh500wx1-panel-v2-4-6d3c57df97a5@gmail.com>
In-Reply-To: <20261222-lg-lh500wx1-panel-v2-4-6d3c57df97a5@gmail.com>
From: Svyatoslav Ryhel <clamor95@gmail.com>
Date: Tue, 22 Dec 2026 10:32:21 +0200
X-Gm-Features: Aa3M54oSL2UXiH31XpQ4VEPVtikS9tcQBj1IFDtOLcZtDZvUIn3gg95fXNJIO2M
Message-ID: <CAPVz0n1Xw-FKr80W+5HoKrPe0bmwLKX07ZNaAi3-YGUwX1Nx8g@mail.gmail.com>
Subject: Re: [PATCH v2 4/4] ARM: tegra: roth: Add simple-framebuffer node
To: azkali.limited@gmail.com
Cc: Neil Armstrong <neil.armstrong@linaro.org>, Jessica Zhang <jesszhan0024@gmail.com>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Thierry Reding <thierry.reding@gmail.com>, Sam Ravnborg <sam@ravnborg.org>, 
	Thierry Reding <thierry.reding@kernel.org>, Jonathan Hunter <jonathanh@nvidia.com>, 
	=?UTF-8?Q?Uwe_Kleine=2DK=C3=B6nig?= <u.kleine-koenig@baylibre.com>, 
	dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-tegra@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

=D0=BF=D0=BD, 21 =D0=B3=D1=80=D1=83=D0=B4. 2026=E2=80=AF=D1=80. =D0=BE 19:5=
4 Alexandre Hamamdjian via B4 Relay
<devnull+azkali.limited.gmail.com@kernel.org> =D0=BF=D0=B8=D1=88=D0=B5:
>
> From: Alexandre Hamamdjian <azkali.limited@gmail.com>
>
> Describe the bootloader-initialized 720x1280 a8r8g8b8 framebuffer at
> 0xace23000 with a matching no-map reserved-memory region, along with
> its display clocks, power domain, and panel supplies so simpledrm can
> keep the display active until tegra-drm takes over.
>
> Signed-off-by: Alexandre Hamamdjian <azkali.limited@gmail.com>
> ---
>  arch/arm/boot/dts/nvidia/tegra114-roth.dts | 33 ++++++++++++++++++++++++=
++++++
>  1 file changed, 33 insertions(+)
>
> diff --git a/arch/arm/boot/dts/nvidia/tegra114-roth.dts b/arch/arm/boot/d=
ts/nvidia/tegra114-roth.dts
> index dcae5bc66911..12ae1a658d42 100644
> --- a/arch/arm/boot/dts/nvidia/tegra114-roth.dts
> +++ b/arch/arm/boot/dts/nvidia/tegra114-roth.dts
> @@ -9,11 +9,33 @@ / {
>         compatible =3D "nvidia,roth", "nvidia,tegra114";
>
>         chosen {
> +               #address-cells =3D <1>;
> +               #size-cells =3D <1>;
> +               ranges;
> +
>                 /* SHIELD's bootloader's arguments need to be overridden =
*/
>                 bootargs =3D "console=3DttyS0,115200n8 console=3Dtty1 gpt=
 fbcon=3Drotate:1";
>                 /* SHIELD's bootloader will place initrd at this address =
*/
>                 linux,initrd-start =3D <0x82000000>;
>                 linux,initrd-end =3D <0x82800000>;
> +
> +               framebuffer@ace23000 {
> +                       compatible =3D "simple-framebuffer";
> +                       reg =3D <0xace23000 0x713400>;
> +                       memory-region =3D <&framebuffer_reserved>;

It seems that you have not tested this change, simple framebuffer
needs reg or memory-region, but not both.

If you are aiming for bootloader replacement/chainloading (which I
strongly recommend), u-boot can add this configuration for framebuffer
without need in this change.

> +                       width =3D <720>;
> +                       height =3D <1280>;
> +                       stride =3D <(720 * 4)>;
> +                       format =3D "a8r8g8b8";
> +                       clocks =3D <&tegra_car TEGRA114_CLK_DISP1>,
> +                                <&tegra_car TEGRA114_CLK_DSIA>,
> +                                <&tegra_car TEGRA114_CLK_DSIALP>,
> +                                <&tegra_car TEGRA114_CLK_PLL_D_OUT0>;
> +                       power-domains =3D <&pd_core>;
> +                       vcc-supply =3D <&vdd_lcd>;
> +                       vdd-supply =3D <&vdd_2v8_display>;
> +                       display =3D <&dsia>;
> +               };
>         };
>
>         aliases {
> @@ -33,6 +55,17 @@ memory@80000000 {
>                 reg =3D <0x80000000 0x79600000>;
>         };
>
> +       reserved-memory {
> +               #address-cells =3D <1>;
> +               #size-cells =3D <1>;
> +               ranges;
> +
> +               framebuffer_reserved: framebuffer@ace23000 {
> +                       reg =3D <0xace23000 0x713400>;
> +                       no-map;
> +               };
> +       };
> +
>         host1x@50000000 {
>                 dsi@54300000 {
>                         status =3D "okay";
>
> --
> 2.56.1
>
>
