Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796653949;
	b=biaSI7Slc0GyAY431i7lLBC7Q88lOuHe9r5t6TeC/cR9VoHhqVNAOVqqXcEMzHkE2Vja
	 O8KsSXAqUb3KJxSDb4kxK2beyVv397XyKkCKvNWO2pO1IvIMW6krozjSTbbn9vTLhaYHA
	 8Py6Lbj43FOjSEWl53nvSVFLurl2cUTazSyRYqQqMgqGPkhoHaYWSdRrVjZtKVfpRoNzt
	 A8eQLEHzoCUsBNrbLm5rHWxEiP/lWw87Kmx3s6kGOigW69OEJ/Jdg59Y8klQ7d7eTVmuX
	 YSN52YWgPDfJA2dxqHbeEfTzovMfnZ6LdEYfc3D5WOj/v8WpZCTIDtQPy1R9KH4y0IA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796653949;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=NouezZdCUWFW/b8GCNvbxi4+fyYwS24fnHW0PqGiH/Y=;
	b=y5CB7+WsNLHSfz2GQv53oFmKqWXx9REHl/FmtWkaO/ab7O1Ke/9uMekF2BxOFo/eBBTh
	 AAOAgcKe9jDI07M+9EnLamvNsnpOabLRLnEUnK2zzpjZJJXExh/RyTyR9l/ueIQjSeuZJ
	 nx10RPc9+4rMyMcHVD3NJxtxtYNgfTsGCneXaViqR0z7/aLiwsllwrIjjH4KLrVNiPTEq
	 +TXSXC6lkrCPTZaKxeGIEqump6WT5PawA9rC2KlfoE0jM8lHioVq1QxmfZce75YXeXzZo
	 QTvoJDrGMPCQDrOutI0dbbeM7D4avRLBsG2ApXOF3NLB2MamNHD/bfRjiN5xw2LVnXg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GvnDX7Vo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53201606A321
	for <linux-tegra@vger.kernel.org>; Mon,  7 Dec 2026 14:32:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53201606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GvnDX7Vo
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-170135e43c7so7988650c88.0
        for <linux-tegra@vger.kernel.org>; Mon, 07 Dec 2026 06:32:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796653948; cv=none;
        d=google.com; s=arc-20260327;
        b=l/cpL2mEn9G8urOc/911USN8wO91l2CxR6MLEoBN+u18ejRg4SAy7bOwBSI7Nx6Rpu
         qfWoC21Lv1njPNGi0I7iPDPNehVRuy+ovk4eT75teUmpk7juEh75SOLnZJaEEsWijVw2
         GflCoAlZNUVHXCWZhsw6NsuT+39qnpaxWT49kV/tiWKr6slP6EpJdAsQjRl3yTZeXGx7
         m+OPwL1P8VCDH99z2dVxPs42T9J7YvfhmYdWBsykTVqIYcGsrlky6fG0PxjpXqFmtBTn
         xaqCZZJhq6gDeLgAhWZTM3F55wWz06qNmLqCinY4MwH3w1z43oGprRQjiZ9kzq8iJmhQ
         PyTA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=NouezZdCUWFW/b8GCNvbxi4+fyYwS24fnHW0PqGiH/Y=;
        fh=9Lgz6EPNDLI5ADdyr3NeihTr5xBBLxJ+jwwoETigMM0=;
        b=kcEkI6p6SInN2KGdlb9DvkE8rA71aszBI5h9ijVygujSF0da/fE5dGqqTRePJb3MOC
         Ap56X9sgKrX6AdiDjGQsJUjyvzOmpoUfzmcb4ySoVdwRwYPAOUaYxNbGYSz1qvb5qbzm
         IA22WuY+GJr7IjnNjsvktsFZuBX52quxQsC/GUpxa0J2Mnn7lf+Etm6UtghUylghkKl1
         iuMbA1Sd2DRSIEzmqyiGnvRohZV16cqZwHWH2MQmx/HZd+lUBobVWK6xqKD3+en0HbBy
         ySvOKv8mcwJXQY/lJ126nyWIv/ZtHi+9E8ztMgYmAoddQ3qF8Ae0Jf1cqNLz5stQjagZ
         fe/w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796653948; x=1797258748; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NouezZdCUWFW/b8GCNvbxi4+fyYwS24fnHW0PqGiH/Y=;
        b=GvnDX7Vo2Ue7VuY7DI8URdYq+9YVgVZahInz/+cnXRnADWTPmWa4eCE5N8mAMZYl8+
         P6OGvNH+2iRjBiqM5kHrzr+E2EE3EdrxcijXqJpMe1qMtEOFUwIZShBnSbXPvfnwVSLb
         vPX3uigAOpTTRDnfeZJY0r20kmzqk4uY/rSVXWJTTsKmjisPk8ua4SVjMMWt36opUzsD
         E1PnOjhWScJkY+XZUFCLGTTS5/AiHvSAa3RGW0Poi+b0pG0xMoC4EFhU8TNMx1n6qQe4
         lfKNa3REB6n+IqvIfBo/Yu6vR4idbuwxEgJOi+FALWupOo4ooVZcKJSXSKTtxaADpHmn
         Htxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796653948; x=1797258748;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NouezZdCUWFW/b8GCNvbxi4+fyYwS24fnHW0PqGiH/Y=;
        b=S1rxDDP0jYgcv4hdeSrXp7gHrLjzIpunQIvB3tAm5Bk/ViKxfGbeFJ0SvIb9E+lbrz
         Akku2duYi2YoN1F20T7cDTahBcpKylKR1nwgM+pdz41g1lN0a6l3u5K0k3nt7l2MEwYN
         AXDhMgtnYPaI0TYGamImKHHhAFvCR4c1peiz1NGfcY3m05oH0sy5uRmwRs3EG9UU3UGy
         qW7k1cL/CCYIXU+XJnlMft8HXpyxHGAYECOWbaWdYCP+8zIKStXrC0TWS9Jesx7hc5as
         1CHSMUpsFAGACKyDmXFiZq6DOoveMOe3rzpbL5q63u1XpVtIeH1WoHWeLUgwIPVzI0pW
         Sp4w==
X-Forwarded-Encrypted: i=1; AL+hErHVqVR0EFktPVgGRHRqeLu5N/5B7riyGrDZgbsN8V/jy/pXq7EBAVguxlUZzYlGEm2MOnXYOQelLB98qQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z8onpZuIa40cXZfDuhT4zgibBrdBNFeup880SCWxyUr7SW+GHmn
	GSs0tLT9gSDf/1o118cKCXZKiY2joaSEUcFuag0lenMNGxC1w3qepO0Ib50PViB6fxvJXOshJJY
	xnL8ggFZSpzbsIC+ecr6PbTf1k7Vw2NqjWQ==
X-Gm-Gg: AZFdTZdPvYnXRvpaYihQqOwieQrSmibLz06oZnGSrg3gSgqqVyATycl4OxbkGWOSvoJ
	6B82qsTbx++GQMzSKVSUTgTR+vhflqIxLBuvs8pkoX8cLDWT2aYDQxfCiYnils5xEZFPM/xOya4
	izkDK9bWwZi2oFDEgJjpBMAVVIJ5iyyPFr2LaGRkBW6EagiEnFUKLO94t9sQTRfw6BhvFKsLvm9
	sgJ6J4XG+73nKHBs80XUVAYhT6/m20TaCEkwDY+dqVXFB1lvNO7GNk0tsoXj4iQqx+jIR+p2ozi
	ER9qKjA0cpcS+hsNaeHoNBLWmYWGb3GlQmeJa0l5eId/lI0TaHyNSM84DP1q0P1l+lHlPFQ6qjA
	/nAZ59Sd4fxJ5kZh+WZSFWKUPwEJ3TvzLtqBVunA8KeIULsP8NiAfiYL5F/0yU1mLDLnfD2MRQ/
	Tr4a8PkVg+kgcL+pYdRjiDUF8eRlWBBrPPWAqSU4Oo++t0m1PDYYI=
X-Received: by 2002:a05:701b:4518:10b0:1b5:a9e0:7f with SMTP id
 a92af1059eb24-1b5d70cc621mr9823549c88.6.1796653947901; Mon, 07 Dec 2026
 06:32:27 -0800 (PST)
X-Mailing-List: linux-tegra@vger.kernel.org
List-Id: <linux-tegra.vger.kernel.org>
List-Post: <mailto:linux-tegra@vger.kernel.org>
List-Help: <mailto:linux-tegra+help@vger.kernel.org>
List-Subscribe: <mailto:linux-tegra+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-tegra+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-tegra+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207-upstream-tegra-asoc-jack-v1-1-462865a0d2cb@tsv-stahl-riesa.de>
 <4fefe5a6-34b8-4842-b0a5-4c0bf081fd22@sirena.org.uk>
In-Reply-To: <4fefe5a6-34b8-4842-b0a5-4c0bf081fd22@sirena.org.uk>
From: Svyatoslav Ryhel <clamor95@gmail.com>
Date: Mon, 7 Dec 2026 16:32:16 +0200
X-Gm-Features: Aa3M54rNukAjTFlRKAcEeDcx_gO-m-RkVPsCwcXgtzpTocS9HE3620txrA3tn64
Message-ID: <CAPVz0n1tEw7kvueeuQR8tjN2w33cxO8L9BHqjZ9LghHVBeDMRQ@mail.gmail.com>
Subject: Re: [PATCH] ASoC: tegra: Don't report jack events to a freed jack
To: Mark Brown <broonie@kernel.org>
Cc: admin@tsv-stahl-riesa.de, Liam Girdwood <lgirdwood@gmail.com>, 
	Ion Agorria <ion@agorria.com>, Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
	Thierry Reding <thierry.reding@kernel.org>, Jonathan Hunter <jonathanh@nvidia.com>, 
	Dmitry Osipenko <digetx@gmail.com>, Sheetal <sheetal@nvidia.com>, linux-sound@vger.kernel.org, 
	linux-tegra@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

=D0=BF=D0=BD, 7 =D0=B3=D1=80=D1=83=D0=B4. 2026=E2=80=AF=D1=80. =D0=BE 15:07=
 Mark Brown <broonie@kernel.org> =D0=BF=D0=B8=D1=88=D0=B5:
>
> On Mon, Dec 07, 2026 at 12:17:18AM +0100, Patrick Fischer via B4 Relay wr=
ote:
> > From: Patrick Fischer <admin@tsv-stahl-riesa.de>
> >
> > Unbinding the codec driver while the Tegra sound card is registered
> > frees the card and its struct snd_jack, but the jack detection GPIOs
> > keep reporting to it: snd_soc_jack_add_gpios() ties the GPIO, its IRQ
> > and its delayed work to the platform device of the machine driver,
> > which stays bound. On a Tegra Note 7 (Tegra114, RT5639) with a v7.3
> > based kernel and slub_debug=3DFZP, unbinding the codec and then togglin=
g
> > the detection GPIO gives
>
> This doesn't apply against current code, please check and resend.

It conflicts with my ASoC machine patches you have applied earlier. No
worries, we will sync, adjust everything and send followup. Thank you,
and sorry for inconvenience.
