Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796462236;
	b=vSCfxVYZPD3ewdsRo3/rWil5A6MZLT8mA7TaKlSV3+Kn8FeQbgnEFDDNJP+PwIt6josq
	 yRz3yHFHa/qAckPLumXWMMX7xYRGkK4itv/28a4StbkYeTKkL5a0Qb+FNULi8VZK8Ahae
	 6CqvVvbvQxmR4FFpyRTsrFJMh5cCVaNjPmtJQL9hzXNpcaZLxJjeBcrELqspY8+nrAd0l
	 kaMmZqOHEujRUxrpEXTX+XXJXmiVgNyt40ED1TkCyPVXjcsqPQEYn+L3wZpeqsjV5kSrc
	 vkC/BzvlsFxG2sUgbBv1IDOH6wuXaItLJ5dFyNSWKSylq/SVUgqIgocJxwzfeQ9aw9A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796462236;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=WT9rTrIp7A5FegvYILv7u6I6NFPV7lNxB2qeUBu2DOg=;
	b=cMlQhS2Mvyyw3IoJP63A5IXccpuld0W+pPzZfab/No7oSkP/qqJxRCxRSxw1YtfwbCRX
	 3Hqd32l52CPsxgxPefGfNfpSym9Z7JeQ4iPROx3zcyHaiVKUhg2syrLzrP/LWaMTon3IE
	 aVwoDY5X17mOp1PCDC5+RtXoyFP7KN51piYVwtF4JxVrsogy7FrHj9bjMBJI1iFvT4f95
	 x3tmpiciIpetQRREDEXqr4sxP3qmdN5La1sR1+y56OYn8BSEuTeb8K98Hz+B6N7mZsCUM
	 YGxk4Q1zb6qjxeMNzdB3oXslKddI/e0W0kqd/aHj9NBPQJuUHBw+Ot2k9IDBP/DWsqg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rF2SxJte;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D526F606A32F
	for <linux-tegra@vger.kernel.org>; Sat,  5 Dec 2026 09:17:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D526F606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rF2SxJte
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8d9a1df134eso722626b3a.2
        for <linux-tegra@vger.kernel.org>; Sat, 05 Dec 2026 01:17:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796462235; cv=none;
        d=google.com; s=arc-20260327;
        b=F6F40+CgEru1VH1Ae3DmAP06y1P0BaH1CdUHqJKxEMqzX8hn34Pquk1jn5wq1AKliT
         eyCXhviLflzNOue1mXEbBCSjggTCTVGKlvST8WL7skDymc1LRKYgtppYgrGa9vZ4P4Ag
         H0znMiOMr7BK0XDzjCfZdPrBlgUQz3y/q4Hr0jM22htqjYRHKk79ncVmfrUlQumAlcZn
         iVQYT41rbaD4Rve9EllnD+7l3Smyn7GLeS3+FdhKZXkfCmM4tQeL6a5mtIHDDaXC50OC
         NvVQWE7k5R05ow43lTMXd07Wca76m/AAZ+voJ/3iPDzrfoGKnosp1nZI/dm6wgXstNwd
         wXKw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=WT9rTrIp7A5FegvYILv7u6I6NFPV7lNxB2qeUBu2DOg=;
        fh=6tk8outWYhbCjG99JI7Hn1mPbbQ2wN+80hbgzY5YrM0=;
        b=fvJFWONgBGkiVRDi+cHZfwewBrHoVSw84KF2RfRhAXF5blSajbBElKBY0/ONhko6/I
         AZ16IlCVBoImY7+YXEPQGw6eVmXE4EWetZPKtUqwIlElutf0/euAQPE5A15iMXdPJ7vg
         J8SnDTtGYmqyUR63ejWpWgAjQXtX6ao+Z/HdN6mMaINd6mu/qm8PHujJmQGn3gtMAWQ5
         ffghl9hbsIgPMQVXDBhgGHJjFiJWIHhQOvf1wwRFs6l6GPS3ernUgTucP86+hs+H0nxC
         1NZkKQXRSLCZ/tHrTg9FrhYbU5aW4sZoWIyE/uspS3h4+6S50u5IVz6C6ISNq5+tJx82
         FPug==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796462235; x=1797067035; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WT9rTrIp7A5FegvYILv7u6I6NFPV7lNxB2qeUBu2DOg=;
        b=rF2SxJte3jyyh8VpKmZYmjtOzTEO1W8VX11hKBjWPHbYl23OSBUEqP04BPbezAzcQY
         or1MoKpieolS80PS2aTm3qqclKU0+oeVHuh507qUU5IKKEWLmmGM2djiX2Dheq2r5cno
         l7k8cnH+axMQtQbt4jFp7lwaxmxuQJ2TIJhQTdmFYjxYgcWLNTpNBXH+a68VvVBpVOQl
         ofk709BYYbfWvufsX8aw2gKavOokZ5g5XSLT0MTocu0+9VNvjhxSVAibVR9NcKG6N+K+
         i9of+ivUJ5xh3ZhyDvUR89YXIP4Bs/aNGKfjPn+fUhUep8KQ5pD8cRUNbscwUcJv2UOo
         ltqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796462235; x=1797067035;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=WT9rTrIp7A5FegvYILv7u6I6NFPV7lNxB2qeUBu2DOg=;
        b=Cbi5Lh6Nk+kh3U3HdCdXwQHl8FT0EQiUv3+8956pEJuQxUQrhb47UoKVelw1sNEO8d
         L5mxcnotHBRXXNLuUSJ/wPyJDoVkw7Bo4ByVfJdTYAAfGr0fnZoWa+uGsnqj6+efld77
         gRuBkv2/MTW0R3DNGV+uTf2f/uJTJmVZPjwV/sPtST1J0NUfgcT6UYMKqs5FZu7oIjsz
         3tzRVdkHXubYGp5S/scfvIMMqvTheYs6cHJjblhUdFmTZa9j8vjXNi7Uvp/d7K0wX0Ya
         fKUManTvKsiKLqBsIEV7A1tcqrTLNU4boNQbWsDa/fvPMZz4GO00QKAvEuYfYsWl0C/o
         9LPw==
X-Forwarded-Encrypted: i=1; AL+hErFNfyPFgROXzbT2gpS/lBo4qzqznB5My53Hsj1B5O8WpUl1Es5jcMlq/8cvhurn0EFLbNiQ6ZoCU2PTPw==@vger.kernel.org
X-Gm-Message-State: APuU4Z9HXevPgcFgCrJSSe6gbfSmNEAcmw2jFxqoHTjJjBGg75gODlA3
	AhDjG8r2IjMLLzErH8j02owjqtm97Pft7kXNYl7DIM3iCu4z8yKkXrsM9SdWzn+xYlJUNhRFYJw
	awWThD6rJ+TvRbiBb3Sa36iDyChUt5rk=
X-Gm-Gg: AZFdTZfQ6gkYjgrIytfnjacj15gQjUmopFsRhj6oWlqqEPrNx00G+lixsWtDt8z3s4V
	LufYv2Q9Yv9+4xEuaULMl8DryDK3wiUF/dhh7V3SXjK9BVzpfG/I6/KmP6a9UV6NV4GjnfjNcyv
	Cjnrwi/MWD8AUKRT2KOd8VYfFMsj8NJ/T5wxV03jJUYr35svL82Eg6DC0i96aduGOC1Q/wlb29N
	y6aC2RH0fNO9g0NbrgwYmXY4uoTvKgmLB2DW/qFNZ9q4mN1DmwmVUJOddEsxuWGXYic00tIxdcP
	NAE8LzHzLPagzmGKbTkebbsph9i0FNTi8+8wreLlr4h9KuK2+v4ex0Fv0HHxWHHBP1ApOoY7Tqo
	AQXNit73gAKOo6R6c7+DGUa2vF2jqReJcEcA7iEgKxSyJOYfX8kvpmbgutQ6eUEm/F/5sqHlIvr
	SIM2gf8qK2T95yckIbJrUbUZBovYDag8aoD4VovDwObDozI1yRtQg=
X-Received: by 2002:a05:6a00:2392:b0:89f:c441:580a with SMTP id
 d2e1a72fcca58-8de2e3dfaa4mr3564141b3a.36.1796462235195; Sat, 05 Dec 2026
 01:17:15 -0800 (PST)
X-Mailing-List: linux-tegra@vger.kernel.org
List-Id: <linux-tegra.vger.kernel.org>
List-Post: <mailto:linux-tegra@vger.kernel.org>
List-Help: <mailto:linux-tegra+help@vger.kernel.org>
List-Subscribe: <mailto:linux-tegra+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-tegra+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-tegra+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204112220.63695-1-phucduc.bui@gmail.com> <20261204112220.63695-2-phucduc.bui@gmail.com>
 <axKwzFUq_OFmx7L8@orome>
In-Reply-To: <axKwzFUq_OFmx7L8@orome>
From: Bui Duc Phuc <phucduc.bui@gmail.com>
Date: Sat, 5 Dec 2026 16:17:04 +0700
X-Gm-Features: Aa3M54qCO2oZSHK9riKGCW3OmMt7_RXw9SoCkUcZ5S0yGDHyOIJCKO8gANNqbTA
Message-ID: <CAABR9nE+OwRaRgq7-jyR4ecfFR+1z35OQfm0yfBQb3X4u2-Y9w@mail.gmail.com>
Subject: Re: [PATCH 01/11] ASoC: tegra: asrc: Use devm_pm_runtime_enable()
To: Thierry Reding <thierry.reding@kernel.org>
Cc: Mark Brown <broonie@kernel.org>, Jonathan Hunter <jonathanh@nvidia.com>, 
	Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
	Sheetal <sheetal@nvidia.com>, Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>, 
	Takashi Sakamoto <o-takashi@sakamocchi.jp>, Kees Cook <kees+treewide@kernel.org>, 
	u.kleine-koenig@baylibre.com, Danilo Krummrich <dakr@kernel.org>, 
	Rosen Penev <rosenp@gmail.com>, Piyush Patle <piyushpatle228@gmail.com>, 
	Chen Ni <nichen@iscas.ac.cn>, HyeongJun An <sammiee5311@gmail.com>, 
	Anupama Kunkulagunta <akunkulagunt@nvidia.com>, Peter Ujfalusi <peter.ujfalusi@linux.intel.com>, 
	Bjorn Helgaas <bhelgaas@google.com>, linux-tegra@vger.kernel.org, 
	linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Thierry,

Thank you for your review.

>
> Is there a specific reason why devm_pm_runtime_enable() was moved before
> the devm_snd_soc_register_component(). It doesn't sound like it makes
> much of a difference, and it may actually be better this way because it
> avoids registering the component and having to unregister it if
> devm_pm_runtime_enable() failed, but it'd be better to document that
> change.
>

Yes, it was intentional, sorry for not documenting it.
The ordering varies between drivers, but enabling runtime PM before
registering the component is the pattern I've seen most commonly, and as
you pointed out, it also avoids registering the component only to
unregister it again if devm_pm_runtime_enable() fails.

> Other than that, this series honestly could've been a single patch. None
> of the above are really worth a new revision, though.
>

Noted on the single patch, thanks!

Best regards,
Phuc
