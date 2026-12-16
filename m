Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797418164;
	b=UQ2SBuHIZg5TcFvfIYfUpMLmbxcVBdGWNCRHFNHyg3csoTzttB1Wz/p8Fo+MAibx61sh
	 jig43oZjAdc+NVbGC2iPcvVQXgmVrSd0QxwFBGeiMpbJQ0wQOfXKXUEagJLga7I+sP6NX
	 VQPn1U8zQP3QTLpWYVSP89ezPFeQiNCZ26A0wl26Wtr3IYS5Ld4UGrsYxjTnkOrXvVMJq
	 6Z3ZFc+skB8bZObZK3+OnNnWmsZUEWKYm3E5gxGpUQm/gKcc2kQOhcQA8vTPPLntMn+wh
	 JxqJHb5IxK7WrTpB0CkkdQy/CeA7Wtz1jiJrd6b8UvaPd0ZVt4L/uBBLJnYGtct+ndQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797418164;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=d1kKxpxDJNW+b6dYyIcVBLpZhGrApQsHPBwCSFvssA0=;
	b=3fL9bahWwCZazLuQFbF7gutQquKrQNPSJ39VP1GXGA3FdWSHi9gHkEIAFbQf8Q8RuKq8
	 YB3UgWtCikK/FjqTNZttTGOHLZlPQULimXdVQ0ggOPdCmP7YQ4bhpfRxPYN7uRxM8P+S3
	 pk3ZEsQQ+DG8+OLrkFbSFKJRMIRHDNGS64A6Sr1pJwH+jnRAkirtIaq+kirjIyvBHB66L
	 Q2it61Fr7Yz5PFkqFUpPkmuHnDTwB0RzBEDU4je5zxUqAOX7FFkZe669sn0bSeO1WPupb
	 TbKwlw+GOr5T6dY6fyCPWI5D3wmWijTZtznER01EDUYglIEuGG1JRv27GGllD31DL5A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NpyHYL+1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD163606A31F
	for <linux-tegra@vger.kernel.org>; Wed, 16 Dec 2026 10:49:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD163606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NpyHYL+1
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38a2dca7d39so2944581eec.0
        for <linux-tegra@vger.kernel.org>; Wed, 16 Dec 2026 02:49:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797418163; cv=none;
        d=google.com; s=arc-20260327;
        b=ESHOykrrcPhW6ZYJMdnEE9kW42CXO8FIVOx/MT3NcYeWVEiKXltDdz/JCEl2Z86g8K
         PyLcJK94ikLQ4IZIU08rNbtljRZmYWis2ZWHErSkLRKsb3NXOUVrW2J0z1NTLQN7N2rw
         16BLz1Q/3PpLNkm8Tkx7Cb832G2WE4iAzuxOVfIi54ZYdEprBtdPoX+MXawjPE+bKkMa
         qGNMUvGOTNd7iqyD/Vzd0Xe7LEdapSeZS2LZLczIQu7tkudRIpmQioq2ik4PSF6kcbCC
         ylqABNZPgG1L5fkz33BGHxZ8v0Uijbuz3O4/AQ/iAqFK9Dt4b9HB6nVLWsGHhF1lF0l6
         oKuQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=d1kKxpxDJNW+b6dYyIcVBLpZhGrApQsHPBwCSFvssA0=;
        fh=o3Qf2hFwzmh8mB5ONYMrQboB5OcV+OyowhBCBdfHJgo=;
        b=fALx6eXSooxBi123N4mObBS7JdxFzv1MGDqIetXzqRPBPNkAwGPkhINuiu51TIgDb9
         lhaGXPj//JMI7FahKg0Ep018gk1wo4h3NcNiGc1iyrWLtUFWw/jL6kLDMBLDK5rsYl8F
         Ya2JTsEPuO0iv+K5spS0TXvNCHh6ahzWsDN+pi+oSJP3VwzyQMYTqp/wWRtx4TgkKkJy
         5YEQMCBSpFwO5XUzXbbs3zbv1edXoZ3lQR3ps+lKqZujfOFUXfG5EjF3D2Q8u/ZkVLb8
         ubiiEiBcrwN64UVvNy1d5OSK0Y+sZrWUOmIY816Ah5CkvmAZBHLb+Ukf+o7FhlIgybLd
         Sp2Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797418163; x=1798022963; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=d1kKxpxDJNW+b6dYyIcVBLpZhGrApQsHPBwCSFvssA0=;
        b=NpyHYL+1fe3xOyySLgS/n+20N4Uz1bU7Rxd4Ps8icA6L/1ftdj9h2FLQ/eCFQRJ1Mc
         BHkVBw8R/wU0lFN5kKEO3aFIoPNTWwIXEHLGser6CkKDBAVw2pmf/1lfNqk2eJ2RHSXE
         xB9OVtAeEDa1PA4dcmRxsIXFVBk+4xRX/mqEGcIU+uuYDaJoUMkuUrk+4186+PUD1AjF
         x+1xE5RiBKxFLqrpJte0ouEch/LGCn4VqO59z64mIGb4uB0e4Fq6Fd6TtC6oGjuI1YkH
         9agS5JTOZ/2jHpiTU0fczBIlHEPbi+VQ8BuoVO5gjEHda34k7Jogh2jwqSiW7u2vPGmQ
         rB7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797418163; x=1798022963;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d1kKxpxDJNW+b6dYyIcVBLpZhGrApQsHPBwCSFvssA0=;
        b=2tst4172AzyZoTCI7UthkHEr7tp9mQCy0vJNJFl+UZsJANueTNVWm0gsDMoaxKJEun
         oaEs7TYOSfywyMeOjY/uoGx8msQ0lULI51Yqrk211HWZWu6uoZL8oH/H9OLc37t0ba5E
         w0E2eX9+2mG09LYeQJhztJsJ/zfaXm4Jj1e2WqJMtWCu60NQW6bijROLChtkw0KElf6H
         Po7ELmzgAiI61HkAnFG2u/a//hQ2rciszDT/ycW7teoOX1Kif+Gkc+wV+oNcSk72Hz/v
         eTlpQVG01SBsuirB7zwJQCGTNrDYoWjPpjrULHsUjigNvEOoPQmzw/yLQt5YviPUGOe9
         MAKQ==
X-Forwarded-Encrypted: i=1; AL+hErHvQyPRJMv8UMozbH6oq2aex8JAG9HCZ0gb95mHVxuD3iDLW8c6guOWHJRIbBJoRLwBctzxGLH64QIElw==@vger.kernel.org
X-Gm-Message-State: AB4q+uG5xcB9gCsiTTU3ad/4Jc1+HLor5BwBzlByNE+UwcWbytL9JXOO
	irFwSZcUjCaJ+Hg/Af5mrc7mtaxrLcGkLCTafV6LwgpkkeHT013fSViOpieF8gYA2dwLzJh1hUR
	DdgOvzY+IRcGYTgBzSEHxQwX1U+T6btjpxIqR
X-Gm-Gg: AZFdTZcleUahzcHegJZqwuuEkP5+frFnC/sTUeQDxkLzR8mlyUcekRp9fRWI6vzy+Wp
	OBIcdp4E5e4Pbm01TkvOvXRd/Pb7jOctAjzL4DF4j9h9EyTVFcUaMdB2Edl1SfMZAjI0KelNMAd
	hjnhQopCHecMf04L9n7m/cfZIeMSyuGB1i81gsrVWXgsPDLmmzGsxdY1fxfNs9mYpOz6vfF4EnT
	FAOMFaqYG3GxzKWiJ/hB8fNQQrD8nluejNs6HSUJ/vXcam+ShF3TNqCBZy0rJoZjP+EXt6+EqoX
	dyiz1rV4jEGDRTxpCdwo0f8xmmr4Fgbe03zIwt538ETqHhyKAWiDK2rPQ/nK7cPh5AjHLvxSgyQ
	5iKJyDhErxMXpXH6po0WqpekbJZ6E++evveelOZIuByUKgPIj3MjRIul8uVbrCaZpXmm75X+kAs
	XUvNMTxWH791GEq9hLu1r8KetlH8BujgA0+wExi5CF4EpeNskT3LU=
X-Received: by 2002:a05:693c:88da:20b0:387:52b8:e54f with SMTP id
 5a478bee46e88-38a575fcd99mr1684247eec.10.1797418162630; Wed, 16 Dec 2026
 02:49:22 -0800 (PST)
X-Mailing-List: linux-tegra@vger.kernel.org
List-Id: <linux-tegra.vger.kernel.org>
List-Post: <mailto:linux-tegra@vger.kernel.org>
List-Help: <mailto:linux-tegra+help@vger.kernel.org>
List-Subscribe: <mailto:linux-tegra+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-tegra+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-tegra+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216093133.148097-1-clamor95@gmail.com>
In-Reply-To: <20261216093133.148097-1-clamor95@gmail.com>
From: Svyatoslav Ryhel <clamor95@gmail.com>
Date: Wed, 16 Dec 2026 12:49:11 +0200
X-Gm-Features: Aa3M54ohbnN0cQp9t2fhtcsVNcGSYV3Bm6MMmjCEKWAyws89UplrcCw1fKaF4To
Message-ID: <CAPVz0n3LE7KobfiGKUn-9YkNu8J532eFffu1XbRyEgasPqJ0Bw@mail.gmail.com>
Subject: Re: [PATCH v2 0/3] staging: media: tegra-video: vi: fixes before
 moving to /media
To: Mauro Carvalho Chehab <mchehab@kernel.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Thierry Reding <thierry.reding@kernel.org>, Jonathan Hunter <jonathanh@nvidia.com>, 
	Hans Verkuil <hverkuil+cisco@kernel.org>, Svyatoslav Ryhel <clamor95@gmail.com>, 
	Luca Ceresoli <luca.ceresoli@bootlin.com>, Hao-Qun Huang <alvinhuang0603@gmail.com>, 
	Sakari Ailus <sakari.ailus@linux.intel.com>
Cc: linux-media@vger.kernel.org, linux-staging@lists.linux.dev, 
	linux-tegra@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

=D1=81=D1=80, 16 =D0=B3=D1=80=D1=83=D0=B4. 2026=E2=80=AF=D1=80. =D0=BE 11:3=
1 Svyatoslav Ryhel <clamor95@gmail.com> =D0=BF=D0=B8=D1=88=D0=B5:
>
> Sashiko reported possible preexisting issues in my patchset that
> converts Tegra Video from video-centric to media-centric. This
> patchset fixes them before migration to media subsystem.
>
> ---
> Changes in v2:
> - added Fixes: tags
> - added vb2_is_streaming() check into tegra_channel_queue_setup()
> - added commit, fixing tegra_channel_setup_ctrl_handler() calls
> - removed video_register_device() comment
> ---
>
> Svyatoslav Ryhel (3):
>   staging: media: tegra-video: vi: Run channel_queue_setup() when
>     *nplanes is non-zero
>   staging: media: tegra-video: vi: Setup controls before registering
>     video device
>   staging: media: tegra-video: vi: Reject HFLIP/VFLIP changes while
>     queue is busy
>
>  drivers/staging/media/tegra-video/vi.c | 49 +++++++++++++-------------
>  1 file changed, 25 insertions(+), 24 deletions(-)
>
> --
> 2.53.0
>

Hello media subsystem maintainers!
From Sashiko report, issues with commits 2 and 3 can be resolved only
with removing VI controls consolidation, so commits 2 and 3 will be
moved to this patchset[1]. Commit 1 can be applied as is if you see
fit, or moved to aforementioned patchset as well, if you would like
to.

[1] https://lore.kernel.org/lkml/20261208190645.69219-1-clamor95@gmail.com/
