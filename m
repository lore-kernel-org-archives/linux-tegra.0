Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797928158;
	b=fR99h+ZCzGFwgVStcyWLHhrNsBBVNy/PEw3lL7ZRe0Jbip7SAiNFXoNQ9v/PpyrT2GuZ
	 YNOxkDeKt8UpD3AbAzJ2g14whuMV6Y7zzhOpVqP4jxTRhKgr/vIM/rVuwjHAKnmn0BXmk
	 qLjqkUrX8xoAfsFT71wDIzj+Wvu1v5qX/bJHxa/ps3Ce0gohYnKzK6Fc/AbymnkQkA1jr
	 rqWIhrCnGRveA99IbKdo7ZDWUdGAvqetVeSIksnnJb2e8fDRRDteOUFhVcetsxAY2vcoj
	 NGMnwqu3hPSqUuetoNOyY8YMZCniFz9mirlmR5dgg9w5Ev4Agl2htZqtxNHiibp6QBQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797928158;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=e5nnEO5RitmiD3R5sBHWDGf6fuxtxOpsRpWWKIJaSm8=;
	b=S75z1/tt2JKUWYYjV2UX1IHu3SJm6efWyC/eG3zxF6xXI3CHPjkh7z9EifxY4LZmaacn
	 QdiKNGUtrYdD+ei2sHE16thW9/l9lXa30oGYIVGAOmkL1NRlII+q9xq9HX6pFQs9fMuR7
	 Hji4exq4f63cl8X9bmSaCf5cDoHwri21X5fWwYr+GtdWqTzPRDo6VXA+8WIVrfhFrXd2l
	 Te9jJTO7Q7rgnj14nknDuZXZ6mAA5jIdbiSuRnVbNZ939074pdBD/z5mM2tEg0W9vYMBG
	 Y0TdQZKZyopM38RE10xyGuYL6ZPbhiVeaVNJGZ05RGZWqd4QZIa2sAaB3gQOcw/DdWg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cf2oF3pu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE3C4606A333
	for <linux-tegra@vger.kernel.org>; Tue, 22 Dec 2026 08:29:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE3C4606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cf2oF3pu
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-387486ad5abso1089739eec.0
        for <linux-tegra@vger.kernel.org>; Tue, 22 Dec 2026 00:29:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797928157; cv=none;
        d=google.com; s=arc-20260327;
        b=q90gpLjn//aL5qBLSMJhYL7ey9/MQQvt3yMsAO0/3nZN3ILyhqJwyZog6hWZFWS/PX
         NYf0dDAURG0rfm+NhgGUPckxrywGjc1DChkWMSMuhLIORxVrAHHRI01JA93bXCVWZTJe
         ImqBw/7cBsT3fjYdW2WUdTdWwuJw86mHdIl4YLaFGjpGLPRq5w6TIlfqPFW9jn75o42e
         W4VkW5uqOY2xOcy2O3b6jCFb2hwJN5797RgDxoJhLIQUTFXgMiJD+3Yhg/cgrmFHwAU6
         T2oQQtc7I6XFJ7o+UlbZ2xbhV7CDlclWbJ9DTqjn2QXjTl3QD1HFGZ+g8aQGJx0Vzxgk
         bpXg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=e5nnEO5RitmiD3R5sBHWDGf6fuxtxOpsRpWWKIJaSm8=;
        fh=tvuK/C+8eB9bpRw+6sQNhlf11TIf/LIm4wpWZk0NMFE=;
        b=Qqk9olElVrIApmZExWVFFbbBxTxsO188GbfVj+YKUVM5Sna9TdmJ3zQjNWqm/yN0GF
         4GJj/t2kSKvrZ/KzSobXl04tPgGprAQpD9M8ryoApLO8Mcb3BcYAMcHSQ/Gyg5326lfu
         VLSPlicnG74DFi4utXX7vGK8aT8ySB0ZoG9/2ihrxRRPY1B0c6gXv99a0QA/0cePRSog
         rl8yTnbUywyotex/FhT+8VOsXOqhn96o1LBny8SedTddoYf/JF569aqbFwaTlv7yS331
         E//HjFdv1tFUF9f8qaNSB7n50tKyNBXd+HADIEV8VvMpcTRRFft7N4ojap5E2RkveCAb
         F0ZQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797928157; x=1798532957; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=e5nnEO5RitmiD3R5sBHWDGf6fuxtxOpsRpWWKIJaSm8=;
        b=cf2oF3pudY+FsFP88i7q+22qE8KDnWRqntQAfPbSR1xfXLp716qXJ40OfLodT6C/lR
         LPagGgwhdGJTk6xbmQskyn6sN8qEw7/hi11dcHv8InV3cawkxccK9Pmn1Tc+DIQ2KeVG
         Or5ta1HmF40xYh1fZvHr+5dWj9cAG6h0/7bi1YaQt93BQxrMo2pzApEH0ptun7oes4S8
         W/z6gnvtEaywFUX0kTyvg1TE7id2x3CcKhCJym0zvGOo2Vg/y+6GpNP2PYWF5RQNseRV
         sWuy1uigl/vnFp+5bzE8SNJhNK3Qnff5rKt+0D4Q9gzXJWVsiWLoz5LOsWsFuoeIevBY
         rYig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797928157; x=1798532957;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e5nnEO5RitmiD3R5sBHWDGf6fuxtxOpsRpWWKIJaSm8=;
        b=dXEDt+Wx2XAZRWzVGn7TcS2Ueuu9tSARmrz+oXt0t0A6PpRDRrYzXQZZjIiZ9iF2Wf
         q72zQK56KV/1eFy7gjj5cJsJBEE9Q6ghm1rcUnAkXsFKnlfRwQVIXnhcTVhfZDHi7BV2
         ZTtvxyepEo1N+tLsYJYXa4KjYgyEsoZ/bxG1oLeGr8KD855gb06/5aqH1VQldY2C+YPS
         u5CK2irY0ypGTTEAb1ul3eHmpFrYVSYKSTV7y7FT65kqegqmj24Nn/3zxcWx4SACnf1J
         QZSxNxLvyGoi50hUMArBy4rpbqM2bs6s6qLa0fUELycZ2ifNEdfAYocJnGo7RAMpjAEF
         QQ7Q==
X-Forwarded-Encrypted: i=1; AL+hErFpTx2ZH9EKwAji7Qbf/3+LL3nVhmFA2tqYb86jXMKlAK/wErKEwDp3P9Mp+swRZM5Wqjz+dOMOKs5elw==@vger.kernel.org
X-Gm-Message-State: AB4q+uEuBjB8FqrsUc7h5k4UJhehV6FGkWzCnwOg/O8uBukm45bUyhFS
	jDi/GaP8NVpg1RTHbO2PMIV8KNVU8rorpGvqd0iViC0497akHIa/s52jANBqb+1Rvv6/PeqWpw4
	aKSSNTU+UKKmfCP1tqntIybro3nOsxJyKtU+5
X-Gm-Gg: AZFdTZcmOwgpD+/1UX38jUsUsyWsUX3U3I4THCLXudZCjd/kROFhgEVb0okCxCWgGKP
	b7D/QNlSIbrYcXxUqTBLHgUpysuOQG/Hr1chFSdgYXmYjoWOQIyi6YjuGTAwDD2zF6ZcsSygcrh
	osJUO1x5hqBShGHt9+6IZfOrhhuXgXUxBwkNmOxY/EjCwhOw53/y4OU4bz5R0eN48b+zkrjP+ik
	un041JfAiCGoNyqEavhiVzIig4uhHN7NhnN9l73LyaGaakTlFp8syyFVU0N8VC6yMVsQuYzPL5N
	BQ87M0Ci4blyEpt3gUm5EcZc/Mp2UXi3o8yGis3CuJ/kl9gTQoyGS5X9AHnUeaGLrs+iYSZiXdd
	KPLGcFqg1wiAsGTA3ga1JRR4BoZ/y8aSxC5YnO0sy3A+e9jETF5FadbnzkfgIf+T8TsNyTttZ6+
	7h7zx2ZSXT1JIkcFmLJ2rFezXGEo3LzNrK0FhNh7oo8bKyaCDROQs=
X-Received: by 2002:a05:7300:2d06:b0:389:cc60:a569 with SMTP id
 5a478bee46e88-38b180cdf07mr2003139eec.3.1797928156813; Tue, 22 Dec 2026
 00:29:16 -0800 (PST)
X-Mailing-List: linux-tegra@vger.kernel.org
List-Id: <linux-tegra.vger.kernel.org>
List-Post: <mailto:linux-tegra@vger.kernel.org>
List-Help: <mailto:linux-tegra+help@vger.kernel.org>
List-Subscribe: <mailto:linux-tegra+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-tegra+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-tegra+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261222-lg-lh500wx1-panel-v2-0-6d3c57df97a5@gmail.com> <20261222-lg-lh500wx1-panel-v2-3-6d3c57df97a5@gmail.com>
In-Reply-To: <20261222-lg-lh500wx1-panel-v2-3-6d3c57df97a5@gmail.com>
From: Svyatoslav Ryhel <clamor95@gmail.com>
Date: Tue, 22 Dec 2026 10:29:04 +0200
X-Gm-Features: Aa3M54pPA7b-kP_av5gsT_WkkQeHHUESKTbJUd1MF4ZuERwa5biNs4cHlPAPxZM
Message-ID: <CAPVz0n0PNq6jQHxR0YtrpspwRAw610m__GkrTF0N7-225o07GQ@mail.gmail.com>
Subject: Re: [PATCH v2 3/4] ARM: tegra: roth: Add panel reset GPIO and power supplies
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
> Update the LG LH500WX1-SD03 panel node for the dedicated driver: describe
> the PH3 reset line from the NVIDIA downstream board file, hook up both
> vcc (1.8 V) and vdd (2.8 V) supplies, and drop regulator-always-on from
> vdd-2v8-display so it powers down with the panel.
>
> Signed-off-by: Alexandre Hamamdjian <azkali.limited@gmail.com>
> ---
>  arch/arm/boot/dts/nvidia/tegra114-roth.dts | 9 +++++----
>  1 file changed, 5 insertions(+), 4 deletions(-)
>
> diff --git a/arch/arm/boot/dts/nvidia/tegra114-roth.dts b/arch/arm/boot/d=
ts/nvidia/tegra114-roth.dts
> index f48d5c37e848..dcae5bc66911 100644
> --- a/arch/arm/boot/dts/nvidia/tegra114-roth.dts
> +++ b/arch/arm/boot/dts/nvidia/tegra114-roth.dts
> @@ -43,8 +43,11 @@ panel@0 {
>                                 compatible =3D "lg,lh500wx1-sd03";
>                                 reg =3D <0>;
>
> -                               power-supply =3D <&vdd_lcd>;
> +                               vcc-supply =3D <&vdd_lcd>;
> +                               vdd-supply =3D <&vdd_2v8_display>;
> +
>                                 backlight =3D <&backlight>;
> +                               reset-gpios =3D <&gpio TEGRA_GPIO(H, 3) G=
PIO_ACTIVE_LOW>;
>                         };
>                 };
>         };
> @@ -876,12 +879,10 @@ smps10_out2 {
>                                                 regulator-boot-on;
>                                         };
>
> -                                       ldo2 {
> +                                       vdd_2v8_display: ldo2 {
>                                                 regulator-name =3D "vdd-2=
v8-display";
>                                                 regulator-min-microvolt =
=3D <2800000>;
>                                                 regulator-max-microvolt =
=3D <2800000>;
> -                                               regulator-always-on;
> -                                               regulator-boot-on;
>                                         };
>
>                                         vdd_1v2_ap: ldo3 {
>
> --
> 2.56.1
>

LGTM

Reviewed-by: Svyatoslav Ryhel <clamor95@gmail.com>
