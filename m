Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797689614;
	b=NQlPKgMHgqsTWQY4Y6IoRIDXQgxS+cvbt/3UQglmzVCOGIedZQyxiWFUWQXVGJcUGz4I
	 3mwQSdiuy5U+pVXlbY9MNLfDgV5U1iGk/WwkSFYsbaDDFM1fdoHZZPIpQBPZsY3hccPOc
	 xyxZAx6K+TvUpC4EITf15K9sgWkNJPUSAL6yekT2Gqvrn7Oa9rgzm0uCuI7Fwhdc+0NOL
	 vpWb2jXFExSqm48VR2KINx9lOBN43+yx+jWwOQgQZ6/36Z6/73ZYBt+W3EXltdg8IsMqh
	 vKU1siBveZiBmGdUthMPuXcS+eSPOYFa2LpHNP2rYSZPbb5cTwfBW3+CKsabBxsSm5w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797689614;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=YA1gPGKezfuc/kdhlFrZ7PVpVL2EDtp/ZwAjx7XOezQ=;
	b=EzihMclqVOFbAOn2DrD+TIPlmvr8NOAC02pa+f/rDFDrmVozmOizJrQMmwMIJ5PGOTpJ
	 aqMP97gCgs8x/SakAjcqF/4eZdv6WWmB+HshNcuSjPbeQP0akjvJSe8jEBAyX9vCkeRso
	 fiEHkJb+TywxoOxCvQo8RFqiZytGz4Q1+U7+P4+pWMmbKGPgYFveHiOvtjidRVkslBzV+
	 +Bq6DS0Xg7ba0p9A1pPyzeKLctZMODf8OTB3ZQG2ZL61ldLD5RYZYAtnluzFhNmVLmP+c
	 SbaT8G3gDy/WBxG63EybRWN+rvJrNtk88a8ypSxioaB6Pzso+JeTdcgv2QLvvRE0lhA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="zi/leV7N";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.41
Received: from mail-qv1-f41.google.com (mail-qv1-f41.google.com [209.85.219.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CABE6606A32F
	for <linux-tegra@vger.kernel.org>; Sat, 19 Dec 2026 14:13:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CABE6606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zi/leV7N
Received: by mail-qv1-f41.google.com with SMTP id 6a1803df08f44-924577537d3so13859216d6.1
        for <linux-tegra@vger.kernel.org>; Sat, 19 Dec 2026 06:13:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797689613; cv=none;
        d=google.com; s=arc-20260327;
        b=Z+N6GR0sEHSCN3uz48HkEMEU8rWpT5JGqE35YVrsoMxjPxZoAL1DOhcbrJQZqn6Rh1
         U7rjfJQ1YkXTrpPEi4NHHbAy3ekG1jmg0QwQVNqmONt6Z7HT5DTR9/IRATaLIdez1smq
         Es3EKpMMkrQpwiQMByjner4HHi8mXFK+q4LAU1n2Ouf+ooB234oWbDk+6nolepvCKPY3
         cT8vr6OulnNo0FMKlUcesRtQ0UIF8KX1ypvpfr/rtVdqf6Zm7LgSjfBIdJw1dG9Pqjf0
         +VgrMVFFw966LGMgiiVbM9MCqTt2hJ5JXlS2IzXdMmtJoOHzOGDmoI9EnjEBhEMhAm8G
         AiTQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=YA1gPGKezfuc/kdhlFrZ7PVpVL2EDtp/ZwAjx7XOezQ=;
        fh=zGdk27RGPCutE6cgZRmVSqzS2qESw1QV3+d2vuRzQ2A=;
        b=Dq5O9JdPBN9F0V2O2UpvvJmWhfivl66F7vU73unWEJZWWrImYtPrLQdMrzHWfkKi9s
         pp6Y3CCehghuvK6vQeZxZ9v5QV9/Gcpc3PLeG+mN7mRwX8NZZHYX1epTEgo3KQehEn+g
         +NZDWtmmHM3QTzaNMq7QjFwEQbLZIZZTRRgMGJJfis1TXtj9YdfQF3vVmRkou0t030ob
         lnJoAbg3hHxaaJYLYDuvoewrjIBH3rcujyqPIfDOGN8K0rQT+fkulmGO8t96PRqDAYOE
         Zhlr7oZLhgfjH8Lva5hah1mMPRmpZlWUQJMgoOJ07WqOzahvCOFVDFV0ooA4bOtG8WkM
         jloA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797689613; x=1798294413; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YA1gPGKezfuc/kdhlFrZ7PVpVL2EDtp/ZwAjx7XOezQ=;
        b=zi/leV7NJYZp+SHt7Yo9L6jyAyCMwHs9wwVHbc4CFs1cn6zrh7qALeJU9337teodng
         e+MR57df9xEWTJAZx1DuhaH+oQMpw5PnhLlBWjJCxj7YzzXmP6s2nS+i4P0G5aE9ZLLo
         LRHwUf4y8cHZH6Ur0pjZ8LELTXWAKwqhHCgRqLnkzVszcYpjK2bT4vGsQwVcSSRxsorQ
         6pNTyPIbJ0lb1jUrgzFUEzkDQv2f4jrHElycUfl+TSFsZNT4aBzWZzUeY5l4HFi2Wqpc
         c1vfpprtEh8xwuNAEypYpcpynAQY8VL8TJgukSf2U0V7IhnMJu4Xu+CIrejgXu7J3UJS
         A5Iw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797689613; x=1798294413;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YA1gPGKezfuc/kdhlFrZ7PVpVL2EDtp/ZwAjx7XOezQ=;
        b=wSJgIRV7ZxYY2352wrww10MrTzmQxYJj7d0gs1bZa5DWgUqT/re/MFbYNlDPpoKEBE
         Tyem/1w1+XsAilMkb0hBOQAFQZKZNEF+lYThLKOHV0iuEnCIHVfvWkYL6EoYEhC6kEfa
         k48sTbhEZqeLBPo2qlbIYQRrmipGd7KEn1t6YjRU7d3CGkEt2LTyFgm+r8EUDjFt+/e+
         ecdZbGybXg7NEvxTaWGlnOfjJ8hQ4AR5vnx+pVY4GbzBYjh2MuaoFsb2Bok324zpLhxD
         teT5JWUo5XLsy5JUMqeV1AV6vkBZNRXtjKdbQ5DaDro7N/F0jhh7aKadZSpRmk2vqEfD
         TqGg==
X-Forwarded-Encrypted: i=1; AL+hErGiJk2I+yq/8zvok360jYgIdMxcHRU0yqd6OMdxmtqjYG0Gjdxs7fsVQHGFUDYq2NGASYKne6iTIZI4nQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEejy1fTb3Ge/a4ML1X08P7TMN4ZC9+Q5TRqnUSBtcgsGdbpgfT
	JfpO+Ou0+xNTa5qz4/y46aqlLBbIebuZlh8lm28tPRoWswLQqhUzsCNSG1wpddS6/3Alsaqu/ev
	XTt64LLKRqFqdZk7i3sHyiL18NJdafl4=
X-Gm-Gg: AZFdTZcLJV3gl8U6X1GAHCmCOIlBbLwL41AdKYGhdJ3iOzcR0Dd22W6//dJRPnwEVja
	MpAyXAcewnYVzw0Uj0F5onHsVG9zGffggY8/VyNliPYtMlvSSJNHxgvgElwnEAEXKj0HDwXBDCi
	HK6u0ES6a7XQ1ysSohvXUSHFumuFCvEXRvH+v6A8pdzQju0Nl4kRrDGrpN1JQ1EZr+3ueNR1Lym
	L8a5EjDLREej4q9A8z9f7Jwtxy2ARZlzxJbuPFQ59CFEwi9tDyNDNJ8jBxgt4DI9cdN1xuYWIU4
	EDa23eMu4LNagD6VmdEHW58qetmRArPl+HTYdMKcgq9dcXmyZtORG4PcSBespJdYtDHTHaThyr9
	19CpIAR6V3NvABW5Tenx39/sZIQfACL5gkOtObAE9vDtfxv3kHWmmhUIz/jOeDCUfzTSQWrNlXD
	KeGQ==
X-Received: by 2002:a05:6214:f2b:b0:924:329f:3c88 with SMTP id
 6a1803df08f44-9246edad1aamr33026196d6.56.1797689612593; Sat, 19 Dec 2026
 06:13:32 -0800 (PST)
X-Mailing-List: linux-tegra@vger.kernel.org
List-Id: <linux-tegra.vger.kernel.org>
List-Post: <mailto:linux-tegra@vger.kernel.org>
List-Help: <mailto:linux-tegra+help@vger.kernel.org>
List-Subscribe: <mailto:linux-tegra+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-tegra+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-tegra+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261219-tegra-mipi-clk-leak-v1-1-92b329c6a8c2@gmail.com>
 <CAPVz0n0X7385BMjPerbSm8kbL7vyH+y940QK15_+D56mTxn0vA@mail.gmail.com>
 <CAL5cOWt3J0nTrA3HJE3VAMp58iwMT7D5J2ciKpV1YP_sCwn5Dw@mail.gmail.com> <CAPVz0n1yQR0AU5gSHN-WUcjizFJgUXjzTMLdfSMLa29DmHx46w@mail.gmail.com>
In-Reply-To: <CAPVz0n1yQR0AU5gSHN-WUcjizFJgUXjzTMLdfSMLa29DmHx46w@mail.gmail.com>
From: Alexandre Hamamdjian <azkali.limited@gmail.com>
Date: Sat, 19 Dec 2026 21:13:21 +0700
X-Gm-Features: Aa3M54p-30euvuid12HiY81gf0Hy0DjuZZp_GKoYAay9s1RFdyIQXxTgu16SL6c
Message-ID: <CAL5cOWs4e9FNzycqF+=FK7OU8x1vRZZtVjfEtZ-W+Y8_grNpEw@mail.gmail.com>
Subject: Re: [PATCH] gpu: host1x: mipi: Release the clock on power down
To: Svyatoslav Ryhel <clamor95@gmail.com>
Cc: Thierry Reding <thierry.reding@kernel.org>, Mikko Perttunen <mperttunen@nvidia.com>, 
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Jonathan Hunter <jonathanh@nvidia.com>, Thierry Reding <treding@nvidia.com>, 
	dri-devel@lists.freedesktop.org, linux-tegra@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

I understand that the role of reviewers is not to handhold
contributors, who are expected to be fully aware of and in control of
their submission. This is even more true given the kernel's welcoming
public position towards LLM-assisted development. I respect your
position and point of vue.


On Sat, Dec 19, 2026 at 9:09=E2=80=AFPM Svyatoslav Ryhel <clamor95@gmail.co=
m> wrote:
>
> =D1=81=D0=B1, 19 =D0=B3=D1=80=D1=83=D0=B4. 2026=E2=80=AF=D1=80. =D0=BE 16=
:02 Alexandre Hamamdjian
> <azkali.limited@gmail.com> =D0=BF=D0=B8=D1=88=D0=B5:
> >
> >
> >
> > On Sat, Dec 19, 2026 at 8:38=E2=80=AFPM Svyatoslav Ryhel <clamor95@gmai=
l.com> wrote:
> >>
> >> =D1=81=D0=B1, 19 =D0=B3=D1=80=D1=83=D0=B4. 2026=E2=80=AF=D1=80. =D0=BE=
 13:58 Alexandre Hamamdjian via B4 Relay
> >> <devnull+azkali.limited.gmail.com@kernel.org> =D0=BF=D0=B8=D1=88=D0=B5=
:
> >> >
> >> > From: Alexandre Hamamdjian <azkali.limited@gmail.com>
> >> >
> >> > tegra114_mipi_power_down() enables the calibration clock to write th=
e
> >> > pad registers and never disables it again. Every power down leaks on=
e
> >> > enable and the clock stays on for good.
> >> >
> >> > Fixes: 15372d4be7f0 ("gpu: host1x: mipi: Power down regulators when =
unused")
> >> > Signed-off-by: Alexandre Hamamdjian <azkali.limited@gmail.com>
> >> > ---
> >> > Found on the NVIDIA SHIELD Portable (Tegra114) by watching the enabl=
e
> >> > count of the mipi-cal clock in clk_summary: it went up by one on eve=
ry
> >> > panel power down. With this change it is back to 0 after boot and af=
ter
> >> > each panel off/on cycle, and the panel still comes back.
> >> >
> >> > Nobody noticed so far as mipi-cal sits under clk_m on Tegra114. A
> >> > separate patch for the clock driver moves it under PLL_P_OUT3, which=
 then
> >> > stays on because of this leak.
> >> >
> >> > Tested on top of v7.4-rc7, build tested on linux-next.
> >> >
> >> > I wrote the change. The Claude AI assistant spotted the growing enab=
le
> >> > count while testing, drafted this commit message and ran the builds =
and
> >> > the tests on the device.
> >> > ---
> >> >  drivers/gpu/host1x/tegra114-mipi.c | 2 ++
> >> >  1 file changed, 2 insertions(+)
> >> >
> >> > diff --git a/drivers/gpu/host1x/tegra114-mipi.c b/drivers/gpu/host1x=
/tegra114-mipi.c
> >> > index 49ed05d1a623..06130d453b9e 100644
> >> > --- a/drivers/gpu/host1x/tegra114-mipi.c
> >> > +++ b/drivers/gpu/host1x/tegra114-mipi.c
> >> > @@ -197,6 +197,8 @@ static int tegra114_mipi_power_down(struct tegra=
_mipi *mipi)
> >> >         value |=3D MIPI_CAL_BIAS_PAD_PDVCLAMP;
> >> >         tegra_mipi_writel(mipi, value, MIPI_CAL_BIAS_PAD_CFG0);
> >> >
> >> > +       clk_disable(mipi->clk);
> >> > +
> >> >         return 0;
> >> >  }
> >> >
> >> >
> >> > ---
> >> > base-commit: 4ec6bc80cce1534fe02ad10f031a47952b7affa7
> >> > change-id: 20261219-tegra-mipi-clk-leak-069460561ad1
> >> >
> >> > Best regards,
> >> > --
> >> > Alexandre Hamamdjian <azkali.limited@gmail.com>
> >> >
> >> >
> >>
> >> NAK
> >>
> >> Existing patch sent 25th of Oct 2026:
> >> https://lore.kernel.org/lkml/20261025-upstream-host1x-mipi-clk-v1-1-6b=
c6e755b4cb@tsv-stahl-riesa.de/
> >>
> >> Reviewed by me and Mikko.
> >>
> >> Maybe you should consider checking LKML before sending your AI slop?
> >
> >
> > I will be more careful. My goal is to upstream some fixes (mixed of AIa=
nd hand made) for T114.
> > I hope to submit without too much friction. Sorry for the duplicated wo=
rkload this was not my intention.
>
> Please do not take this personally, but this is like 4th or 5th report
> of same issue. Integrating patches may take quite some time
> unfortunately.
