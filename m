Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796307066;
	b=ymdGqD9CHZDIgujdtyqGazE4F1ylBGfbifq9hu5BPLNG1BYmTOj3CqffWqFW+fvnfW5v
	 r1BQl3UPTarV2kzvIq0eMcmhfTARiBYT6GeZNCn0QTumvbY5ZfJ7ASzxvcdSkaLdGiZUs
	 Eg6duJH8nkR0ia/mBEdcxGiaW/a8Vi2MxlgArR0T5BuHlk40x3dbbZVtb8zs2yeTRhJwT
	 tWOh70X9qHPCLmBsv0/EQsWQH4NYf79u5BfT8/1c8s8Q60v2HWV9ZAFDDTi+NCnDhXu3b
	 8nzJBuY/39afFwz0rn7R36S0KIZSgdpvzRC7L0oZ26I3ESdSysKiWkvx3dUF4O5/iBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796307066;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=JCPvKvfFS5yiRE9H03v8K3zI4lQm3t1hXTLAeRlIgUs=;
	b=PIH8k+AM/Stbm9t5XxI+4MLDUS9GpHvcVls4WbQupVgVAHd/b+EudlrcNDDylieli7ty
	 L3D7RHub9mLxI8sGXvd4vEG5jjxN6BbUoILN/E4RtKvSfRrax5+aaA2MuJRtbBL8iYK/g
	 kt7cY1NhGi2CPHsQryZ50K+RI1fzNsiff7NvOMjtb77ouolgk4VwSekXD5DO1wT+n3s9s
	 oPLEHq7KUryHU7L3uQbBycaz1KdtMm7pikFyvGpje2TKk4XV1iKm1P6Su+YvRVQ3VENJP
	 oDpyph4/EadPqNvqmQWWkSfhDDtQBVPHTv30pHtjChWc0p1gUjmsTbt0YVq88poGRXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MYRCbsAV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63F9D606A333
	for <linux-tegra@vger.kernel.org>; Thu,  3 Dec 2026 14:11:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MYRCbsAV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 05F291F00919
	for <linux-tegra@vger.kernel.org>; Thu,  3 Dec 2026 14:11:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796307066;
	bh=JCPvKvfFS5yiRE9H03v8K3zI4lQm3t1hXTLAeRlIgUs=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=MYRCbsAVZlzwrqqjv072WzzVNjVRCAWoLoyWV7lXSawkhvoVvqAL912xDDVKGZFoL
	 OZhc8oqmmw+A9zCczHP0rmHQtNcncZS7bWKMz+MQ5Y4D+dbPqBxpLDZB3l7emclaGq
	 pErBaqHf02p0C6tfSx74YKIrrKZC6n9w1XEcab43HvzKjV7+NoSzbEyqlJ99IN3yVi
	 EpTx0xUT9Q6XhznM4a20b+iF46GDsbhI6ErulhLugF0fnbhYS+6orLaEbRVBm+NfMO
	 VLZ15pEiaB5z9GlQorV8g6yQyPmHTsu/pnjpTwpj8z5TpVfAQfSl6lybaM/IjMuKQs
	 m55q8ombV2Jog==
Received: by mail-lj1-f179.google.com with SMTP id 38308e7fff4ca-3ada7d53082so11332421fa.0
        for <linux-tegra@vger.kernel.org>; Thu, 03 Dec 2026 06:11:05 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHxnlhwarTkycMjzbEAcH3Yq4Q2LGcnYnzvoxQ2fInhBs9pmMyeIgdAtSHCTY5BqlngTnRbPHMi9HlfYA==@vger.kernel.org
X-Gm-Message-State: APuU4Z8NkX6mv+AE983m2Kl1iGvoH/f/wgi7vI4vXHpdmkK5XK18MBcx
	KcTDyoKyYHsRu+9CeuuUqDaMONstEgz/EgsZuHFfsB4uwWCr7jc8GHcFXQD1aPxwFLy/3eRKFg1
	6nLEmmcIb14Iv0DkTK+B0pdgfj836/vo=
X-Received: by 2002:a05:651c:1552:b0:3ae:25c8:dce3 with SMTP id
 38308e7fff4ca-3aff0838b69mr6801931fa.0.1796307064794; Thu, 03 Dec 2026
 06:11:04 -0800 (PST)
X-Mailing-List: linux-tegra@vger.kernel.org
List-Id: <linux-tegra.vger.kernel.org>
List-Post: <mailto:linux-tegra@vger.kernel.org>
List-Help: <mailto:linux-tegra+help@vger.kernel.org>
List-Subscribe: <mailto:linux-tegra+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-tegra+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-tegra+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125222549.1447825-1-elkin@google.com>
In-Reply-To: <20261125222549.1447825-1-elkin@google.com>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 3 Dec 2026 15:10:53 +0100
X-Gmail-Original-Message-ID: <CAD++jLnFx-_zyp+GbsaLVcbyR_4CzthEbsWvYwFoExrhRo7b6w@mail.gmail.com>
X-Gm-Features: Aa3M54p9dCik1nisF84IXkUdDYe8veIxSimk2G4MavkTrU0Ss95damHiBAqqPvE
Message-ID: <CAD++jLnFx-_zyp+GbsaLVcbyR_4CzthEbsWvYwFoExrhRo7b6w@mail.gmail.com>
Subject: Re: [PATCH 0/2] pinctrl: tegra: fix Tegra186 AON bank index and add
 bank bounds checks
To: Elkin Cruz <elkin@google.com>
Cc: Thierry Reding <thierry.reding@kernel.org>, Jonathan Hunter <jonathanh@nvidia.com>, 
	linux-gpio@vger.kernel.org, linux-tegra@vger.kernel.org, 
	Aaron Kling <webgeek1234@gmail.com>, linux-kernel@vger.kernel.org, llvm@lists.linux.dev, 
	irogers@google.com
Content-Type: text/plain; charset="UTF-8"

Hi Elkin,

patch 1 applied for fixes, patch 2 as nonurgent.

Thanks!
Linus Walleij
