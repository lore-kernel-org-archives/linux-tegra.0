Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797612857;
	b=03B6HXGI4TeCmZWxzS79MyLvENcFAN+SW2z30cbXWdQrKuXIBIVBll7e/gkAEdjVR5VH
	 pT77EDNK06hi0JbQBr377a6VUMBaffzT9X2LMFdJF2jupW0GqT1Q7P+0x1bNNSSgZR3V8
	 KEZ90umU32np25a8f2HVEywVgkqLndNIPoIlZw2/bX71CrXAjcyrCVz1DuOk2mK3xvB7/
	 kCGlNtoQAi1BTkJBBeJyLcybw8UwDqvTl4UIaanqwTDyr2cG/WwyJVDygIW1yRsHuGZfV
	 MoA93dYFuucVeM+w+DHQVxq0FnBTNoFP3CNKkVayoRSMFI/TexZ5p5TOOIlAmNQoTTw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797612857;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=FW89WwN+DhryXjQJaf9QSji54tuGewKbs5LKySZl/NU=;
	b=PkAfW1bLn9UkSJASH6YH8tRqQhU4wjin73tfmZ5joNbQaWORbBQD52QrYZvLOFepva7F
	 kNeeuUWX/sJuGwALtcjYwLz8HDu5sciTNfzK8+j4qrrXVbExtLumWDA2yYY2UtMQJghWK
	 T+fJ7eE7Ua2lMEZftbYI4zOBsj7tZStAoQVz/rARG9GFc4zlpNnJq0sHCXTDZo+ic8DLW
	 vH2QjIGqoFoNxvu0LkTQHmdnusi+GwrmQkU64UpXSoGSXIVEcOwRt9VELf+9m+BfZ0s8t
	 3sml9oTkegtcow4cGA3hHWlAWdN3dx1jXwDHQRrclvp1A07xfzmYx5it0/GqXUNRv9g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eT2EeSu2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 733A2606A32F
	for <linux-tegra@vger.kernel.org>; Fri, 18 Dec 2026 16:54:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 733A2606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eT2EeSu2
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38a2a394335so2761794eec.1
        for <linux-tegra@vger.kernel.org>; Fri, 18 Dec 2026 08:54:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797612856; cv=none;
        d=google.com; s=arc-20260327;
        b=ELqze0aSBiRt+rZ26qDGHPd2h+ro8K6a+qF9tKTDVgzRD/CFszzTGu2tGDPaBch9pa
         V598bFlqvTfAObfdYHoY8IobgHBUAnGpnAzaxf5REMj1KAV29ysruVjiloGuuigOzA4r
         ugVEaFAT+o+vbADMENhYHijWX7l5pJIV9rJrk0acjU7KfrrcIcotQQUN9xR9LlestLQ2
         CobH7Urb/JrIHFK2YaUXcPKlx7KuNeuj9qm3IipyEzrSMzgPVXbryZymNRKhS3k23XC8
         tGedj3AJy+EleTkHQ4gtmTx7kUIA/82TEXNHASYou7W/HGvGv+WMiO/yNyF0VECzGeiG
         tSxw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=FW89WwN+DhryXjQJaf9QSji54tuGewKbs5LKySZl/NU=;
        fh=/yuynIhwqbVzYZTL01I3++f6U/BECtNjemPIOoOISW8=;
        b=YY2xIFOxRHkgeG4NyJ2cwlBOad4vvJ9uuRsBlfQbmYtuRbLtzQu5NvcTWV+0P0KR2b
         qAn/+EQwuGt0+GmYHNSSvO7ald5Z7lzsfChGWOa8H3yx0I0tEISoM+wde7Bo1ygZcr+v
         RzXPquE0zrodB/EqMKKPFwjBgaUdGhzCcHv4VMYoomDqAE36lVJh4nBlCYzj20+kzNH5
         OJdiSgba3/5WuqzCdon6OqHRMpGpDFcWAsiPuG4TdMZ2Ji5JPGXUDejHTm7J3HxluNw3
         q6Q8r+1/qlUzgHnepcURkxqrarTK3MqckW8flxxTtQ4n9tfuIFncYX+UzMYqOUXjtQsp
         FXfQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797612856; x=1798217656; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FW89WwN+DhryXjQJaf9QSji54tuGewKbs5LKySZl/NU=;
        b=eT2EeSu20f9tlCKo6OJHmM8jJ3hlwC23qI7CTnTVZRjbVy5JNSn5iV2l90Xmn0fMB+
         JycphYS3ee1fKofnnItXH2HFZJo/q2ldSK/XcjmgIqAabmR1sxiIFx9jyiIgiE1mxvxi
         zurnpA3dX3dSbLJoRxb05VxS8M9IkXwpRvFJKansm1qWp7B70w2axYnjbANTQqomk6KB
         u5r1JGmCCk2W1qOCwag/ibgjRpmCMCmK1s1wXRxmfGaBNARZDN/FXg5c6jm/spvXQuhQ
         A4X8hXU2bCoBVrAGI3c4dgScjJLTyiy6g+KiauHTE3ZKDPXTgn9ytuLXOdhYSVXsEecT
         hxsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797612856; x=1798217656;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FW89WwN+DhryXjQJaf9QSji54tuGewKbs5LKySZl/NU=;
        b=P7J63hyKy5sQITnTLNI9UrDHu0WYZz1D3VYfIzXXmrh4G1+N3Eh/l4f7EnxGV5BTWY
         DsC8McHRSdLIbmpnUkQ1z2TE0IRyRe3fHnfhc7iDEB1ANj+0M2eRGtEDPcqLPKZB4Ltk
         K5f2K2M2wSSQ9iCbM5dgRnim1xHB8fIoSuGHoTlRxk/VrOtpg4DnUlRsvb+ixqRhS3pm
         /WoJUmJcfaUFVeVAFY8mfNTNBN+5yN2WGMqWanb4VkUrZmxsQr6Z6yYcJYTnZW81q9gi
         LgdbLD5sAJ0dULKKRY0RDr31exzkR2n8P4QFhjhECAo2yT8ILdCUXCbO6Q/o3SuX1YZ5
         3Vug==
X-Forwarded-Encrypted: i=1; AL+hErHBTdhMnaDXNjx3frrhY6c06UtyyOuE02CqstxIk86PhCETLSI21p5ndqHADXvXVXfE4FpXQMtObAN9Mw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGLmrsR4Ap/t1S23QmrAzRsNm1xksE4bR0sacDp0A11i06dAPdf
	d2vbiBvvkxs+blfKCuTd84VXR3GcrEAW2o2T5V0QaCg1MWt5dXCqvHMv4JbtIfbJPEJ9a7d1MY1
	Nr/35y/q6mrtMKyHyG7E6NO4gpAThRus=
X-Gm-Gg: AZFdTZeu3dBPK9rTvAFc92yT1GmajZpIwydcbLGIqm4hIaz3bkx90v/L7A12YEBlXV7
	Bp3pvosOCBC8oscyskRGESUY+ArpOh7/P+l3p8ujcf+YjFM1/dqTTJsfFWDW+65S5fzA40FHnzK
	HUT5fG3XGagvYnIZPBGLrhFtkQ9i2Qwl755uNbTx3FGm4gfPwW+iYWdk1x3eabzcV4qbiLf6hHy
	GNu5oi7nG53uUSlRkbpOdVzpr1Cv3jrJ7SRUecMg0GpMc68/arfH7Eq6F+UCytbfuwT7Z8eF8Fd
	lh3Xlf0TYp2vnXA8n8afUPCubZI5U++j59GK9gZRlVbUS2KzcNRTYwVxP5pPD+tcZWCm/jrCE7B
	AIWbiQCw0UbqBnMJqYkCnoo4Gp3g8y6W3LoI8abDXM+VTjqa5pUl+7hPm/mzhJ6sBow21Zeg0vg
	Z96VLu9fBFUvBYUsclka8Ma6Wel8ceUTMQdT0EJi0JlwNpUJbkSrNEhve6mVtv8FjCjy05W3HX
X-Received: by 2002:a05:7301:1984:b0:38a:7bc2:f802 with SMTP id
 5a478bee46e88-38a7bc2f886mr5954819eec.21.1797612856374; Fri, 18 Dec 2026
 08:54:16 -0800 (PST)
X-Mailing-List: linux-tegra@vger.kernel.org
List-Id: <linux-tegra.vger.kernel.org>
List-Post: <mailto:linux-tegra@vger.kernel.org>
List-Help: <mailto:linux-tegra+help@vger.kernel.org>
List-Subscribe: <mailto:linux-tegra+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-tegra+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-tegra+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218-tegra-rt5640-amps-v1-0-8c1d66b818e2@gmail.com> <20261218-tegra-rt5640-amps-v1-3-8c1d66b818e2@gmail.com>
In-Reply-To: <20261218-tegra-rt5640-amps-v1-3-8c1d66b818e2@gmail.com>
From: Svyatoslav Ryhel <clamor95@gmail.com>
Date: Fri, 18 Dec 2026 18:54:03 +0200
X-Gm-Features: Aa3M54pUo-3DU1vL1a1gZW-N0RGFLSL7gJ5_bh-4mHT5OMhAXL9ftSIUG2ElWx4
Message-ID: <CAPVz0n1JOVeyyhrsK-VUgnYOEVamwj=KmCNYafDD6F4=ZGiXaw@mail.gmail.com>
Subject: Re: [PATCH 3/3] ASoC: tegra: machine: Add the SHIELD Portable RT5640 card
To: azkali.limited@gmail.com
Cc: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Thierry Reding <thierry.reding@kernel.org>, Jonathan Hunter <jonathanh@nvidia.com>, 
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
	Thierry Reding <thierry.reding@gmail.com>, linux-sound@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-tegra@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

=D0=BF=D1=82, 18 =D0=B3=D1=80=D1=83=D0=B4. 2026=E2=80=AF=D1=80. =D0=BE 18:3=
6 Alexandre Hamamdjian via B4 Relay
<devnull+azkali.limited.gmail.com@kernel.org> =D0=BF=D0=B8=D1=88=D0=B5:
>
> From: Alexandre Hamamdjian <azkali.limited@gmail.com>
>
> The NVIDIA SHIELD Portable (Tegra114) has an RT5640 for the headphones
> and two TFA9887 amplifiers for the speakers, all three on I2S1. Add a
> card with the amplifiers on the RT5640 link.
>
> The link is limited to what the amplifiers take, 16 bit up to 48 kHz;
> the RT5640 alone goes up to 96 kHz.
>
> Signed-off-by: Alexandre Hamamdjian <azkali.limited@gmail.com>
> ---
>  sound/soc/tegra/tegra_asoc_machine.c | 34 ++++++++++++++++++++++++++++++=
++++
>  1 file changed, 34 insertions(+)
>
> diff --git a/sound/soc/tegra/tegra_asoc_machine.c b/sound/soc/tegra/tegra=
_asoc_machine.c
> index b73a6fbee70b..8db63bcacddb 100644
> --- a/sound/soc/tegra/tegra_asoc_machine.c
> +++ b/sound/soc/tegra/tegra_asoc_machine.c
> @@ -904,6 +904,39 @@ static const struct tegra_asoc_data tegra_rt5640_dat=
a =3D {
>         .add_hp_jack =3D true,
>  };
>
> +SND_SOC_DAILINK_DEFS(rt5640_tfa989x,
> +       DAILINK_COMP_ARRAY(COMP_EMPTY()),
> +       DAILINK_COMP_ARRAY(COMP_CODEC(NULL, "rt5640-aif1"),
> +                          COMP_CODEC(NULL, "tfa989x-hifi"),
> +                          COMP_CODEC(NULL, "tfa989x-hifi")),
> +       DAILINK_COMP_ARRAY(COMP_EMPTY()));
> +
> +static struct snd_soc_dai_link tegra_rt5640_tfa989x_dai =3D {
> +       .name =3D "RT5640",
> +       .stream_name =3D "RT5640 PCM",
> +       .init =3D tegra_asoc_machine_init,
> +       .dai_fmt =3D SND_SOC_DAIFMT_I2S |
> +                  SND_SOC_DAIFMT_NB_NF |
> +                  SND_SOC_DAIFMT_CBC_CFC,
> +       SND_SOC_DAILINK_REG(rt5640_tfa989x),
> +};
> +
> +static struct snd_soc_card snd_soc_tegra_rt5640_tfa989x =3D {
> +       .components =3D "codec:rt5640",
> +       .dai_link =3D &tegra_rt5640_tfa989x_dai,
> +       .num_links =3D 1,
> +       .fully_routed =3D true,
> +};
> +
> +static const struct tegra_asoc_data tegra_rt5640_tfa989x_data =3D {
> +       .mclk_rate =3D tegra_machine_mclk_rate_256,
> +       .card =3D &snd_soc_tegra_rt5640_tfa989x,
> +       .add_common_dapm_widgets =3D true,
> +       .add_common_controls =3D true,
> +       .add_common_snd_ops =3D true,
> +       .add_hp_jack =3D true,
> +};
> +

I would use *roth* instead of *tfa989x* since this is roth specific
configuration.

>  /* RT5677 machine */
>
>  SND_SOC_DAILINK_DEFS(rt5677_aif1,
> @@ -1216,6 +1249,7 @@ static const struct of_device_id tegra_machine_of_m=
atch[] =3D {
>         { .compatible =3D "nvidia,tegra-audio-max98090", .data =3D &tegra=
_max98090_data },
>         { .compatible =3D "nvidia,tegra-audio-rt5631", .data =3D &tegra_r=
t5631_data },
>         { .compatible =3D "nvidia,tegra-audio-rt5640", .data =3D &tegra_r=
t5640_data },
> +       { .compatible =3D "nvidia,tegra-audio-rt5640-roth", .data =3D &te=
gra_rt5640_tfa989x_data },
>         { .compatible =3D "nvidia,tegra-audio-rt5677", .data =3D &tegra_r=
t5677_data },
>         { .compatible =3D "nvidia,tegra-audio-sgtl5000", .data =3D &tegra=
_sgtl5000_data },
>         { .compatible =3D "nvidia,tegra-audio-trimslice", .data =3D &tegr=
a_trimslice_data },
>
> --
> 2.56.1
>
>
