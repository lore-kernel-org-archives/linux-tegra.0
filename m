Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797689399;
	b=KpH5CGy4zooIICNMgP/8ZkZCWgQxUcL9Xf8ihjzFs8sEYlyUKaY7T8lT8VhTqff+StwG
	 o1mXWpX3c6FkpkTNSFgJr6YjKFl8Vbqehr1c7F7ERkzYzRASBQwkHj6UdPqpNsjWSZCMn
	 KF39vAS4XTLNZDhK84b0I1GifAdWe7Db7GelmilkUJCtBGtjcUTrbzjLkzSNX8m2LlXeH
	 8rG3eVjd7tWyDe2Wyuo3fIF0n1bWBkmR/kyK8FdYRYIDkIY1Xrw8XPiBjLJXI+Sw5B6pN
	 kXVZJBoM7B4mxPMy58Lx1EnBvList8OhPdWiYlvnaKg+fn9CHpK2X+tfLIdV2+SlbEw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797689399;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=7oyrO9u1nmz0mja52oYQ+isQcpkkDuaKvcY4XGMIEEQ=;
	b=vpFSh9YPfp3D0YCxh7aoeG5HMt7eL2jRfvO3We6n+h4eSn/o4z212650ljlud7P/96E1
	 Ir6IbRAEI30n6/4X0qPRIDScOVBjHfPVDSs0RFCbTD8NykHYLKx77ySyDfstvurpQUU8c
	 QnfK9rBMLVcVeDbY796dqCESid5mm6A7muDpLjnE9n3Sp+ByWlEKWHrB40RAjMGxYRqPz
	 A7B1Z/sde2+sJ7Qqd/ucwwxi3H//D9Y81HjQKTIMmqpymAbyHC7PgKjIkkqtB+HKeO0R8
	 id8CQyvbSZw0AmGSvFzJbvMsDSu2hb5H8F7imc24kAqyMFIFYVJM7ebS9ubVrcXkcnw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fiS8bXG7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1406D606A332
	for <linux-tegra@vger.kernel.org>; Sat, 19 Dec 2026 14:09:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1406D606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fiS8bXG7
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38a456f1491so8642771eec.1
        for <linux-tegra@vger.kernel.org>; Sat, 19 Dec 2026 06:09:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797689398; cv=none;
        d=google.com; s=arc-20260327;
        b=B03RPT7SZt58stdG+ceT2JtXo52HFrLV9JPLmDdQvg9QeMVJjpY0wxAgN391xHWx9L
         /XOYDiqEx0QS8PD3HGztDKTxRox/AHeOhvZgWniK54IH74kX7l9kyb/OZQYK1lEqPipd
         6SO5KhWhJaezR745z6L457mqZd606nr7XUCWCyPejPVe6JFvY51pi28eQE5EcSxS75QK
         In4YANLpd2AEtEagrBTH83S73xkPeZS/J0U8TaG9q6BMhOLWwV3qu0SR/Z83vkPg0xw+
         e+MbwTR+XKOUVMD/9um4nkKJR0mjPXHfAOoNODHqRLkQn819wDFv8Asplbu5GgC6DjzR
         m9SA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=7oyrO9u1nmz0mja52oYQ+isQcpkkDuaKvcY4XGMIEEQ=;
        fh=o7vbzr+UfZ25ntWgtTX2UHcTHqtogaT/fWwrEVBLW6M=;
        b=N2YILEpztkksJ0AkWa1yUeivrZm/kv7pUXyyEnlhevFwzuA7S/+xj1aaGwLdoI6GGI
         ILzKnwIVA4TtZYswKM+mjScq+gkpxr2jrzHoNri2qrKsJqdtOTe6u27ji8mPQnN/m464
         RiTA3BvOSVh+AGX2OqylQ3magX3TNCpoj2kMUQwI2uIObqFnBLx7zMG4CQY196invK2Z
         9Gg0hzsJ6R2oXYwOrktYxjVzWsq1MLa2ufhKAcLlNSfeNkPS/BIt8hytRgdsB/SbiQ8d
         gl0qctrRPA/I9O7vY6IoJRW2mpShfew+2vgHuQF4N8kg08L1Uvmq/R7Ytv/qsRl/FgfW
         LOlg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797689398; x=1798294198; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7oyrO9u1nmz0mja52oYQ+isQcpkkDuaKvcY4XGMIEEQ=;
        b=fiS8bXG7giDh9WFZuCK7sKzvR1tpMMgvF+nj/0SFGUYF7D0J+tYrylOjb+LtqRz3nL
         7q47WFkl5J69lxnKODGNYxCWRBTj19IlfJhpcyhUwgk2nk7iDiL3CN1lVodRE6wogMkl
         f1seMpYsNkL3IuOFzcc8PBXKxZXSlVfa1GfMr6yE8Wiz9N0ODTwckJlgkxwZpeheoTir
         dvV1q2U77uL7T/2IE36gQJT9mjtR5CmNTIWfCJWRQxmDXhW6FZjXGUxwYS6+DIe0YZ4+
         GUAaAhwjFLLIl9aQt/lhZA42CBcR8PNnZRWwBDsapIFVxp0T+zfkNqBiBo/f5Ei011n8
         SKfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797689398; x=1798294198;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7oyrO9u1nmz0mja52oYQ+isQcpkkDuaKvcY4XGMIEEQ=;
        b=odbWbegG1XC/tbxgqm69FNNOfuIqN+ElooKQvWoPYViMMLskbA9rJ4rlP+dpmU2mxY
         zkgG8izEoNTTclxb9r+HSPTPxERXdf157rfO16IkoLP31ARrS4ArUFrLsR2k1WfJGTn1
         Q471PmqRLhx+4BO+tNTNwi5MEJJAIpY7O2lEBw4USl7gRPgOF8D8O2d2CDwe4PuiiuBl
         lT8PYDAW3vfMxGE7jRcSWk/i4DRJ+ytxVrMubKwiZY7a53BreXlI7FXUvpGR1Gp+MMDw
         Gh0oSFhqzGe3xqvMioJi+cX9IiGXBbbVP/uiUy5eS1TNfyOCh8smK7GTiYC13G+13qI3
         4EHA==
X-Forwarded-Encrypted: i=1; AL+hErHkA14iWdLGI/6KM6Qe0ErjBeFjk9GSz/TUcHi8NMSHxShU+wDKcE3+6aXWh9eodcbuc9nffK6m8KH3pQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHOjnqX7qSPwf41+/l+FEYdp/wDFK9HzKRI44ZJBscmJLcSUa1E
	s/McE0bo17zYybiQGK0fD77zxCKF2vTtCiapFfPdxj5OLh+e7ZsHFsJqmJCO13LhDL56XNWN770
	HyCffrW6NsBu9VxdszjLJ6E1JEmyCvTs=
X-Gm-Gg: AZFdTZc+Q19IrRs741eTCbFqHnKWazYVtKiMWVkNXjqH9fO+JDcwOKuProp9oMSnEf8
	/bd/8CAwS/m0RDx1VGx0SFMPWuWCyRiBVohuEPJ11vqg9yreYrttO7p+2WOTnYbKNJRaqV445QH
	GnOgKSkT2GR8EXEAb/SRCjJu6R0q5gZJu8VTTQkcKwD4CnQgg+rFYWnLAOFfZqbJGuMv9AJ0ZGs
	cA254KC7HvT/BDFXZsLLx/FnghsF5X5H2cwrGKBXYcjKWvicdHoL+QU9cufXfiI7hrcsAYYrun9
	p+2ur3mXAzYLAPZiwVGsTmRZc9tFwEpjIMbnBorsNDIYAvzIHFpwmHFYafx3tXDtM9EeW4mlEMa
	aWhp9uJRcANqfT5RwdyyPkX+R40Qkvq0hMZ9eFZai4phBo5zGfANOA7plQcDlW0AcbHjy6MHXPP
	N6IifOpy7hr8NwzSMeROUeAZPmtUKjOKS9gpYnzgoPaQavEYnHkX76
X-Received: by 2002:a05:7300:5415:b0:386:8d2:929b with SMTP id
 5a478bee46e88-38a9a08b170mr2807821eec.23.1797689397955; Sat, 19 Dec 2026
 06:09:57 -0800 (PST)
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
 <CAPVz0n0X7385BMjPerbSm8kbL7vyH+y940QK15_+D56mTxn0vA@mail.gmail.com> <CAL5cOWt3J0nTrA3HJE3VAMp58iwMT7D5J2ciKpV1YP_sCwn5Dw@mail.gmail.com>
In-Reply-To: <CAL5cOWt3J0nTrA3HJE3VAMp58iwMT7D5J2ciKpV1YP_sCwn5Dw@mail.gmail.com>
From: Svyatoslav Ryhel <clamor95@gmail.com>
Date: Sat, 19 Dec 2026 16:09:45 +0200
X-Gm-Features: Aa3M54okhsNSxrql_FWlzHBHYgLgv0c5jTfBoOtZ_voU6N4UOehB3ZNcphGi5xw
Message-ID: <CAPVz0n1yQR0AU5gSHN-WUcjizFJgUXjzTMLdfSMLa29DmHx46w@mail.gmail.com>
Subject: Re: [PATCH] gpu: host1x: mipi: Release the clock on power down
To: Alexandre Hamamdjian <azkali.limited@gmail.com>
Cc: Thierry Reding <thierry.reding@kernel.org>, Mikko Perttunen <mperttunen@nvidia.com>, 
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Jonathan Hunter <jonathanh@nvidia.com>, Thierry Reding <treding@nvidia.com>, 
	dri-devel@lists.freedesktop.org, linux-tegra@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

=D1=81=D0=B1, 19 =D0=B3=D1=80=D1=83=D0=B4. 2026=E2=80=AF=D1=80. =D0=BE 16:0=
2 Alexandre Hamamdjian
<azkali.limited@gmail.com> =D0=BF=D0=B8=D1=88=D0=B5:
>
>
>
> On Sat, Dec 19, 2026 at 8:38=E2=80=AFPM Svyatoslav Ryhel <clamor95@gmail.=
com> wrote:
>>
>> =D1=81=D0=B1, 19 =D0=B3=D1=80=D1=83=D0=B4. 2026=E2=80=AF=D1=80. =D0=BE 1=
3:58 Alexandre Hamamdjian via B4 Relay
>> <devnull+azkali.limited.gmail.com@kernel.org> =D0=BF=D0=B8=D1=88=D0=B5:
>> >
>> > From: Alexandre Hamamdjian <azkali.limited@gmail.com>
>> >
>> > tegra114_mipi_power_down() enables the calibration clock to write the
>> > pad registers and never disables it again. Every power down leaks one
>> > enable and the clock stays on for good.
>> >
>> > Fixes: 15372d4be7f0 ("gpu: host1x: mipi: Power down regulators when un=
used")
>> > Signed-off-by: Alexandre Hamamdjian <azkali.limited@gmail.com>
>> > ---
>> > Found on the NVIDIA SHIELD Portable (Tegra114) by watching the enable
>> > count of the mipi-cal clock in clk_summary: it went up by one on every
>> > panel power down. With this change it is back to 0 after boot and afte=
r
>> > each panel off/on cycle, and the panel still comes back.
>> >
>> > Nobody noticed so far as mipi-cal sits under clk_m on Tegra114. A
>> > separate patch for the clock driver moves it under PLL_P_OUT3, which t=
hen
>> > stays on because of this leak.
>> >
>> > Tested on top of v7.4-rc7, build tested on linux-next.
>> >
>> > I wrote the change. The Claude AI assistant spotted the growing enable
>> > count while testing, drafted this commit message and ran the builds an=
d
>> > the tests on the device.
>> > ---
>> >  drivers/gpu/host1x/tegra114-mipi.c | 2 ++
>> >  1 file changed, 2 insertions(+)
>> >
>> > diff --git a/drivers/gpu/host1x/tegra114-mipi.c b/drivers/gpu/host1x/t=
egra114-mipi.c
>> > index 49ed05d1a623..06130d453b9e 100644
>> > --- a/drivers/gpu/host1x/tegra114-mipi.c
>> > +++ b/drivers/gpu/host1x/tegra114-mipi.c
>> > @@ -197,6 +197,8 @@ static int tegra114_mipi_power_down(struct tegra_m=
ipi *mipi)
>> >         value |=3D MIPI_CAL_BIAS_PAD_PDVCLAMP;
>> >         tegra_mipi_writel(mipi, value, MIPI_CAL_BIAS_PAD_CFG0);
>> >
>> > +       clk_disable(mipi->clk);
>> > +
>> >         return 0;
>> >  }
>> >
>> >
>> > ---
>> > base-commit: 4ec6bc80cce1534fe02ad10f031a47952b7affa7
>> > change-id: 20261219-tegra-mipi-clk-leak-069460561ad1
>> >
>> > Best regards,
>> > --
>> > Alexandre Hamamdjian <azkali.limited@gmail.com>
>> >
>> >
>>
>> NAK
>>
>> Existing patch sent 25th of Oct 2026:
>> https://lore.kernel.org/lkml/20261025-upstream-host1x-mipi-clk-v1-1-6bc6=
e755b4cb@tsv-stahl-riesa.de/
>>
>> Reviewed by me and Mikko.
>>
>> Maybe you should consider checking LKML before sending your AI slop?
>
>
> I will be more careful. My goal is to upstream some fixes (mixed of AIand=
 hand made) for T114.
> I hope to submit without too much friction. Sorry for the duplicated work=
load this was not my intention.

Please do not take this personally, but this is like 4th or 5th report
of same issue. Integrating patches may take quite some time
unfortunately.
