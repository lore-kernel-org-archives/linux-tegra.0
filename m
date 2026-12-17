Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797492286;
	b=F/IWOkUsHkZw/xVw6uTZNtiAgNLvxh90ElQZRbYgulQzI1HEmTn52Kie1LWFrKCGPEGo
	 aTKj+mczU0uC3LKrxYb9wccx0piWkmPsIkGt/CaCQ51ghvVdNQGjSZXfMm3OMRr8SQ2O7
	 TrgYG8mPPMzyEB4CIpv19CB3bG0lQZzFvIaDXheTwBqw1rqTgDQ0SFP6Tu2yb2hNxtoJh
	 4F+7xDa9zEeB4Mrr9VtOCqdpWBJcCfYAyywA/nEhRA/IXS3mxoPohBnMn0z62GLghPtPs
	 xEGjtINUbyImaeE+IZSzA2c0nq6+MAIfned3A0dle9ooCYs4J+Gbz4B69v1xUg7fFDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797492286;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=76HMrYcrZpAfV5Jw8nKTyqxv1iwIqc+6mH9hfuwExYA=;
	b=WO4ppJmhN/lJ2N40BdrPmKFEpP1NrVS/bl5WFuhya3Nm19GNbpONhipu4AXN6+Vu5DTD
	 9qniejwh14su3N8wF75NleVsCzL0JzOCCKr0vUsTSoUj/CGRsvidCnd3nOEeaN978zNA3
	 5xTvMhBEDveX4hZYhgEg1dFhm0X3Po/esBebImX0u4wdJoNh2eJLptkb9nwoKTSUge/yV
	 If20h4wtakB/jDulBGrN5byS/eW4jxSWDAtGGMW09NPDK+NHzo8zytsstEhXIp9p938tb
	 5Bi6Hxwye1U+i03Vf9dPfawjPe1NwcardP+rWdpdC/TqgtavIqmPGJueyRDVc5z7Amg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=u11bxzvH;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF977606A329
	for <linux-tegra@vger.kernel.org>; Thu, 17 Dec 2026 07:24:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF977606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=u11bxzvH
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f0464dd6b6so2738535ad.1
        for <linux-tegra@vger.kernel.org>; Wed, 16 Dec 2026 23:24:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797492285; x=1798097085; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=76HMrYcrZpAfV5Jw8nKTyqxv1iwIqc+6mH9hfuwExYA=;
        b=u11bxzvH0qkAEQSv9FrNfYytkPddu/KnwnAoMidFI9wkW8Pg9SmcTIdM2Y8TI6wfCE
         aCk6Qn+6B3R5K8NfIczrddRAcrSRMtKgkjn7keLSxrQcdjFPrJsiPPZElbHegTVFJ6wc
         Sj6YIJmPZGf1SaK4KfNnZq8uLP7ng3/0eeL68KYzRex/Sq/WZqSRVpkcBmiOQ0ediZqM
         TVnkt5aXgODnajsPOBNxNq87WH/UKlZwrkqgG6pNG2mvdXQEfVpcyowJN7jdITEBkCQ8
         gZTszDW1U/ZtWI18P3sk4V130sMT2VThmdCuG7+B3/7Wqj0kzm3qnhx/f0JSEqj4gobU
         MyzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797492285; x=1798097085;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=76HMrYcrZpAfV5Jw8nKTyqxv1iwIqc+6mH9hfuwExYA=;
        b=C50zlktXYAxeWTpSPx3fX958cVFlQr65skzkIA3YMq2en5fTTeUKXXTDeQU/6IihK+
         JtToEfvuiaxkuNXY1+i1qAVWSZwZkRlHMcnYTMaV8rYGhdP2QUKNOc0u4lgEz8Zd7CNG
         eeG0+Hn9L5OMKCimmC+/7rc3p8DaPe9OoP+6oh40X7P+cCMh7kHID0Wkny28hAYjGELS
         EIfyAC7Ih86/mEsMcXLUzR+GyiCe4SRzizfa602EVUWvff7JxAclawR1E0XryX2Zk9Xg
         hqH8iXJTjOmmvDq7YEwe+Eqj6TqF8AJfxekZ4KtMAahiDQNv9nlfy5WiLmB3h2rSKYps
         /IIg==
X-Forwarded-Encrypted: i=1; AL+hErHuOkGy7gyi8g5QZ3y/v092lsDXqr5BaW/QQ7R5HCUTczMKXgose7OAc02CkVhNu7hO4neZnFhFPYQj0Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uGCfBPKfusWhmTHyRQfan1DCHc/NRUbb6wJLmP1Snzy2YZIJhJA
	7QdBIdM7gZgHPTKtqeo4bZY35Yz1rWn5ilvYGi/slxoKovm1xwFeAHwjJfspxbU7yWQ=
X-Gm-Gg: AZFdTZe/xq4yxU8xH4IpepU+pKScIelwkATDc128ObOKP3NVd+BaBLvq9Nz+48d2cag
	xYKU8gKCqTjoBG8FvaO8t6Gh+HXhTKTZgkui3AM5VEbk7WoKJvtprZVWgKmmGGKnb+Ga+9haW+/
	j1e63xisFPvrTQuMZT4LmzSBM1Q4Nb06iBExDi7txR+y1e+mmELtGIVH2Vdp8pmj4BqmfLYpFAO
	IeahHJX0Yef5UypFUTiPcr8oWmukI5x3B5azAnyomy1gx073lVNrWZHMTz1DL1Wy4l7Rsuoclcr
	Q6uNr60KiXD2S2WcI57xJl+86iKENFogJAYpbZ11POuUsfBjVeXqX+d449gJEXVYFtvxyVpJNzl
	Ui2KYbFiUxYZUy6eSEbmpcfkGYxQ3ACDA9wzVvDtGR2CKWFUtR9wSOrMdQRg8Fq4aBLBU2ZSode
	JXziH8kaKkqfUSPB+Hospoqo7Rfwd41yzxnSyt7v7k5kpCuUBRUSb+KDsKF+ctr/52/XIF5i5yc
	Lw7weXQPlE32PwIdfYYjgUCa8djAGOiyywkg8KCz8cJ7W4t4IqZc9KMVBdkIjo0mgkJR2uQQNoK
	gSKNdcTpHAdFf5k9Vu33L6hSifVVyOUOryuDCysxfGKGNF5Fses=
X-Received: by 2002:a17:903:26cb:b0:2f1:af0a:5b94 with SMTP id d9443c01a7336-2f548feee6bmr10393915ad.22.1797492284728;
        Wed, 16 Dec 2026 23:24:44 -0800 (PST)
Received: from localhost ([122.172.83.31])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a563b0sm65279115ad.29.2026.12.16.23.24.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 23:24:43 -0800 (PST)
Date: Thu, 17 Dec 2026 12:54:41 +0530
From: Viresh Kumar <viresh.kumar@linaro.org>
To: Thierry Reding <thierry.reding@kernel.org>,
	Minwoo Choi <binast.c@proton.me>,
	Aaron Kling <webgeek1234@gmail.com>,
	Sumit Gupta <sumitg@nvidia.com>
Cc: "Rafael J. Wysocki" <rafael@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>,
	"linux-pm@vger.kernel.org" <linux-pm@vger.kernel.org>,
	"linux-tegra@vger.kernel.org" <linux-tegra@vger.kernel.org>
Subject: Re: [PATCH] cpufreq: tegra: Free policy-owned OPP frequency tables
Message-ID: <ayOOOVJ9QukUbunf@vireshk-B250M-D3H>
References: <gFOvpFb-l8qTvZqmVUkPX6lsRWmY5Lr8g0ioVe3IMK1wP4zIysTd1tCeg-wMdrVLZmHsRHWjj6pBNZ2T1zCBTwiDHP1BEl2tfq-b2-KkemA=@proton.me>
X-Mailing-List: linux-tegra@vger.kernel.org
List-Id: <linux-tegra.vger.kernel.org>
List-Post: <mailto:linux-tegra@vger.kernel.org>
List-Help: <mailto:linux-tegra+help@vger.kernel.org>
List-Subscribe: <mailto:linux-tegra+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-tegra+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-tegra+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <gFOvpFb-l8qTvZqmVUkPX6lsRWmY5Lr8g0ioVe3IMK1wP4zIysTd1tCeg-wMdrVLZmHsRHWjj6pBNZ2T1zCBTwiDHP1BEl2tfq-b2-KkemA=@proton.me>

On 16-12-26, 14:07, Minwoo Choi wrote:
> Tegra186 and Tegra194 allocate a frequency table for the optional OPP and
> interconnect path. Policy exit leaves it allocated, while the alternative
> BPMP LUT belongs to the platform device.
> 
> Free only the policy-owned table on exit. Add the missing Tegra186 exit
> hook and release its static OPP table there. Also unwind the OPP table and
> any allocated frequency table when setup fails, and reject a LUT with no
> matching OPP entries.
> 
> An ARM64 QEMU KUnit test called the exit paths with synthetic policies.
> Tegra186 had no exit callback and Tegra194 freed no dynamic table before
> this change. Both now release policy-owned tables without freeing the
> BPMP-owned LUT. Actual Tegra BPMP hardware was not tested.
> 
> OpenAI Codex assisted with source analysis, code and commit-message
> drafting, and KUnit test preparation. KUnit was run in QEMU.
> 
> Fixes: 85976d3774be ("cpufreq: tegra186: add OPP support and set bandwidth")
> Fixes: f41e1442ac5b ("cpufreq: tegra194: add OPP support and set bandwidth")
> 
> Signed-off-by: Minwoo Choi <binast.c@proton.me>
> ---
>  drivers/cpufreq/tegra186-cpufreq.c | 35 ++++++++++++++++++++++++++----
>  drivers/cpufreq/tegra194-cpufreq.c | 26 ++++++++++++++++++----
>  2 files changed, 53 insertions(+), 8 deletions(-)

I would wait for someone from Nvidia review this patch. Thanks.

-- 
viresh
