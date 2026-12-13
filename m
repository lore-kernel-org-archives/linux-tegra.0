Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797179536;
	b=bljRH2Jm3Bw5jFw2aWbaHSUU1ZvNMYYhOAzCAhOtfftoT2ibzaSYXQLy/C7asna21L2r
	 GitZES3nHWVAF1eVfaY3sVso3Ju/+0oqizUji+wFGUfdwMNflrHfsmeo8M2saSo8wtHg5
	 dgHfcO+iFODh/8xYnPGRYsOyXwmZFrZJGdULEqRY6Z1w57yM4RUxnBL4u3CViEFLwfMJQ
	 XDxO2cChQqF1eiHVqkr0ReXpi48Ya+qWL9Li/n6cq6s0t3W029LADfv3QBz/+myw0JItZ
	 xFc97RazQJN5zVcjBw6yosk4UA86so8gAC4quGRSbWs81hUFij74qXa0vUAvjMxtcSw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797179536;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=lolNKV5aqNnwe+dwPbB7TiPKyGVE2mzWY4Qu/xsXIXM=;
	b=4K4scdrdLJAG3fY45lKICqT2Vbv7PmjImEmqVeCy9n20A0GDA+t2vx/uizSZ2Y93Libj
	 eV+e07512TElk97wMF4mCi6GiNac93nbl8StWznAV/zUH6nKu/NExGveqkW26+TbVHoN5
	 pckiS8nMvzYPVbYKZoMo0t+AyeZ60IDy6ttkSEEWPUEFqIwP3XW2dBeChrQwdFiOMkuDb
	 WTSbLZ88eeDCo/7d60WDO5Zu2OfZuXOuKuDc1btnyemtCRI6wSVyNwuWGnB0vy0lD5xqf
	 kzguo7KeAALBM/DBn1He/t8w7xa9YFFMHLAmhrwP1WqCyf2tLBcH+19CwO4Zj1wet8w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="hjeO/rrl";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA98F606A329
	for <linux-tegra@vger.kernel.org>; Sun, 13 Dec 2026 16:32:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA98F606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hjeO/rrl
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-386ab9ab619so4120675eec.1
        for <linux-tegra@vger.kernel.org>; Sun, 13 Dec 2026 08:32:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797179535; cv=none;
        d=google.com; s=arc-20260327;
        b=QAlF3bYEK7NrRQ/ZcBg5hCzGo/EDWVozBCR6EI3II0BvfznVbmdhmNT4z8tFl1KJ15
         Zmr5Tr3RQ8l02PRECC+FQf22CY9MuHi2R1SqhEtI+YDsDer7SayIi+j2JYvXKV5bJ06/
         g5cMQkEHjGxG9O8hoBtQauA5jrtHCl5s8PBrnSwUje3jhGh25PPmaX36fW91ZV7yyTuA
         3TR+O8398LvK1HPiW3MZMR1crC+tPL8m+JCYKJs+osAHGwLIfiRMsIkBNvpyftPXMe9z
         laShMc3iJGPmk+Kzf+ToaS20K4v/+qBRDOe5KX8Jp8hx1dEfwNiDY85Pte0N/f5dEqpC
         SHqg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=lolNKV5aqNnwe+dwPbB7TiPKyGVE2mzWY4Qu/xsXIXM=;
        fh=tFmL2rn6O5uwpcf/8jRmSf8sw29O3O0qQSRB3fZKleQ=;
        b=aZ7TijyoWn5hAJZrVBVC4FbNnHOmlz0m4bye5zsKzwGCzFtrs2WN0lG03Rp4NPV+ar
         7TeCFwgGMMunF/WBEtJQ42j/k10xqpgTekvpE8KAmXhNLgNp49jY/n0yuT29K7WQy0Xh
         MpDWu6IoycTZvFasnWd+64l9npBhffMqrXImOZFIyx6rvddAwyHaSlk+OmfWLyeKA4t0
         1JPyzNQY8LCCmEZ2Bnl66QTf5pDlbwcBC+ag3q8TY8VsC2d+cmC3+mChImzEmGZJ/dk5
         nfDSWVId5C0M27+oK/jCHyvMz8dUcWbnpjM1yKVAeqWhS2lzlUV9I6Ac6URFnpwVKKY0
         aAHQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797179535; x=1797784335; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lolNKV5aqNnwe+dwPbB7TiPKyGVE2mzWY4Qu/xsXIXM=;
        b=hjeO/rrlwer8dLdi8oXo5T5Aob4VeI3w0c0LO0xHHfqIX03dpNXr0CijGU7cOBN50B
         HIugIqTfw+CZzPEwwRg+VaeolQSzATvWaO/9Q+yJcj4Uq1gp3Il7C9TAdZub+V8VA90i
         sTm30jNCpsYr7VDSSZr/nT7cg/p5hfnWtVUdLBt+FaqimM2PYxg8UQJJLQqnruS1+I9g
         mNKoP0WHbfETM/hDTvGyyffHZkJy0h7z0l0IwbWmNQOnw/rK3on6yclSMxzw1YY8Uy7M
         Vi0UZKsYxg4LuvRK84IVogA5TSWMyTllEP7+JjtnCTk5oyiQDt5OxwvYnCAjpHpcyqF0
         a6nA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797179535; x=1797784335;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lolNKV5aqNnwe+dwPbB7TiPKyGVE2mzWY4Qu/xsXIXM=;
        b=aAszJrhOyZ9YqM/UIbFC9o5DHK498VZmKBSZ8ikFnjkMloQEw3jJiNyJwfOuU2Dqio
         YZTzPH96sjJbeQiUSY9lNGHFdW6LGZHH0VGVr7dSpCuwuLpvsTtJfH2kwmYb5DoBYU14
         Gq+Bz5ABv1o+s0JZYHRlSKPBx1XCgqFBnOVHqa3xywM0Yy/o2fB4il5LgcTzcBfHYAab
         ceQWFoMxDJQrv+0oTZUFNixcDLvfOA/7lNiFIC0AUXbkgAMA4nB5+H/Xf58A2UfBLMb0
         1r1O06JjYhaDnZSfLh+ZHNuj4VnoLQZJwjAg5LsJrF+A5Ny+RGu1p17Su5NEvOyRzHl3
         rYtg==
X-Forwarded-Encrypted: i=1; AL+hErGJYBicPEcoJvKhRfnJVCwoFKimLjeYg2UokPohxVEbgBIvKmivsRmfc5tESr3FkYA75OFi0lH3wTTPQA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFfMuzjdhS/pusGOO5whhPS/Zz1LXGHQ99YbuKYKF2Mudwl59pX
	0NttlSblFUTZdQ60yRFbDyCWKypMoqOU8nlWqhUzXKuEWBOI2TdkIjRAp7jiA6mc5epbrNyy2D4
	T9rAbgEOlGt7EsDaB2mUkpycWLfAYAxC/FdFq
X-Gm-Gg: AZFdTZe9u3Zn6bNgqdyOWZkCaQa9LH9k9RSUy/oQUq28+0zUySTStFV0bmqWuew3STC
	Vyq4doyPA8Va0dD1QbgI3nh56/hhzhrPiVM15WZYMo7evgtVqBlUjVJPMOYdaKu2sw3DYJtY+LY
	qQU75+otJ2Oygk/olCeGPrXifM5dwS09e9r0otjv72bi1w9WSCnc0dK7+eo2ul6T0x/fIdc8iSv
	lE7x4WccmU7w+jcZOArzZ5LV2oHj5KiYiBZGnq7uORukB4yFIsKbnPIcRZMS+gmmnwUybGJMxU8
	W8roxH8bDlmUSjFXsTXlEvDkqtSk14keUuGoj/SgSUEtwYi5SnWlHmf5Cqu8iP7DKt6xPlXGeuX
	8LcOYumE7+TaMo4IjwKNKgdjVHNz4SGaCaNXquU4pFNHzeYScj/LsG8mHygGtZpCEhoGaMIp/lt
	4ys2+y4iIGHwb5Zb64amG6y7MDSTuCWw==
X-Received: by 2002:a05:693c:2d92:b0:386:c5b8:960b with SMTP id
 5a478bee46e88-389f6343912mr5712382eec.17.1797179534667; Sun, 13 Dec 2026
 08:32:14 -0800 (PST)
X-Mailing-List: linux-tegra@vger.kernel.org
List-Id: <linux-tegra.vger.kernel.org>
List-Post: <mailto:linux-tegra@vger.kernel.org>
List-Help: <mailto:linux-tegra+help@vger.kernel.org>
List-Subscribe: <mailto:linux-tegra+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-tegra+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-tegra+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261213154802.5990-1-sidchintamaneni@gmail.com>
 <CAPVz0n0XiheJJ8w2xP2h10rFCrCW-0P1xFeebT5Rkky++CFk=w@mail.gmail.com> <CAE5sdEgCBdX9xnYrfYBY90DZfYae46x4uEeuSJJ7p3_+4moiBA@mail.gmail.com>
In-Reply-To: <CAE5sdEgCBdX9xnYrfYBY90DZfYae46x4uEeuSJJ7p3_+4moiBA@mail.gmail.com>
From: Svyatoslav Ryhel <clamor95@gmail.com>
Date: Sun, 13 Dec 2026 18:32:03 +0200
X-Gm-Features: Aa3M54oBlZb83NXa3qOAYtrBmMsyXIMmT8J6A-37vZwUaUrvJa_vy6HaYYllGKo
Message-ID: <CAPVz0n1nrMYKjugpavMya63kB16kK7rWj76r1fq2gGHeynL8uA@mail.gmail.com>
Subject: Re: [PATCH] ARM: tegra: tegra114: add missing nvidia,sample-rate to
 the DFLL node
To: Siddharth Chintamaneni <sidchintamaneni@gmail.com>
Cc: Thierry Reding <thierry.reding@kernel.org>, Jonathan Hunter <jonathanh@nvidia.com>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Mikko Perttunen <mperttunen@nvidia.com>, linux-tegra@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

=D0=BD=D0=B4, 13 =D0=B3=D1=80=D1=83=D0=B4. 2026=E2=80=AF=D1=80. =D0=BE 18:1=
2 Siddharth Chintamaneni
<sidchintamaneni@gmail.com> =D0=BF=D0=B8=D1=88=D0=B5:
>
> On Sun, 13 Dec 2026 at 08:03, Svyatoslav Ryhel <clamor95@gmail.com> wrote=
:
> >
> > =D0=BD=D0=B4, 13 =D0=B3=D1=80=D1=83=D0=B4. 2026=E2=80=AF=D1=80. =D0=BE =
17:48 Siddharth Chintamaneni
> > <sidchintamaneni@gmail.com> =D0=BF=D0=B8=D1=88=D0=B5:
> > >
> > > The nvidia,tegra124-dfll binding requires nvidia,sample-rate, and the
> > > clk-dfll driver fails probe with -EINVAL in dfll_fetch_common_params(=
)
> > > if it is missing. The Tegra114 DFLL node in tegra114.dtsi omits this
> > > property, so any Tegra114 board DT that enables the DFLL without
> > > providing its own nvidia,sample-rate fails to probe it and gets no
> > > DFLL-backed CPU DVFS.
> > >
> > > Add nvidia,sample-rate =3D <12500> to tegra114.dtsi, matching
> > > tegra124.dtsi. Existing boards that already specify a board-specific
> > > value (such as tegra114-asus-tf701t.dts) continue to override it.
> > >
> > > Tested on a Microsoft Surface 2 (Tegra114) with the DFLL enabled in t=
he
> > > board DT: clk-dfll probes, cpufreq-dt registers 17 OPPs, and the CPUs
> > > scale up to 1.9125 GHz.
> > >
> > > Fixes: 93ff9ffaf343 ("ARM: tegra: Add DFLL clock support for Tegra114=
")
> > > Signed-off-by: Siddharth Chintamaneni <sidchintamaneni@gmail.com>
> > > ---
> > >  arch/arm/boot/dts/nvidia/tegra114.dtsi | 1 +
> > >  1 file changed, 1 insertion(+)
> > >
> > > diff --git a/arch/arm/boot/dts/nvidia/tegra114.dtsi b/arch/arm/boot/d=
ts/nvidia/tegra114.dtsi
> > > index a5958f3a965b2..74c35fa3a4187 100644
> > > --- a/arch/arm/boot/dts/nvidia/tegra114.dtsi
> > > +++ b/arch/arm/boot/dts/nvidia/tegra114.dtsi
> > > @@ -987,6 +987,7 @@ dfll: clock@70110000 {
> > >                 reset-names =3D "dvco";
> > >                 #clock-cells =3D <0>;
> > >                 clock-output-names =3D "dfllCPU_out";
> > > +               nvidia,sample-rate =3D <12500>;
> > >                 nvidia,droop-ctrl =3D <0x00000f00>;
> > >                 nvidia,force-mode =3D <1>;
> > >                 nvidia,cf =3D <10>;
> > > --
> > > 2.50.1 (Apple Git-155)
> > >
> >
> > NAK, nvidia,sample-rate was now added deliberately since 12500 rate
> > may damage other Tegra114 devices if they do not overwrite it. See
> > here https://lore.kernel.org/lkml/12734451.O9o76ZdvQC@senjougahara/
>
> Thanks for the pointer. I'll drop this patch and will it be ok if I
> keep sample-rate
> in the Surface 2 board DT instead when I submit it upstream.

nvidia,sample-rate has to be defined in the device specific DT, so yes.
