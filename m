Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796964337;
	b=TgM2G4PWdjTFyGrfAG1xN6q5tKyDcxBVhkGWbAQI8jkk5XEAb+sSLKqY0M+mc5862te9
	 KLNLdAuC09x4JDLlv/i781qPk89LdJgQt94ZD0Y+W1MIfp17oH9ru6SP+NuYJ2s6KkMYO
	 2MFG1comnzrcQEAyeHajaxjjyN9Ip0rpqFYdaguGDf34hbjSVUNvj+KBYQJ4VWw8gbK5r
	 Xv5L1zBZmvEE5fOHAxVJ3t4Phq4UasnCHXeIIBxC+SIQS3wnpQr7LCEZ06IgwFJiBjVHS
	 X/Vr4DDCP/EufoS5rvoIoyo8HW3CvhivyIyMdvjEqghtZ/R4VIjylJfrDkkadpjI3Fw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796964337;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=+Rmxynr+VlcEuYqJg7gs4nXERTEtYuevC5DYBg/wLYw=;
	b=4BKYu8pFxFTCjQ52Q+LyqeSLzgxS+moekAAWDWU9aZmhQ8l7AtJlclR9JAG9vUV8wpmJ
	 K4MDBzmCdcFG/9toL44suJv2EVs7WwpH78j7tbVPgSMJHqsKluu/SkiN4pkpAk/Awc2rO
	 RrsNdUuMblbYrwiEioXQFoeADvo06e+OU1qCGOdK7CN0QKX08p0UrWgnvcqImDMU2tXmf
	 7pFCfmyYX0MjAAdaJwnlU/Qmd2UHy2pdeZNqpC1Yitnfg92pm8Yhpkuze8tY6UDm7tomd
	 a3clGSC8lFNIj2gDKaWgRN3FF4UAcqWdoee3OL9zz1ecPhNr6PmtCI4awsq6X1isoXQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iTbXRkvG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.180
Received: from mail-qk1-f180.google.com (mail-qk1-f180.google.com [209.85.222.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8299606A329
	for <linux-tegra@vger.kernel.org>; Fri, 11 Dec 2026 04:45:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8299606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iTbXRkvG
Received: by mail-qk1-f180.google.com with SMTP id af79cd13be357-94965745d92so28398785a.2
        for <linux-tegra@vger.kernel.org>; Thu, 10 Dec 2026 20:45:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796964336; cv=none;
        d=google.com; s=arc-20260327;
        b=q6Hbm6FNiyrm/5Is1h4x2K8I4XVBMx5qQgZ2TSBD0lLM57jrx/1rBoIWdIXCJmqniR
         eGJYiN4H5LeweB2IBF2d/bU1ttM/e6F4+NmFG7vcdVvZXPYgrB+Wt43/OjpITRjqu5zA
         LuHvdsZvT44Ybf90hOwyfbUebT8h2cS5jTkrM+uyOWzAES1Xnp5hYcfqNz4Fopq55RnL
         w38xKn7KTzc6BjSm2mMklZ3AG6YI5zouce/nJyKEnmiUgt0Vk+Vj2oOBZhGg8osV7uF+
         d8s2r6Wr0ZeHs6Y6HmjltISyFlBrZy6PeN6IhFxZKCr5DQPcQ7PhTE0XCnDzIIz1sdVd
         fN9Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=+Rmxynr+VlcEuYqJg7gs4nXERTEtYuevC5DYBg/wLYw=;
        fh=Nybv06e/7MMdy/FwZU67EHn0Uz3HzzOZfLQWMSbcAQk=;
        b=VX3mD45skQ9mpVsv1H4UOkQ7deYokobOQEdNfx4hIqvTV93VZyiOFDsTuhr6F1PWIz
         Vctbrw8PIKjIazh0O7ozwX9SaF9nR/2djYopgcrJ0WG0ysed0ynniPT+Bt7jApCmv02b
         HL1phFYR8stzxM1NoReK1UlqT/HhrqHrdKwLRIrper7u+u6EQ8sxBiOESPS3ONnEtY9F
         GtZIeKLWkkYRoxI9nkVdoAEQsYSUmN94v3inb9Gv7+/4mwcs03+WRbEaeVWuMAQwxURT
         5wjlCksvAs/gPwTJCSZZ/ZwsIjPpZZQJFDUQeDrQIm6sAUdjPKOXhUxBDX2CQEe9gl+j
         NcUw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796964336; x=1797569136; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+Rmxynr+VlcEuYqJg7gs4nXERTEtYuevC5DYBg/wLYw=;
        b=iTbXRkvGlQM0nBF+b9Gy/a+6AOcfPDKGQ4kNb3YZrHXAkbU74oPDvlQdLm7rv5BKlX
         MdocDOC+pp1XIOIlYWBOvz2/LJ1KXun8vhmuYD+j5ppXnuy12Ei+GfKW5vix/wIHysqN
         XlqmHmthGA98fqkE3ZSJGPJtrQhRJXLt/5PtvSAkCNIauZDcv+2KZDycRSrHUQZcixwE
         3UJig/0+dTXLAH1+TIDvyVzSzN5+tvRyYXHuL6Jx6X8tO+JtLWgWv4xCYAOADQZwiRMH
         ++S0FtXPGB95YCtUaSUWhC2imU8gp9dzDIepuRKK2oTqqrQDbbxtADac+SmRWVJCq4cu
         D50Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796964336; x=1797569136;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+Rmxynr+VlcEuYqJg7gs4nXERTEtYuevC5DYBg/wLYw=;
        b=NbanwkxrKOyJJKUqKL7XzPQN7HtodIGn9ecCTSjLSFIV+YCtD+wjLaY5HVXJY7Qpf4
         hOlect6s48O1UZF9eLMJG7vgBDzIaJYoK4GskeYLFlIOQXQ2vAp5YM8mYAYvo2hp+JhW
         JaixekppTrDrVnhjQBA8xtSUlhn9IKZlnMeHD8CO+C7Oitiz0tPR+pxiN7naI80IgeTb
         yNmJgQfi1LOnANnVYgfF4IZFdcjjQ5suW+h7dFj9nPG4kmZuAaC3SmMmMxXOmhT5ege3
         DmQFxF0AR34S2KqHRJ9U1b0b91+kgS+/e/wCK8Bg+GW+jeWqGh62gwJ0vEBKEtEIrR90
         CN9g==
X-Forwarded-Encrypted: i=1; AL+hErHPugiLf7bKU2ZLinCeFpUOo1Lr2Hs6GJl0l66GPR7ZneYAYgef+XE9GOqObXfgv4yUlqaaos+SUf0l/A==@vger.kernel.org
X-Gm-Message-State: APuU4Z/JDtSoANOEqg//ko/O8L2JvkLU1pClH1VC5gbPWt4+csWxVWni
	0tMFqfZkTa60KBrPHgSXRvnTT99DUF90VG1k5pHhn82PebUcF1MTeYVlwiCnxeb72vhatE2SsRX
	cAGzdGPC5qb/C5hZcAq7cQVlx3MwgJvw=
X-Gm-Gg: AZFdTZd5VjJjBaJQC0xF2r3q10KtvROyjtW4x555VsyDmQvm8aAfVxSIYzDB9ZAPBGF
	K2KZ5XF2cQ+H2SSKByVMTq9oYu6zsqRXV/Otb/mj9VCi18D5bGDgm7azy3zljnUMsySnXgOrSZ5
	ynR4mijbHzkB0HgPDAkDmTQxoX1oUtcNwJlzPYXEPafP8W+egDYwHh3MdobFEFpd0z2gEkQiAw3
	0WeJMajDThsLBmXwvjOwiHG092yRGPIpae5sLYoYwBDHlnD6IRgJm2jyCKWumoyfLwlrz0S6ANh
	IiKqrubz60AUIC1PJm0YzIwPtlHEdrJhgvJbwIkx9jZ6gRWnsRyZKo4wY28UCoTJLPSAXO1po1j
	o72sHeOFoYtRd12thvHYNECsdsAfo5UcFSf4j36/xL0p6+M25Vaug1xYjTQgigp7Q3xNAH3tnOf
	Ct5p9mA2bVoTxO7fSkjW66xw==
X-Received: by 2002:a05:620a:2941:b0:949:7920:9d09 with SMTP id
 af79cd13be357-94ae6ce4e07mr205663285a.35.1796964335614; Thu, 10 Dec 2026
 20:45:35 -0800 (PST)
X-Mailing-List: linux-tegra@vger.kernel.org
List-Id: <linux-tegra.vger.kernel.org>
List-Post: <mailto:linux-tegra@vger.kernel.org>
List-Help: <mailto:linux-tegra+help@vger.kernel.org>
List-Subscribe: <mailto:linux-tegra+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-tegra+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-tegra+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261016160700.3831336-1-sashal@kernel.org> <20261016160700.3831336-7-sashal@kernel.org>
 <vaif4BJtRCizzGlGyucUTw@nvidia.com>
In-Reply-To: <vaif4BJtRCizzGlGyucUTw@nvidia.com>
From: Dave Airlie <airlied@gmail.com>
Date: Fri, 11 Dec 2026 14:45:22 +1000
X-Gm-Features: Aa3M54qPbfs_gokrQ6DKYEa9gXdnopLHe6erhK9t1w0x9X5JPyDzKLdNQF0m2-A
Message-ID: <CAPM=9tyo+bQ=-2M1CnvDTwutKG3vZiqXypSLUdsVfm4Bg7FwkQ@mail.gmail.com>
Subject: Re: [PATCH v2 6/6] drm/nouveau/tegra: Keep the fuse clock enabled
 while the GPU is powered
To: Mikko Perttunen <mperttunen@nvidia.com>
Cc: Thierry Reding <thierry.reding@kernel.org>, Jonathan Hunter <jonathanh@nvidia.com>, 
	Lyude Paul <lyude@redhat.com>, Danilo Krummrich <dakr@kernel.org>, Sasha Levin <sashal@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Alexandre Courbot <acourbot@nvidia.com>, Aaron Kling <webgeek1234@gmail.com>, 
	Diogo Ivo <diogo.ivo@bootlin.com>, Svyatoslav Ryhel <clamor95@gmail.com>, 
	Dmitry Osipenko <dmitry.osipenko@collabora.com>, Simona Vetter <simona@ffwll.ch>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, dri-devel@lists.freedesktop.org, 
	nouveau@lists.freedesktop.org, devicetree@vger.kernel.org, 
	linux-tegra@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, 26 Nov 2026 at 17:09, Mikko Perttunen <mperttunen@nvidia.com> wrote=
:
>
> On Saturday, October 17, 2026 1:06=E2=80=AFAM Sasha Levin wrote:
> > Since the GPU on the Jetson TX1 was enabled in commit d1b725476104
> > ("arm64: tegra: p2180: Explicitly enable GPU"), nouveau often fails to
> > bring up the GM20B. Either BOOT_0 reads back garbage ("unknown chipset
> > (5ffefa47)"), or PRI reads of the GPC PLL time out ("MMIO read of
> > 00000000 FAULT at 137000 [ TIMEOUT ]"), or the first register reads in
> > nvkm_device_ctor() stall until an asynchronous SError. How often depend=
s
> > on the board; one board fails on every boot.
> >
> > nouveau powers the GPU up with the fuse clock gated: since commit
> > 24a15252ff04 ("soc/tegra: fuse: Add runtime PM support"), the Tegra fus=
e
> > driver only enables that clock around its own fuse reads. NVIDIA's
> > downstream nvgpu driver enables the fuse clock along with the other GPU
> > clocks whenever the GPU is powered. Do the same: take an optional "fuse=
"
> > clock and keep it enabled from before the GPU rail is turned on until
> > after it is turned off. The clock is optional so that device trees that
> > lack it keep working as before.
> >
> > Tested on eight Jetson TX1 devkits, on mainline and on v6.18. Without
> > this patch, the GPU failed to come up in 27 of 109 boots; with it, in 1=
1
> > of 291, none of them with a garbage BOOT_0. On the board that failed on
> > every boot, 38 of 40 boots now succeed. The remaining failures are
> > mostly a register read that stalls until an SError; wherever the consol=
e
> > shows when, nouveau had already finished probing. Such stalls also occu=
r
> > without this patch and are a separate problem. The Jetson Nano, which
> > shares the Tegra210 GPU node, still works (24 of 24 boots).
> >
> > Fixes: d1b725476104 ("arm64: tegra: p2180: Explicitly enable GPU")
> > Assisted-by: LLM
> > Signed-off-by: Sasha Levin <sashal@kernel.org>

Since the later tegra enablement seems to depend on this, is there a
plan to land it

Acked-by: Dave Airlie <airlied@redhat.com> for the nouveau bit if needed.

Dave.
