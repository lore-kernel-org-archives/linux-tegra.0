Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797178355;
	b=i1S0+WRsYknkwBmAPW8GYEJ2cHxjewvyptFZ6KN6s1XRManfFTtmeOTYea2yk/g2/WBH
	 mO2E9qPLcj3Hsg3XeZ1gx2MzrK/LuvjioLA9kgbKFPfNrXa2TNkfajgcj+DCACcR2spRN
	 6L8wLwf15sFChwAbYGSyaLz05gL+rQjr0MNGeO5J0fH/r6yn3dqU30GDhF2x2QWTSx/KC
	 hce+4pVcp2OzIS7Ppjp+axyApK9sX5LXn9c0009BsPX4id8P1PEFh1FPV9KL4j0qnA72W
	 BuIkKcP+awe0k9rXTxzQ1IPt+g6AtmLJDMDOHzxyRDuib+/tCvVVZ9Ta2tD7l6gLjNA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797178355;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=zs5nSeJOKcy1rRYfxhL+opKuRmavnNFVyFwJJ14ozx8=;
	b=hmsrrtUCppCQHp3KYL19ozsM/K+R2fu0ZDL/frXmai/L0QrJEjEKqk8A/DLzKOCnLwrN
	 BFyRIULFPd6Ntk+VNuZ24yFGkkinOPGC+ch86M763xY69uRr2s4X5S81e6PHhGcRXTx7M
	 4sQFTDPz0aEKvjW6l21qBmSaxp3WHqSUkMFl3fWOaDjVHTND1XzZaSgVq2GJ2MEAKPNqW
	 cDJbtpn6wx18HhAg3bwQVn1G1g9dVT8gV7BoLvfHr2xCMp46+fYrvC0woAfpjdwtTSQJM
	 fTtya9Mxl7ZDCaZRiGlTugKzDI0V70+2XhAqfyVTbQNxjOPwyxbIsG9IIttq78ddvlQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=knYe+WG6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.173
Received: from mail-yw1-f173.google.com (mail-yw1-f173.google.com [209.85.128.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61AA7606A32C
	for <linux-tegra@vger.kernel.org>; Sun, 13 Dec 2026 16:12:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61AA7606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=knYe+WG6
Received: by mail-yw1-f173.google.com with SMTP id 00721157ae682-8b4e2ec4b42so12682317b3.0
        for <linux-tegra@vger.kernel.org>; Sun, 13 Dec 2026 08:12:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797178354; cv=none;
        d=google.com; s=arc-20260327;
        b=nMOuMPB8ULEkzv2Ci9hqs6NEXs5HUAuA5U8ptOGIRwyKkURzSm9EVKNPCZzP5VMEeR
         5lHRb4xd2zmthEXOYHAVTjdswIn2GVFDWYeskRegKKBT+gPQ8yymmKXJ5/HN4PsGKPeP
         IQP6Zufudng+yVVnhyurX3ZvxXTjGfNzSf/bjqmx0YSvglTkGHIcvMVPK+RKvyCoHCz5
         ruoYlefkL9Cx4ja+uurPYNiP/Voq/5M47ESs/8DrCQWx0dNOJN7xZEUkE+g2s0A0gYqT
         ytKhhisAmMApoAKxu54rMh2aiygie5MOm2FLb9qdd3Vrmk7ktPZx43xQwsBHSicciM1F
         iBgA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=zs5nSeJOKcy1rRYfxhL+opKuRmavnNFVyFwJJ14ozx8=;
        fh=1fnY6zYD5bXUbAtjTFPpz1CuQGDIe2tVHLzHL7V+DtI=;
        b=EvuIZxw3YPlMKt87vW5/YqE4xR1+jE61N3rfK9t1wiDJcSD9jNr+W/RLa/jAbjbc8n
         nKqMbX+B/1wTXmGJ5h8SrEWpr1yNBfUwuS7ea3VNcHWUETIPjquiizmfo1NzLCEKmjBE
         r2H4KtmB2FQIm8H5xW/lVVyjp6ClL6c9+koT85k+nom7cFVMLUKByes54OUhQvUFetOL
         QvgDV04R5xlaQlNBIhOOeePqY6gFE/6B0U1nMaL+exxqxOgHCXXNdshMByNQEgECnfUb
         ekcqKxX/fVJbb2K70uUXXcO4xfA3SEKG+Xo9zk/kqKxz1YsAxkd39Q/UuvnIsgvnA8wT
         2KRQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797178354; x=1797783154; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zs5nSeJOKcy1rRYfxhL+opKuRmavnNFVyFwJJ14ozx8=;
        b=knYe+WG6zWi6SiU4bTgGIaCctE5D50FWcqY0YnBaVAabuHc2LzMni3PIGVTjeVah+h
         DGua6H8TAbhzA0gUrePMvTdAciUXYNikDuQCpciX8Pp+UDyvFI/G5GNzrisOSzpW35HM
         Zsm7L8IaOefGw/OmtgIHTNrXfiQyrAg0nTr0akoluSUoni7baV7O7eUJKRotDceLwQ3o
         GDSkj/HWdfr5i+ZoJaqKkRvUemLWIm34mtdWPTuMOKwTvEeNMPpKHcO6NUGOk53eH7tL
         dwlA6fnb9G5MmLLEhdKJKW6/QZkypxDC43jns1+2N2geITXDe3oRurVaHW7cN8o+e6xB
         VrdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797178354; x=1797783154;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zs5nSeJOKcy1rRYfxhL+opKuRmavnNFVyFwJJ14ozx8=;
        b=1jdyEt8ZV5xYp/+a2D19yzBDnYuajFhICu1EWEefAUN4trFculza4fkCPiOipmjmxW
         Ww3p+z4QPUBTOJpwKcNxtUgkXox/36oYg2RbmLwYIYQq42Fj/XNR1lrsSmt1LPVuU+ge
         CH0JMDtpjovmDhrRHYMq7/5/ebsZS//aRGj1+rsC0iS9ebgXGaBD4kHwBt7hNecuOnur
         0hVIDP+Y2uHSco0FqrzgThqr7nBJNbFssxHJ8msa9NulKluJgUOVGXfyuGGg7xPyV9CX
         o/47DsUENwqPDwNhOFxvlAmLZVMnzC00lq/XLPxFJl5HsUD4KYKfHrwsa65+5x6QtgQ+
         hFGQ==
X-Forwarded-Encrypted: i=1; AL+hErGaK/SMc/crbsPMcPkQqsAV3wwV56m0x3+fyiZ0u1811iRXe/M1aoO++zKYCkrazkzEa2TdlUaQFKyJ7w==@vger.kernel.org
X-Gm-Message-State: AB4q+uFjBxYMaeFKH0AXxQGkrTXsc0mnpnin/iy0OWd8jWEOq5yjiPD1
	3N472otkbLRbabe5xA8AwL9+bJ6uJ4rRt8Bi3l9dgdc91L3b6QIfo3nors4HZB8WlTaxDXITPsE
	Yj4VjSCXwrAzpCIx5QMJ4Vb+JIi5ZwXA=
X-Gm-Gg: AZFdTZde08YtRye2CjEYlYkRE/joo72OyGsT6QwtMIFPSDVlstHFOFf4ewpcaHcUsUh
	fxFNX+OlZOm0A3H58w3WwtRcOPtaWviGPw2oSTmdVZAlRQmy7Ff7evBkbWRoLMelhUHTqetvk6Y
	w1vLKy+2MWtVPyKIQp8zJ6pcNc4AB7M8rM7oOopLdFZDTdJRPCxZ1vCaHF3s1bIOnWmnMJ0nxOY
	Z4s/v3xEZENVzoi28GpSX+wtQoVmaK+HNAdh1+H4xKjjGEyLm532+lCLoqCZR3dAE9kB8pBtKFz
	30VGodBZ7NolL549XSL0k+xc4pQEYFXzQquVYmmALafiSM11fUtt0Dj/effPaleQoUWRr2ubpV2
	fc2pEqoyhKEEps5089QyvhQAHVHhWIb9gEwUfPGeedc3LtM2/by5hbawwQmXXPG3BYVvpTd1VHC
	RLoZkxNpJjh6XAzatUIQihyTTkmNOGjOS/GoxUNB7FHqKe4G11LtMi/O+stcLFuvCIsPj5v+u4F
	+NBeSvrXUg60WcjDAZjdz29rMNUQ1Bo4EfPhCmIig96h7GZGygEHoK5IHoX69ivSQ33nUtYGTpC
	M4g+6dzcGecZ
X-Received: by 2002:a05:690c:f09:b0:8b5:2fa8:a678 with SMTP id
 00721157ae682-8b77779bcebmr15737337b3.14.1797178354223; Sun, 13 Dec 2026
 08:12:34 -0800 (PST)
X-Mailing-List: linux-tegra@vger.kernel.org
List-Id: <linux-tegra.vger.kernel.org>
List-Post: <mailto:linux-tegra@vger.kernel.org>
List-Help: <mailto:linux-tegra+help@vger.kernel.org>
List-Subscribe: <mailto:linux-tegra+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-tegra+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-tegra+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261213154802.5990-1-sidchintamaneni@gmail.com> <CAPVz0n0XiheJJ8w2xP2h10rFCrCW-0P1xFeebT5Rkky++CFk=w@mail.gmail.com>
In-Reply-To: <CAPVz0n0XiheJJ8w2xP2h10rFCrCW-0P1xFeebT5Rkky++CFk=w@mail.gmail.com>
From: Siddharth Chintamaneni <sidchintamaneni@gmail.com>
Date: Sun, 13 Dec 2026 08:12:23 -0800
X-Gm-Features: Aa3M54rdSObJoZ00t1SSIBhOHuLxAWoOe6SlOHEl21ye0QnOraS8TfA0wDYP6gw
Message-ID: <CAE5sdEgCBdX9xnYrfYBY90DZfYae46x4uEeuSJJ7p3_+4moiBA@mail.gmail.com>
Subject: Re: [PATCH] ARM: tegra: tegra114: add missing nvidia,sample-rate to
 the DFLL node
To: Svyatoslav Ryhel <clamor95@gmail.com>
Cc: Thierry Reding <thierry.reding@kernel.org>, Jonathan Hunter <jonathanh@nvidia.com>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Mikko Perttunen <mperttunen@nvidia.com>, linux-tegra@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, 13 Dec 2026 at 08:03, Svyatoslav Ryhel <clamor95@gmail.com> wrote:
>
> =D0=BD=D0=B4, 13 =D0=B3=D1=80=D1=83=D0=B4. 2026=E2=80=AF=D1=80. =D0=BE 17=
:48 Siddharth Chintamaneni
> <sidchintamaneni@gmail.com> =D0=BF=D0=B8=D1=88=D0=B5:
> >
> > The nvidia,tegra124-dfll binding requires nvidia,sample-rate, and the
> > clk-dfll driver fails probe with -EINVAL in dfll_fetch_common_params()
> > if it is missing. The Tegra114 DFLL node in tegra114.dtsi omits this
> > property, so any Tegra114 board DT that enables the DFLL without
> > providing its own nvidia,sample-rate fails to probe it and gets no
> > DFLL-backed CPU DVFS.
> >
> > Add nvidia,sample-rate =3D <12500> to tegra114.dtsi, matching
> > tegra124.dtsi. Existing boards that already specify a board-specific
> > value (such as tegra114-asus-tf701t.dts) continue to override it.
> >
> > Tested on a Microsoft Surface 2 (Tegra114) with the DFLL enabled in the
> > board DT: clk-dfll probes, cpufreq-dt registers 17 OPPs, and the CPUs
> > scale up to 1.9125 GHz.
> >
> > Fixes: 93ff9ffaf343 ("ARM: tegra: Add DFLL clock support for Tegra114")
> > Signed-off-by: Siddharth Chintamaneni <sidchintamaneni@gmail.com>
> > ---
> >  arch/arm/boot/dts/nvidia/tegra114.dtsi | 1 +
> >  1 file changed, 1 insertion(+)
> >
> > diff --git a/arch/arm/boot/dts/nvidia/tegra114.dtsi b/arch/arm/boot/dts=
/nvidia/tegra114.dtsi
> > index a5958f3a965b2..74c35fa3a4187 100644
> > --- a/arch/arm/boot/dts/nvidia/tegra114.dtsi
> > +++ b/arch/arm/boot/dts/nvidia/tegra114.dtsi
> > @@ -987,6 +987,7 @@ dfll: clock@70110000 {
> >                 reset-names =3D "dvco";
> >                 #clock-cells =3D <0>;
> >                 clock-output-names =3D "dfllCPU_out";
> > +               nvidia,sample-rate =3D <12500>;
> >                 nvidia,droop-ctrl =3D <0x00000f00>;
> >                 nvidia,force-mode =3D <1>;
> >                 nvidia,cf =3D <10>;
> > --
> > 2.50.1 (Apple Git-155)
> >
>
> NAK, nvidia,sample-rate was now added deliberately since 12500 rate
> may damage other Tegra114 devices if they do not overwrite it. See
> here https://lore.kernel.org/lkml/12734451.O9o76ZdvQC@senjougahara/

Thanks for the pointer. I'll drop this patch and will it be ok if I
keep sample-rate
in the Surface 2 board DT instead when I submit it upstream.
