Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.133
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796350252;
	b=Cdbu8dfFWwbJfOkoaidy95+cjEaCeaN89MhEIF4uo1smoovEhsdZIatDBa4ljThM+7q1
	 Wz0DtRMXSFPRqOFgOD/OkBErHZKHn9umGNgQi0/5r4FObnXJGlw51B1qQzGePDj08s4dH
	 pJYDkuOFvGqBoOUYU9sAzOfKXjuvqdlnl6QeZ63xqFvVcjg7gd4LMoG/bK2fvp9OFGkys
	 Vj9b7mqsri0T2NOPWS8azsslBh67Uhl6hoaIgyTvrn9Zon4E6soU7I6UdfTOyozUGBbBk
	 4xFnbuuApRQHiZfGNfxNyWfAYCBCSJ8tOF7BI1dgZCi0xMrpx+edDqfkK+3uSm51Etg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796350252;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=DCmWmWK38Dxek6Qm5UhUgLWfOk/8dbusoLicCHK7fBs=;
	b=pmxlq5j8GYzUtQW/e4dxbCbE34KoOG0I1g2qRlRbEPHO15E1dvBr6hECE8ITv9RRDkg1
	 XRomqiBgS/3QTMQ1ONHngj+Ye7XRZq8IQNrcFggghWy6LHCP6P6aXtJLm0qiqbQCY1LB+
	 kHxnLquyR1Zy1px+2LZooRrxPLm/XwYNwPavP8AZq4DbfkExvlEcf6LzysmfvcLC0QaP6
	 K7TCTPwQDolo2kL6eO2F9QutEZSQIVLC9/ySHa8qBjTB4OTt6Z8D7UkyighkqV0uFloKl
	 eMlXfqoH++JT6K7D4KUOOuxBB3br6QzfhbiCL2/JFlv9WoC22TkpuDYYxH0PkHsegoA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GABiQTpG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.133
Received: from mail-oo2-f5.google.com (mail-oo2-f5.google.com [74.125.231.133])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBE0F606A32C
	for <linux-tegra@vger.kernel.org>; Fri,  4 Dec 2026 02:10:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBE0F606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GABiQTpG
Received: by mail-oo2-f5.google.com with SMTP id 006d021491bc7-7033e26cb19so123668eaf.0
        for <linux-tegra@vger.kernel.org>; Thu, 03 Dec 2026 18:10:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796350250; cv=none;
        d=google.com; s=arc-20260327;
        b=Ts0IexC/6yfOjVyHuXdmPEwDfpcWehXVD7uMMDq1rUibCPUOj2J9iSKJMW6H4Fxxy0
         J1lYQGSOeHfAjokwKG+CoBh9ge6vZgcYCq89tP2frXH2KxOPLC7cUJ/HEiqPoteE4q7K
         /70Vqk2tJB49Dz+B7g18IKadgRsrkyDa5x8X1GaQbHbR8HOnaL9Ffyd49aR7WAft+ceV
         S1D5ZZc4UKFbel0Tj+2zcGgl2HZ4w+mFsAyAsWn91Wzuxg3sY3LKberBeqL+F1gdGiN/
         Fpix65VwTgFkauc55RUimggopBVXFKUQVg+e64nUxw5FCJYCyYwK2Tms7YuUuIjO3jTZ
         1woQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=DCmWmWK38Dxek6Qm5UhUgLWfOk/8dbusoLicCHK7fBs=;
        fh=fauXjkY6aIa+CWiul1/5JU7XVy0VGyaQW41sogNnQhI=;
        b=fcpMT1ViQZcW3ihZXq6HYTxiU9m2xklo3yPRUc2fjix6U4LiHUA2A2XJKnke47K++i
         a977CMGNclZGh6fOgdKtoO+XthhuTYtWI/eow7HSpyhW18jF2XH0OE5koZxpz0PwbNhT
         PnSrBViQVsmqMGI3xyb+BgphiIw0jq4QSKU3fn+icZgj197sEVMltrxHhgRWsAyph+lv
         qq4kU35Kuv5fQ1npozeVriPILE3pFM/P6Mzn5tw4RaqCJwQHeTntxtgkG6d22b4KcrjD
         IbTyg/+M++SEIXJ15MBtBi5wE7N2+hSPVQq/H8/LGem8V3JTFwzmzxXybiO+LWu707RZ
         Rzag==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796350250; x=1796955050; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DCmWmWK38Dxek6Qm5UhUgLWfOk/8dbusoLicCHK7fBs=;
        b=GABiQTpGlxbZBwlr6wrUTnX566UHrlyzAr5HR58/Q0ivIpDofp6pk0Aoi+DrVqgHSZ
         APZNcQ+G7vhcpM/+Af0FjD/NbEmJcmWaSFMdxg1bcmLrMjSmIz76hDHk4M7CEVH+Y1If
         vows/0mdPZgKoJO90bcBlHJ77pxIT7cS6Jkxq3qfWdcOcT0UjMX5JDO12u7hgrzKEece
         r7e4stSixq3BfAqKL8OMAkVNslPsufEgDXaznXPQ0s7zv8kubBCiJOodgcwQVrL+G57R
         wKNAPbyA5ZqVJyBdpAGOqbGdURj5Nps/yWsi4eQKwMPl1SmIwnWg66WBs+8dzvYrJoNa
         6OIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796350250; x=1796955050;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=DCmWmWK38Dxek6Qm5UhUgLWfOk/8dbusoLicCHK7fBs=;
        b=G9HAGhNv25R2hevwzwPD77V3Z71emJLaRc0I5RGBcgCj5+1oSvBxK0NBuRA7YOVygH
         nJ5tHsYoheY7WBtqGQzZD7SNrvmz8+6ni3fGV/K8o5gLmPLXQmdIlJkqbp1fzIXV+Toz
         Bzn4WywsXcyAFYu3X3UVmt2mh6zaKV23qccS5VcyV3sHFEiRJj4pF4daxxRmstu7VZ6o
         Eskd041gq8tUbGK9whwLZ2GDBHA40skcUcBje48kTRzOWTWL65dz2/DC6gO/u3Wdlh8P
         Wsg/E2sKo7epf/EUjfoD/HDNjtSRYYL/KvOjHnpdEbsWtVfEmfUrauhrwtGngtcTi6Y1
         Enyw==
X-Forwarded-Encrypted: i=1; AL+hErEYjj86pKubCTx158ADRHSJLhxowvNdYJCsC88N0IQXXANahUg2gs3ldkAbOcqrpm4fKZQAn91VwoHnUg==@vger.kernel.org
X-Gm-Message-State: APuU4Z/Itc78uFi2UUYr+eHfEr4wFwVFEWkPfZZotXTHn06D1K0URoaa
	8QuLOT0J/HuqCA/S4g6s98FO2vCJOYPqMZSA5DGgLeIWKRLz9rT1t/+eXKQkL7TCzDvWK7S/ZGi
	V1hmF3dIf8O2I67CzP/ya4MketaGww4U2EpXOwPc=
X-Gm-Gg: AZFdTZf5zhkYfLtlanL4FGDsmqhiEMPu5udpcEe0a5BslwYCi+UOhX07fpUCHyNQn+x
	GAm/U5Wa6oRZU7arL4+zBxu+92pkVdZafl8pjUrat49zg0p/LAEBrgi8AEyLRrqTrXN4x13dloS
	STHH1os0VzvkZCfrzK8/ATlKewwAbvBwIUh56iYpz2xuFW2UNJJQuJb/4mUu55ndy5ty7tt65ip
	stEn0jbIjtbcIP0UzdPbqbhtKKxpxSVV9qRUmiLg/LWvwkZBEm67aUyVe5W9XX7ADhKX3cfHXvt
	eodmh11JfvmOpCBip5yK7Hegs4IgT0At9LVVva+QFrM92VXX+/Ia4nFzoOtKSs90cGc6Hm5mLdZ
	n1bR2FBXYsJqkG+seNasqhNQ9KoZehXIV5erW7qFWl9KSZpRpseu4y49EuR4AcgeFoUaxZyvIkG
	km8f6tQQHTknu3emp+7XsFuYfznBz1lTmgrNGtlz5YQ+LevTiLTwwC
X-Received: by 2002:a05:6820:616:b0:71a:f498:3054 with SMTP id
 006d021491bc7-71bf206fabfmr510440eaf.21.1796350250756; Thu, 03 Dec 2026
 18:10:50 -0800 (PST)
X-Mailing-List: linux-tegra@vger.kernel.org
List-Id: <linux-tegra.vger.kernel.org>
List-Post: <mailto:linux-tegra@vger.kernel.org>
List-Help: <mailto:linux-tegra+help@vger.kernel.org>
List-Subscribe: <mailto:linux-tegra+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-tegra+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-tegra+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261113231327.22109-1-dennylin0707@gmail.com>
In-Reply-To: <20261113231327.22109-1-dennylin0707@gmail.com>
From: Hungyu Lin <dennylin0707@gmail.com>
Date: Thu, 3 Dec 2026 18:10:39 -0800
X-Gm-Features: Aa3M54rsv6T4_KVek_Yev5yp9L51pqZ_WiVGUridpc5wdm5AZRnIBFmqF8ELJNM
Message-ID: <CAGEkeHdX81tsXEa3_N3Sy3A9tn2Xz4KzFBQy3az-1WpLcVgoTg@mail.gmail.com>
Subject: Re: [PATCH] rtc: nvidia-vrs10: Disable IRQ wake when resume fails
To: Shubhi Garg <shgarg@nvidia.com>, Alexandre Belloni <alexandre.belloni@bootlin.com>
Cc: linux-rtc@vger.kernel.org, linux-tegra@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

Gentle ping on this patch. Please let me know if anything needs to change.

Thanks,
Hungyu
