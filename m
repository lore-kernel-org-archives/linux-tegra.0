Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797612564;
	b=vcNMiNbFeiLxVHTfAppKkWZckunMF8WyiBLRDrnbE1UZqm3R59MvLNmB64JcPqOpzUgu
	 AaSiIkyo0GIFjROicwnWbhfNukvG4UjsNdW8D04DPn/GYYTmPOjOyn/AZws/Fkf3/R6fu
	 3M4pUvKiaH2ZlSGWqT9yd7orrfRTwto2aUJ/elvwUoGytrnDUb30m7Pjr8Wic8tv9lJdg
	 PozN8c9yXWFNvFIdjoHuvjzdg/KS5jArdzSaMnk9Zc7dqfbtPVop6kK2GaAI2QkAFpJ+A
	 r5Jr9rjpTKfMsravPO3tSH8SowvZRrxvw3PcgYDZfoW3qCIqESMNe3AjLIqbXxsdv2w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797612564;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=1hFIK32nMhFRKSrqtymQdnHN+xITjw0NN09rKL6WDqk=;
	b=n0HgsW7y717RNQzUxdo1TbITUFWVe2XPJkIvoHgbVtLp6cHgU0O3Fp1A9nZAqrOwZTA8
	 /k4KA90KQDG6ApuFrqcS9/EtlmoHXRAkKAQOS/tWq4Zk/J/KACjvFH1OXtPwKisJDd1IV
	 Pir33BeQJxlLanavWB4K9XRYjgSCG0TEhz5BAnGwX9y+xf0RQlWcJGe5H5+0R9Wfy9vxf
	 JrqK9X4k2++ZVz8mOZBkcFQi0VbeiqTd0yypYX2g6JkgPhLU4fj3IyY3uDNndzysbQfNM
	 WoNNdDoZspRH2BLcbff+A2SPuUvhM0U8uSZBIbGqkoWR1TtljV5jW9U9iRZ4gEY2uNQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="yZP/0Gy+";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2E07606A32F
	for <linux-tegra@vger.kernel.org>; Fri, 18 Dec 2026 16:49:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2E07606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yZP/0Gy+
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38692f62b22so3950589eec.0
        for <linux-tegra@vger.kernel.org>; Fri, 18 Dec 2026 08:49:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797612563; cv=none;
        d=google.com; s=arc-20260327;
        b=Josusx0MVPw03TdpVDlkL+UzeGbqTsZDbWmr468UabxqYkyJqJ0JsRuP634mfQGenW
         4wMBBJ95h3gpA0iP1zNNXahxIc89F1WKS8wbX10se2xlG7nH3c0cEhHb1SiRn0GlZ+Fd
         Ijb78wEDuv6VOHOWQt65BikM/JzLHHccXcbJNeSa1Kr4wrx+iwpCxsRp8kzrvN9NCTr+
         d9uSvmfVgohedm4QMMuFrf7ahHY6KouKzsy3j2jJCDY+DGxfp7CjiIr+5zzSDJ0iouQW
         1D6giAAk6nVt+j2fQvmSkTKbqOjetYSTttt29tz/hrJ7KXxzbTyrxeJvVjnOzZl8oY/l
         M7lw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=1hFIK32nMhFRKSrqtymQdnHN+xITjw0NN09rKL6WDqk=;
        fh=9L8RavrYwXUvjgPK6/blW8WJ1SDIivNQRFJwNUPZxqg=;
        b=QLnhzUUfciJDDVrwvP+0YTKmnBfHZYR8MzQM2InKfH5fE2hdRguK+VhyfiQMrSeUaw
         gnvR5e8M1/YjnESonzawINwhbgRvhHAC0PNlxcfPUOZypd+VRzt6nLjD0dhZ/qA86tIS
         hwU84HbEHaVuhp6pSikZsHK/z53/Y4zpSwVGY001L4XQmIjuWhk8Ub9sXkEWKa7OMLl+
         nyYZQtUjioR21GGPR5u9GhKQt5H8sx/FVV38IjrxpaOkJ+VjvvhO5PX32+2qJZgoDMK2
         UTRUXml59r3n5jUWIApPvCznSzpoT6/k4Ae7SfuSlPj5l1/cFXXJ7qwkt2CmLYPDLYe6
         SASQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797612563; x=1798217363; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1hFIK32nMhFRKSrqtymQdnHN+xITjw0NN09rKL6WDqk=;
        b=yZP/0Gy+ScMBFEB76BEnEG67wOybCxtmbPLSFPDexWTdmpjOHsx660RupMXeSTYeUM
         lrGSLyHgTnlsKDc3AMk4RPn5yMM3vrvb9jmF22RmVA1eK4dPUB1HwV0o59OWad0/KQ2X
         wIhnG6gwdewBGkx+wfMgiFdkBLx8/MKNPK7dSYGfdwuXrnlVu4ZXOv8rUG4/wA+mO7Oj
         KpNEi+inHEu0eXXsl1Eh5rd3hMq6YWxebOChmBaw7/fP+LcY8KujmfmWJZE6gWEje0Kr
         UIDdMkMwmQZ4OQeTSvxEFlicYL/cFZ47xD65siAHd6ljIREKuZAvSapX7Zq/uT7keaH6
         O+PQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797612563; x=1798217363;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1hFIK32nMhFRKSrqtymQdnHN+xITjw0NN09rKL6WDqk=;
        b=WplVrlj0J15mrwYlefdurDx6YibcAfR4uYIYbIruXFHzRG5Ncp86EE5d9GZAF57K6w
         jCceEf7Bd3jSEqgQBioHxTpI2884Jvw4GkpPDSwaQ93YL0/n7ErShgKnKLns0sd9zXPx
         X7n2BkMKhV0UkmMUGG8mQh8q1Hb1JLkfdXh3opa84MgNUV88zBMauANi574FZcGV50sO
         gCIugTFwxuTZay7KozjGJPkb4ctuQbee98EZAFOpW7y3ledpC98NWvriIkg1cxSzaA4b
         KKV3MlPOiUzkr2jSZu/8zfOkk3l1XoK6QNSmuHMTLPVZv0pb6BmGbv/2lag4Vczob5t4
         yMPQ==
X-Forwarded-Encrypted: i=1; AL+hErGE/hu9JP9QamXBjUlfBFkFZg14BxU6Ms8poylrP+Rdh3iVaftBuv4EVcCps7vawUtKDys1CS9xPT0xnQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uE8KlBImpbS+ArVuN0HzG6TKvk1YrlEBfuQC8PcTeDOR9DLPv44
	u0axZXMv1jH8NeryF2kkrhIZnRR/FqJWtY3kIBTLMDl5ErbCQnoHfIU7gnVkOhNpwGnJLAaQUbH
	NlU9vBrLhLxJDNIT8hFZG01XQAtnCTx4=
X-Gm-Gg: AZFdTZdusDRdAV/D/ARqH0J80h3euCDVBgWlGdPuEDOvmfmeyB1rLSgM1ds4fewS7Lk
	xxI8bDnoxS/IBBi8q4oZ3xosRmSk6yDd3iFa6duEHnsq9ttP+0KEhRCmcZz+sPUwTz6kogmUFPO
	pcv8iV/qvPG1JQQHV4n4P70t1vd6OZ3tTCWz5qefsXGGwZXsn9ubj89XLJ4J9TDjL+UZGsVVUYd
	wYPe51tNC4gvmjE2AneN4KH4pY8Gtb5ljUsYbWreXSi9gsecNgGsj6MdbVq4o5naI4dC3GoHvHK
	NEFxDzIpyQjv2U8sbimIRh1bW/hFAWYtZ65WEBOby07QJJzHsvCkWFGlVhTBb/e/gAFo5+c7VjV
	rzBF6YaihO8kZjxnIO4Qx1+F5NtHoTWc0A2rpKB9hPbmealKDkJhIeTHmrK07EX1yyQNMz5D9yH
	HjJiARGFWSCJCES5ukCtE/G4i5ZzbDCYHUfzrTA+u6bLeAZodMPsbXM3KletkTFkVuq8k2UOKY
X-Received: by 2002:a05:7300:6d21:b0:386:b089:3520 with SMTP id
 5a478bee46e88-38a725f1a5cmr7411584eec.19.1797612562850; Fri, 18 Dec 2026
 08:49:22 -0800 (PST)
X-Mailing-List: linux-tegra@vger.kernel.org
List-Id: <linux-tegra.vger.kernel.org>
List-Post: <mailto:linux-tegra@vger.kernel.org>
List-Help: <mailto:linux-tegra+help@vger.kernel.org>
List-Subscribe: <mailto:linux-tegra+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-tegra+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-tegra+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218-tegra-rt5640-amps-v1-0-8c1d66b818e2@gmail.com> <20261218-tegra-rt5640-amps-v1-1-8c1d66b818e2@gmail.com>
In-Reply-To: <20261218-tegra-rt5640-amps-v1-1-8c1d66b818e2@gmail.com>
From: Svyatoslav Ryhel <clamor95@gmail.com>
Date: Fri, 18 Dec 2026 18:49:11 +0200
X-Gm-Features: Aa3M54oKTAZHAEkFaCo_s7VumYgExW4oJoRfrCYJglfpNrHFCTZKI_j2MXey4dc
Message-ID: <CAPVz0n1yQgkZPx_XCMqYVaOPgaAHYjqH94vqdeh8V5q9KQziAA@mail.gmail.com>
Subject: Re: [PATCH 1/3] ASoC: dt-bindings: nvidia,tegra-audio-complex: Allow
 several codecs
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
> Some boards put speaker amplifiers on the same I2S lines as the codec.
> Let nvidia,audio-codec list them after the codec. The first entry stays
> the codec the card clocks and configures, so existing device trees keep
> their meaning.
>
> nvidia,aux-devs does not fit: such amplifiers get their stream and their
> sample rate through the DAI link.
>

Hello Alexandre,

If nvidia,aux-devs does not fit, then you should configure it as audio grap=
h.

> This binding text was drafted with the Claude AI assistant and reviewed
> by me.
>
> Signed-off-by: Alexandre Hamamdjian <azkali.limited@gmail.com>
> ---
>  .../devicetree/bindings/sound/nvidia,tegra-audio-complex.yaml | 11 +++++=
++++--
>  1 file changed, 9 insertions(+), 2 deletions(-)
>
> diff --git a/Documentation/devicetree/bindings/sound/nvidia,tegra-audio-c=
omplex.yaml b/Documentation/devicetree/bindings/sound/nvidia,tegra-audio-co=
mplex.yaml
> index d5506ff4a4c6..3f558c99a93d 100644
> --- a/Documentation/devicetree/bindings/sound/nvidia,tegra-audio-complex.=
yaml
> +++ b/Documentation/devicetree/bindings/sound/nvidia,tegra-audio-complex.=
yaml
> @@ -86,8 +86,15 @@ properties:
>      description: The phandle of the Tegra I2S controller
>
>    nvidia,audio-codec:
> -    $ref: /schemas/types.yaml#/definitions/phandle
> -    description: The phandle of audio codec
> +    $ref: /schemas/types.yaml#/definitions/phandle-array
> +    minItems: 1
> +    maxItems: 3
> +    items:
> +      maxItems: 1
> +    description:
> +      The phandle of the audio codec, optionally followed by the phandle=
s
> +      of further codecs sharing its DAI link, such as speaker amplifiers=
.
> +      The first entry is the codec the card clocks and configures.
>
>    nvidia,aux-devs:
>      $ref: /schemas/types.yaml#/definitions/phandle-array
>
> --
> 2.56.1
>
>
