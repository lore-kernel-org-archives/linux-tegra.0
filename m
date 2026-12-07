Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796671716;
	b=A2ofrv53ByT+NaNSj4voeo4wejyN2A7l9E0jxMtNsFF45S5e+0qXj1EfsoAaB1G1SRpE
	 v4eH/AFNtsPopbIvrhPv0NS2DJ1FO8WLp5+m4fuQEV4im1W3HzP8VA2zEyiBHKnwmpgSC
	 LSSLTG+jNea9merokO6XxzT9sbtSWG4liKw7pTTRVqx/8AHZ6i8Tif5WbxX5/TSs8oQwV
	 L3JHTCoJ1D5n6D+uXaE0tZYdzW9KpIYRLQdCmZYdlZmPxd8Lcuxzqr1dqKTqWK/ZqQxVS
	 h5WgxODPLUy5CfxHRvwueu1lMSYQKNvFZeGlcTc8XHODDB7iEs0oOKpXgevSzURygEQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796671716;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=FJJJYZIvYuI/8RU+In8PuE1l8qxMQSMEOWxIsnWcW7w=;
	b=WtaJ1aekovUlpe9SlYrNeeXdRNNNXVYiiwHPhccoEJ8x88GTrABIWKkbqY+alqC3Axs4
	 BNZ6sjdJMwCP2u+qZkHlbtUdqkopnuIqWxlzHdeVAvjxYqxeqstBQ/yQtstQTCYB8tMxu
	 JBWiPgRijq6KyKzTFLz0BPBNwn0W1CHhZnXl0zgsC3JJTypBBZ+NcJWw+e4Gs72+cLxT6
	 D2qEmwkA86IkZpeNp+M/VD6ZYbS1elE1XMAYOIqK5apvH4jX7FZuWGLo0QzAc/8BNjHyb
	 QlhHQD9ItqR9U5pd+T/1hYrbuRJS7YkGcAYya5U4/yUS1expH/D9wZOeemtCLisAUMQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WNLEpsR9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA62C606A339
	for <linux-tegra@vger.kernel.org>; Mon,  7 Dec 2026 19:28:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA62C606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WNLEpsR9
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38692f62b22so7673990eec.0
        for <linux-tegra@vger.kernel.org>; Mon, 07 Dec 2026 11:28:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796671715; cv=none;
        d=google.com; s=arc-20260327;
        b=A/q3EdNpzzQoNojFi+uNRkYBoIulLk3eGDbZMudodi6FJxKt1oQEQE8FOiiMF9dT9H
         QSy2tYXUsEuvsqq9n87yJKA+NKspVvPli0mDn9pHkUAg3VK/StCeVyoaaRp80IMYuFjZ
         RA0w22hG7DChxVcA1neIwsGmfFwhXwIv73HmMFvtIilovM8hVOMuGxydyCNYUHAZr522
         niYSSzqHev8IEHZPZZJOFka1/FNZDiVQbINVs98nUMxvSpTZAHS64rPz5kTOo6K3gcnZ
         +Z26MLWrPO62NL38B5EPIPHyyLbNvfwzrZ0yzA6YBjQuKFQQVeECtQQwLtC0vRlAlk+c
         pd8Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=FJJJYZIvYuI/8RU+In8PuE1l8qxMQSMEOWxIsnWcW7w=;
        fh=7nK6V+Hpu7ck/isVWYoajI7UpNrH/lsBDVWZw8HR4/I=;
        b=a3pIWSDyYLPpzxG7MouXnpXbbc7IGoeN7nit5kz5+Eu5w0GFKecE5vfOJtSEgeqI03
         +aynQ2vUAq823y6IrOZd9Tx6BcQO178w9ApEcMz1eOF/NpSq9y8QusGEfpStfb8kq2OD
         uSexwOtwsxbxxEyXzK8YmMICEGgwu3SDnf6KMKaQlTyAVtD3vIxtlZcfGIoT5iy56puf
         NcXsWKyIUA/fqx7Lz9DtUc7TFbvzgs4bSxRsg6S/XKYMSfrLvSX8rgWuGNgNH69iRRJ/
         YHI4ubHLbrGX+ALKiK2llk7035RyFXy17TfxJ4eLBeU/3ZUmdH2HNjg24GI9FWYBNlBo
         T5dg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796671715; x=1797276515; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FJJJYZIvYuI/8RU+In8PuE1l8qxMQSMEOWxIsnWcW7w=;
        b=WNLEpsR9zXjDCPu7yppRbidInmZ5OIbnIYSDJx7PGp8ltwy5Caas8VGqWiwce/xFuw
         eJ7hPSYKcVoLHW9o1A2ScnOdoZhQzzhGJB+iu6jtIVFD7p9nvxogunZfWSpqQrKw4/t9
         ZNgrnhuztj6Ps8gNS3pf97Z2cL/muzOuivBPisoJr8OkuQQz9jRfMkGoZD+sOR9Ua7Ia
         X2MiPUfCeDqGlGGFO7OdcinEyfvX4ZCVJljNY2C+JIn4yI3vdWH36afG7js6fnj/QnAL
         1P072Kgo9hKLrRXogH+et6suh6lhCkj5r919mYolaz6rz66y/7zZGSK38UKfXALs+7Lm
         mPzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796671715; x=1797276515;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FJJJYZIvYuI/8RU+In8PuE1l8qxMQSMEOWxIsnWcW7w=;
        b=rbQ2wgmUupWsGlKEwpH8fbVQIqj6k1zNpd/O9wsEfDdkBuqORoVIEXu9O//zq7S9MP
         H0RTPKhUUJAlHoXKvzHlnbAktvJ5DZSENCPBU7ks5fF+jTcZby2sB2EDopTQrLYnvxjZ
         KevM3iGNQRZf8ED2Gb9vgepXNJZNrF6UyU9gI7HbCo+/n2XLIMnXLWx99ifaOAhBQo8V
         x9XiEaLuYAK31gMsFFJnVL4DnlNq/99CHscMFOK/BltzI1tLZyns4krDOc0+C6Ae2Sti
         rx3n8duFwyUx11ji1cvLDHKSA8qsLq7vreEv4jVKy4vFgaDoxM7v92KDlH51FxeHcVmd
         8BDA==
X-Forwarded-Encrypted: i=1; AL+hErHJhZnAiYplPFGhvJi40CfzsFAyg94exJ6C346pfXk98UedH5jmcyh0XEvMjUgdxUtvPEfJmSp/kg38OQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFr5PbfOY6S1EoaXKu38vhccfhgZZdn1dZWn7KyKhcKwMXZbY4m
	v07PaJ0Ozlrwy1Mcz/hGEgzcSnvJjy9IrqhAQuhH0+v5jubcGM2a/DTPOnUN//gB8CwSfbB6gus
	grrobKIuoa9NaBnkqJ3g9k5pLyDSCBgA=
X-Gm-Gg: AZFdTZcMzZ9bEwQi+O+eL16neYSbFMsWBhkxyv0NONDFkcMWEXu8KDRmfSMjerSvKs2
	7YT9z9+sltIz4ZcpEz0uG1dx1dChaPyqSgwq0qDu5J+sTK9GK54PaSZjHgJ5hr/TLQdF8fVQXRS
	xcMHp1ebXWg2QzpRlWdnXIWRBknVn7866LFq6RbbnK9eE9COq2y8GXZWMzvoprkOL3lHqdlMEnm
	phSzm7Y142273nMxAkxTRLgZRnLbzKWhG5Rl2b5FM5GmVGZZ3a9lR+aoBQJ/X2vy2dxB9Uvfbe7
	FF6Bc9W4GJ2vnuUtTBmTWqHlN+KBkHsBGCi5Q9MYOO2ld69lz51ABEJw6SDvlOe/Jg3IHGxUK0K
	Rw0sRvF4VS3kCCzrEIeopU2F6jUINQzPVRBTuk0vGVabe+Tx7cRVmp+VvqNWKrD1Ef5KkuMcwPE
	sj0kLcmmzM42zdvJ8PpkcZF9Iy35SD7w==
X-Received: by 2002:a05:693c:41d7:20b0:387:6345:48b0 with SMTP id
 5a478bee46e88-38763454b30mr9211878eec.31.1796671714865; Mon, 07 Dec 2026
 11:28:34 -0800 (PST)
X-Mailing-List: linux-tegra@vger.kernel.org
List-Id: <linux-tegra.vger.kernel.org>
List-Post: <mailto:linux-tegra@vger.kernel.org>
List-Help: <mailto:linux-tegra+help@vger.kernel.org>
List-Subscribe: <mailto:linux-tegra+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-tegra+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-tegra+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130114155.72920-1-clamor95@gmail.com> <20261130114155.72920-11-clamor95@gmail.com>
 <20261203134100.GA2375065-robh@kernel.org>
In-Reply-To: <20261203134100.GA2375065-robh@kernel.org>
From: Svyatoslav Ryhel <clamor95@gmail.com>
Date: Mon, 7 Dec 2026 21:28:23 +0200
X-Gm-Features: Aa3M54oH3fIYhwj6L7lWfC2fFT1hosy9F1XrpDrAdTnGpSM1RypASyAK6HEwR60
Message-ID: <CAPVz0n0VNW-ovCRB6=iZjDjC7HJLvEqnRiM0Y7cNQV22__vKYA@mail.gmail.com>
Subject: Re: [PATCH v9 10/13] dt-bindings: display: tegra: Document
 nvidia,contiguous-rgb-pins property
To: Rob Herring <robh@kernel.org>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Thierry Reding <thierry.reding@kernel.org>, Jonathan Hunter <jonathanh@nvidia.com>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Jessica Zhang <jesszhan0024@gmail.com>, 
	Mikko Perttunen <mperttunen@nvidia.com>, dri-devel@lists.freedesktop.org, 
	devicetree@vger.kernel.org, linux-tegra@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

=D1=87=D1=82, 3 =D0=B3=D1=80=D1=83=D0=B4. 2026=E2=80=AF=D1=80. =D0=BE 15:41=
 Rob Herring <robh@kernel.org> =D0=BF=D0=B8=D1=88=D0=B5:
>
> On Mon, Nov 30, 2026 at 01:41:51PM +0200, Svyatoslav Ryhel wrote:
> > Document nvidia,contiguous-rgb-pins, which describes the type of panel
> > wiring used for RGB.
> >
> > Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
> > ---
> >  .../bindings/display/tegra/nvidia,tegra20-dc.yaml    | 12 ++++++++++++
> >  1 file changed, 12 insertions(+)
> >
> > diff --git a/Documentation/devicetree/bindings/display/tegra/nvidia,teg=
ra20-dc.yaml b/Documentation/devicetree/bindings/display/tegra/nvidia,tegra=
20-dc.yaml
> > index 69be95afd5627..4d14fae3d606a 100644
> > --- a/Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-dc=
.yaml
> > +++ b/Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-dc=
.yaml
> > @@ -127,6 +127,18 @@ allOf:
> >                $ref: /schemas/types.yaml#/definitions/phandle
> >                description: phandle of a display panel
> >
> > +            nvidia,contiguous-rgb-pins:
> > +              type: boolean
> > +              description: |
> > +                Type of panel wiring used on the board.
> > +
> > +                Default is MSB, which corresponds to:
> > +                LD[23:0] =3D {R[1:0], G[1:0], B[1:0],
> > +                            R[7:2], G[7:2], B[7:2]}
> > +
> > +                If the property is set, corresponds to LSB:
> > +                LD[23:0] =3D {R[7:0], G[7:0], B[7:0]}
>
> My default position on this kind of property is every display controller
> needs to describe the format of the pins, so we don't need any more
> vendor specific properties and need a common set of properties to
> describe it. Maybe this one is unique enough. Maybe not. We probably
> need either a mapping that could define any component bit on any pin or
> a property with values that encode specific formats (much like pixel
> formats).
>

Hm, this seems to be used in some parallel bridges, but does not have
a particular standard, unless I am missing smth. If you have any ideas
how to describe this configuration, let me know.

> Rob
