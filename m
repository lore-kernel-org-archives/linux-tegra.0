Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798195892;
	b=w+DYfO/k4DSI6J9zevEEGHU0SV2rZbqcw4hF1siiybkt9BzUaoBUE9RvUxnGcGb8WZZv
	 Bb1EINa9qieKhxRQ1u/1uEjSt2TGd4JNQqy2cEKmr9wuVZt0ttkFWTUhXcLw+0gjhoP4n
	 XWLMD30TUsLZojIb9NB19ObQu4Ob4hkWhvmjL5NGCuGDF3cXzSlqSLuPs07n2nNP90Z6b
	 g+xEot2gIDorssaHyeYO4WuyZuLl08KGSFRG/OQngNT0x1/Xg8nUVE/QgoQe2IndiKZOt
	 dzZlFCUOQMlyKJ/Gj6a8ByP7RqMuJ87j0Gz1DzNmIqAKpWr/lQtB5ONsy2R0sl70z+A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798195892;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=nq64RbJ/3t1+EkokL37z6Adx4YWqZeVBOe7TSQ+IuHg=;
	b=3N2ONoa5J0pBjtoHciv3PIhHOEpRvw3RPPh8bX0suTaLXV297iXexNi16u3KLNVQ9Exh
	 aFopQTD1AH+D30IvXHJy7Zpe8ZD4kFY1o/rBvatfof8We2rwEz8TcimYYcnoEUsYYLqXI
	 pix9wLfoB2kSFbLpqTWeLJOIqmJweFMAxnq734urXmD55W2OS81CJusL0gLv0AVkDB171
	 AgiwvePYbsATFToDfpZ6OmPpHPrr1Bkpk1DSXJ5+V5x8IVotROb8OLZvQYHn0u/FjSZK3
	 a6xXTuKoFM8dEPF1FhuI71EiwhKHqZX8X0CVvlLiXNcppRuBdFIuYJdyIl1X0SLoUxw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xBL4i0dk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03D27606A31A
	for <linux-tegra@vger.kernel.org>; Fri, 25 Dec 2026 10:51:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03D27606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xBL4i0dk
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38d1f92f073so917809eec.1
        for <linux-tegra@vger.kernel.org>; Fri, 25 Dec 2026 02:51:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798195891; cv=none;
        d=google.com; s=arc-20260327;
        b=mZXsGHg9dQncjIZMpN166EY4PazL6DN4c+pHfokn+kQPGXWpskQHxQU5Z9NMS69iLq
         J5sAP/6x7NHFa0Vhak4BOzTY15fqYVCWZJb504NUTVX/Rounuh6KspbDXeEOqi1BfGUA
         wK3PMbcS7QDryY99wXUtETU4ZwHjvG9eccPKfIFY2a9dzg+l/S7wP5L9fVpuEubbl1wg
         6eVaXqmRB0IuyzhtMJOdtvkKaQNCZKAqHuv3fVxNfjgCHVKFRkdVEaiwcIBBVHer27yB
         geZFwebedIn3sg+D6FlhbZdigz5+GPlwdc3MCXUYv2n4k5PWN4XGwiQnwr8YNw91XErw
         kaVg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=nq64RbJ/3t1+EkokL37z6Adx4YWqZeVBOe7TSQ+IuHg=;
        fh=LiVIKQ55FI+79Qrewn+DUT6u0zV4g/7V5/dCk5DUnik=;
        b=D0TbPPxzDt5Gjlo2Ir5KD3bPs1sH6l26zzZK2eQ3PdS7Mtenk5exnfyXRXyyiFklkC
         mBDeFmZwBjFepEUitup2uQFFJGji4Q1keE4/zWrXyrEd9sOZhm39spuq7SHnQd+/sbXX
         ZBABv3zlPDJc+plX2beZuRb6pNlQMiB1Jzv0gme6r+qjZa8cxNTh23coh6ZOfoLAYr8j
         1tXfS/y2JTfohTtgCIjXHpQZcv7zMzQZmRrcNXESfs+ThDYm4IwdHeehHRK3pfQEXrGk
         ABX3AbgZcnlWRXojKsRBUpJ0uh65AWFgoHmJ9Rew0GR7l/mFRBgDKPPaH0/g42NrHVRY
         fs8g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798195891; x=1798800691; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nq64RbJ/3t1+EkokL37z6Adx4YWqZeVBOe7TSQ+IuHg=;
        b=xBL4i0dkQVfHZXPaZGSXjMEby/D3MCLt0SsFup2dMjOO2Tfovoa8aG0oWz6yRthm5E
         Z3gsVHTSGxLLqmfNgBtyvrqfM8n3Hg/fwEe/aOzx+m81je+pQ1r1BakexIxQcNGiDjQ5
         lJCSPrb8u0d+LokYUgXrUjJQVR8fUVUbLeUOPtCk2k18EQVergb4GeA+Lrxs20p5OeM1
         dIKkmzocHjzsI/q9zO6dY9x67tyZVf+oBSJDUrKhv47z5RBS1kyE46HWUny8raDevmXj
         VcGlvEC984UIXohgxtNEa3sWwg07ASLOyIq1FKKuE3gioOdpBtc70XpNfgThxsAMp1lY
         4pgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798195891; x=1798800691;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nq64RbJ/3t1+EkokL37z6Adx4YWqZeVBOe7TSQ+IuHg=;
        b=EByztA9EZgGcTGgwULktg9N6DJqhUwN6ZNt+nPslQemkhymrNLy2QxE2Qyk8S4obF0
         h4YXr4maugUSn4qkK5NKPirxf2VMdb8Ap/fQ1meN5GrXw31lTL3ZFYuuYWnipL7k54kX
         r5RhcOQwsITnhaEGLEEdVQ1/sqpuHvgEAUBIkhy8w5Wf1Ool9hZWR03nFMj6687n8bAH
         8qYs8Nhefk5xwtQ0gK3U/EOhIOrsFPUU5GBIthw1MZLUYctaPM72z8eTBXKUT2ETYG0b
         hu5bKEyJw+HAlbiuurT+JVaYbRyCEtTtJkxPTSKKb2IXb49NADtiPEGHWY76hRecgqQo
         DI/g==
X-Forwarded-Encrypted: i=1; AL+hErH2jVMY4I9HuQH4HR98NZ64cF7nnoURqpsnr1JQ0PSdYMAg3QX8UoX/5wMTh+sX+DEAdWL1Q+ymLU7SXQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGU+3YKOgu8DCtef2KoeqScrNPyGK+s3H7ePyyUFQu7S4+36IJb
	bjmffDPdb9bsMTGwoWE1k9vIjO1qGaGAsuXZu0EPzAYlua9LS1pffePtxO6dD1BREKHPnvg0eCh
	rM98gpHW3qltyYIioYgNCcajZpKs2KpE=
X-Gm-Gg: AZFdTZcOaPT6QQ0ioMtJ0RzIXFeT4nZP6SEZnnfE1/HG60cN5bk8qokutQPw8RX1g6f
	SHsZ7LxnnYcddwHmLFEVON4FS+bmIlNWm0Ga2eHgUg8Sq/ncVPgCqmG8V06/nlUOwdxLm69NupR
	uflssaYiwysnMqP4UenUw1GS4YnlQGzS/rSuC3wsE0H3ZZCLSsOLWt9sGOtUXhU+gv3ZUzYcPxd
	iQ7/6xgKxzJA5a6ElKHknK5qa/BfI87d4wNKTf3lIkIvYPFjPfGuCJLhKgkTbK1GhMf2E++736Y
	W98kJhJv8ZBuEPZsy45F2LPxcJgoVjpAFGW3vp5XrgCpMkz+Oh+nOdcFi5fyTaqF869itfjLOMH
	9j1W3DzFZQW1QrKJVFlVA6N8YWzvs20tX6eZZl3KvmFppGLkNazJbHXAQPXNuAzKZGavWVUHkrB
	oiV1y9FXNgNM3YaC1nkwYJNECVeQtTaMSmJLZ4y6ObQCeuaSbt8vJhSwjwRIORDu5Nat9NslsP
X-Received: by 2002:a05:7300:7b8a:b0:386:9e9c:867 with SMTP id
 5a478bee46e88-38b2795e64dmr18774536eec.10.1798195890986; Fri, 25 Dec 2026
 02:51:30 -0800 (PST)
X-Mailing-List: linux-tegra@vger.kernel.org
List-Id: <linux-tegra.vger.kernel.org>
List-Post: <mailto:linux-tegra@vger.kernel.org>
List-Help: <mailto:linux-tegra+help@vger.kernel.org>
List-Subscribe: <mailto:linux-tegra+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-tegra+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-tegra+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261225-tegra-dsi-dphy-ps-v2-1-548eba43e97f@gmail.com>
In-Reply-To: <20261225-tegra-dsi-dphy-ps-v2-1-548eba43e97f@gmail.com>
From: Svyatoslav Ryhel <clamor95@gmail.com>
Date: Fri, 25 Dec 2026 12:51:19 +0200
X-Gm-Features: Aa3M54pPqxG-TqvS5E2iK_75UCoAzUEXof9ATJLt7srigiiIPl9nUhxE_7A2IsA
Message-ID: <CAPVz0n1u2vWv-KOqYGUni2StSc2DT9e+cv4JQ_UYJ9qYSa0dCw@mail.gmail.com>
Subject: Re: [PATCH v2] drm/tegra: dsi: Compute D-PHY timings in picoseconds
 and fix T_CLK-PRE
To: azkali.limited@gmail.com
Cc: Thierry Reding <thierry.reding@kernel.org>, Mikko Perttunen <mperttunen@nvidia.com>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Jonathan Hunter <jonathanh@nvidia.com>, Thierry Reding <treding@nvidia.com>, 
	dri-devel@lists.freedesktop.org, linux-tegra@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

=D0=BF=D1=82, 25 =D0=B3=D1=80=D1=83=D0=B4. 2026=E2=80=AF=D1=80. =D0=BE 08:3=
3 Alexandre Hamamdjian via B4 Relay
<devnull+azkali.limited.gmail.com@kernel.org> =D0=BF=D0=B8=D1=88=D0=B5:
>
> From: Alexandre Hamamdjian <azkali.limited@gmail.com>
>
> tegra_dsi_encoder_atomic_check() computes state->period in integer
> nanoseconds via DIV_ROUND_CLOSEST(NSEC_PER_SEC, plld), which introduces
> a 50% quantization jump from 2 ns to 3 ns at plld =3D 400 MHz. In
> addition, mipi_dphy_timing_get_default() hardcodes timing->clkpre to 8
> (ns) instead of 8 * period (8 UI per MIPI D-PHY spec v1.2, Section 6.9,
> Table 14).
>
> Whenever the byte clock period exceeds 16 ns (plld < 400 MHz),
> DSI_TIMING_FIELD(timing->clkpre, byte_period, 1) evaluates
> DIV_ROUND_CLOSEST(8, byte_period) - 1 =3D 0 - 1, wrapping & 0xff to 0xff
> (255 byte clocks) in DSI_PHY_TIMING_2 and causing DSI command transfers
> to time out (-ETIMEDOUT).
>
> Convert state->period (using DIV64_U64_ROUND_CLOSEST(PICO, plld)) and
> the Tegra-private mipi-phy timing table/validator to picoseconds, and
> express clkpre as 8 * period.
>
> This is a complementary fix for the LG LH500WX1-SD03 panel driver series
> (v3), whose 60 Hz mode (66347 kHz, plld =3D 399 MHz) triggers the bug.
> Tested on an NVIDIA SHIELD Portable (tegra114-roth) across boot and
> DPMS off/on cycles.
>
> Fixes: dec727399a4b ("drm/tegra: Add DSI support")
> Signed-off-by: Alexandre Hamamdjian <azkali.limited@gmail.com>
> ---
> I wrote the timing conversion and T_CLK-PRE changes. An AI assistant
> helped diagnose the integer-ns rounding and T_CLK-PRE underflow, drafted
> this commit message, and ran the builds and on-device tests.
> ---
> Changes in v2:
> - Drop accidental revert of commit c5c0e4821938 ("drm/tegra: Convert to
>   atomic_create_state") in dsi.c.
> - Use DIV64_U64_ROUND_CLOSEST(PICO, plld) with <linux/units.h> and
>   <linux/math64.h> to avoid truncating 64-bit plld on arm64.
> - Link to v1: https://patch.msgid.link/20261222-tegra-dsi-dphy-ps-v1-1-8b=
21cb036ae1@gmail.com
> ---
>  drivers/gpu/drm/tegra/dsi.c      |  4 ++-
>  drivers/gpu/drm/tegra/mipi-phy.c | 72 ++++++++++++++++++++--------------=
------
>  drivers/gpu/drm/tegra/mipi-phy.h |  2 +-
>  3 files changed, 40 insertions(+), 38 deletions(-)
>

LGTM

Reviewed-by: Svyatoslav Ryhel <clamor95@gmail.com>
