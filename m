Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796151594;
	b=Huc7+pV2MoBsavuC0LnH61hzvJe8NSY8LJ85tkjw6bdgMhgkHe+MSHkmOhNqNJRSCXQE
	 zIIrmfz/dZ26P75xQPGMn5Q2MlEOcUwWw32UEesOPFEZ/zMgZ47W+xiN0m1iopHm0+JoW
	 vkLN4Wz2xpQjEiTDx4kda/5r1e7WPfYPXPes09vc36cO2ll+zDdw+QX82wL6ir594FjQC
	 jHfxfqNvLjsOQsbLYrKZXLBfKCch8y96v32G2ZHksm1WwyEWaiCZQNFfiG1/FV8c5/MMv
	 09VHZcp4lZXhuiC+kDVn2LzY17swZ19ROcG0hsqrw2/wM/pcVI8GSRDbmli1U+6LQSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796151594;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=1r0UJQ5u2C06O4c50dh18IR1f8rOhxaxKTndqsl2TsU=;
	b=wuetP+liWgmbtNpQC/PaCGLjHd3+SdNkH9sUzBjN/HgWoSA2eXy6OZ6c0ghD9cJZe7TV
	 xTEo/XbXl7vzbOhrZgKI80fiVBj33YTpmfzVpo7nU+Jg7pRsPBgQnTeGkdwhcjNXFobLV
	 qJkNxv2NARMmYlBWHy2Pj66FC0Ikkk5cQN96/4X5vnyRFtz2dBXvbvXiO2rQOldOhyxaJ
	 rpYQDIzNRhsKCarbnR59x7UPj+6MOZTHyBaGFFXSoUEQGV6vUgG3yZks6D30SDv8GEaJx
	 z2i6wUydMu7A2ReDxGlKB5oBGr/TQ542qK/jTYZ8Cq6ebR2DeRMEtx5cISKP3VkIQrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xa2BLAmP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBB7A606A329
	for <linux-tegra@vger.kernel.org>; Tue,  1 Dec 2026 18:59:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xa2BLAmP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6F45C1F00899
	for <linux-tegra@vger.kernel.org>; Tue,  1 Dec 2026 18:59:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796151594;
	bh=1r0UJQ5u2C06O4c50dh18IR1f8rOhxaxKTndqsl2TsU=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=Xa2BLAmPyubE1LZtgUgNLMCE6Ls3WrOANtTBVzUGmDsDlXu1CUcOz/9rfIcwdJUFx
	 pRMNEhv45lpfZhEKxn+Lq3jfJAS005BANQFEZ9E0wg+zjQ5fcOEeD0i8LXGpq/Qd1h
	 YQaCCgo/1PLxESiebRKbrwybSQvYbJ7V/ElLNmFGnSmM4+DmARpU9yMy2qzEHidNLf
	 oCZHn3Ls7r6gWLvbn7ncnIoSRuU6RYX9MHBu9ex10Vy8q7D5yG3AeDqqARD7Dd3NS0
	 sFYSk+ERR7F/Z1unhwSf1oKCln64AiIn6dxK0jS5c+rtO+6IZRc+w3FhDE3tXgTq2w
	 3cKvMjezacIiw==
Received: by mail-lj1-f174.google.com with SMTP id 38308e7fff4ca-3adef977ad9so91080101fa.1
        for <linux-tegra@vger.kernel.org>; Tue, 01 Dec 2026 10:59:54 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGgw8EiTR3QJ/4oSzklcvSTkGbxbzHCCcqneNutWO//kBJOqvKV3Dii0iVWWrkPFiXFn5ziIcpQVPenLw==@vger.kernel.org
X-Gm-Message-State: APuU4Z+EjH8GUjyaepAdzZIHfy1g3jU04CDkTOC1ivw698Vw+SXKM3H0
	BmYeTbLV63zbW51eBHBDt9nMhk2Nb4DBg4iLNTdtQRcMZI21O50jVDMYlQBfXZO6lJwVCpSMiA0
	ul/o9rrWInoPWhNLBMgaHkrcP4fy1uCQ=
X-Received: by 2002:a05:6512:3f18:b0:5c1:56a1:9549 with SMTP id
 2adb3069b0e04-5c1bc7fe767mr11488650e87.11.1796151593233; Tue, 01 Dec 2026
 10:59:53 -0800 (PST)
X-Mailing-List: linux-tegra@vger.kernel.org
List-Id: <linux-tegra.vger.kernel.org>
List-Post: <mailto:linux-tegra@vger.kernel.org>
List-Help: <mailto:linux-tegra+help@vger.kernel.org>
List-Subscribe: <mailto:linux-tegra+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-tegra+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-tegra+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130142435.1292201-1-eli.gavril@gmail.com>
In-Reply-To: <20261130142435.1292201-1-eli.gavril@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Tue, 1 Dec 2026 19:59:40 +0100
X-Gmail-Original-Message-ID: <CAD++jL=8bk0CxDUCuvSsKbnKJMuGiaCTYmixGcOY9e9rkH+W0w@mail.gmail.com>
X-Gm-Features: Aa3M54oYT3Q6Qpze_Nnk4I8nFmDBUtQYbLGnDyJys9B5GAQ6Y8Xh2FqjKzyNnA8
Message-ID: <CAD++jL=8bk0CxDUCuvSsKbnKJMuGiaCTYmixGcOY9e9rkH+W0w@mail.gmail.com>
Subject: Re: [PATCH 0/3] hte, gpio: HTE timestamps in CLOCK_REALTIME on NVIDIA Tegra
To: Eli Gavril <eli.gavril@gmail.com>
Cc: Dipen Patel <dipenp@nvidia.com>, Bartosz Golaszewski <brgl@kernel.org>, 
	Kent Gibson <warthog618@gmail.com>, Thierry Reding <thierry.reding@kernel.org>, 
	Jonathan Hunter <jonathanh@nvidia.com>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	timestamp@lists.linux.dev, linux-gpio@vger.kernel.org, 
	linux-tegra@vger.kernel.org, linux-doc@vger.kernel.org, 
	linux-api@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 3:24=E2=80=AFPM Eli Gavril <eli.gavril@gmail.com> w=
rote:

> HTE supports the NVIDIA Tegra Generic Timestamping Engine (GTE), but
> only in the GTE's own counter time, not in CLOCK_REALTIME, so it cannot
> be used as is to timestamp a GNSS PPS. NVIDIA instead uses its
> out-of-tree nvpps driver [1], which reads the GTE through HTE but
> reports through its own character device rather than the GPIO API. This
> series adds CLOCK_REALTIME timestamps to HTE and the GPIO API.
>
> Patch 1 adds a CLOCK_REALTIME-correlated time to struct hte_ts_data,
> patch 2 fills it in the Tegra194 GTE driver, and patch 3 returns it when
> user space requests HTE and REALTIME together, which is rejected today.
> If a separate flag is preferred over combining the two, I can change it.
>
> Tested on a Jetson Orin NX with a 1 Hz PPS for one hour, on 6.18 with
> this series and eba302268a01 ("timekeeping: Provide
> ktime_get_snapshot_id()"): no pulse was missed, and consecutive
> intervals differed by at most one 32 ns GTE tick in 91% of cases and by
> at most 96 ns overall. HTE alone, REALTIME alone and no clock flag
> behave as before, both there and with gpio-sim in QEMU.
>
> The series was developed with an LLM coding assistant (Claude Code,
> model Claude Opus 5.5), which drafted the code and messages; I reviewed
> and tested all of it.
>
> [1] https://gitlab.com/nvidia/nv-tegra/linux-nv-oot/-/tree/jetson_39.2.2_=
GA/drivers/nvpps
>
> Eli Gavril (3):
>   hte: add CLOCK_REALTIME-correlated timestamp to hte_ts_data
>   hte: tegra194: correlate captured timestamps to CLOCK_REALTIME
>   gpiolib: cdev: report HTE timestamps in the CLOCK_REALTIME domain

This stuff looks good to me!
Reviewed-by: Linus Walleij <linusw@kernel.org>

Yours,
Linus Walleij
