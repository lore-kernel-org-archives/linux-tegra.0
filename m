Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798195857;
	b=w89koqg0N1CJa4FbXy5cVZYjLZXeOIzVcODFJMgDTNpra4AjH0pmHV2voBUdISExloQl
	 hexmPKrRRyS7t7vK4S0DnOsWFhKckK/wH4tPzy7pFtxRu7YorXb/Z9631mI+M10FcgMpy
	 Mw804+fkd9tiOiQ8XBpIrK2dSndewfY7v2ejfuegG+Xd0vB/GTATRR5ftWGkRjKmQLpur
	 XHoNXSOw+nkFk6cpWhkb6X9gxihZmy2C8WBuqWJLKsXs4SVLMmvWoVU+ZErR1NEOBwRL5
	 mjVdEq+Rq/4Jv7MM/JLvuHwxAT0/7Hm/CCU793Zm9wsJnYaWfcw4Rtk2JFWtRhKLTZA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798195857;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=LAh7Sz7dJJCuRcrOYLN7eYUDL/6WTSqxfyAOwGRJQjY=;
	b=ldpEpsJklpbMw3U5alpkr0BUjWGdB8kE/ESWbAUt3rKGLvdoY0aMhIxImRef1UYNCPM/
	 9W9NZVQxoJyH4WYvQv0SHBJnKjQKmKsgV1weIN0cU92+6g5UbgdUkKw/CFbx+dcssgME3
	 ovpXAYw9Rrc67gut1jzVE7euNzTzpljMBHFYVvcgqMo8vec86/beMtwN8sV3duniXOA/f
	 0qwFN6a6N6/N7p7kEWmAQh8LBUQl+dMMYu+zhjcKYysEcSJEx7/u/7zrjzEw0ja1W7CI6
	 zX8LMMutQM+s0z0fUr8UYj0XfQseETS8yfmU0OlALAoBmTSEp2HE3UnT5vbvjAcDI8A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gHXLJ20k;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27ECE606A31F
	for <linux-tegra@vger.kernel.org>; Fri, 25 Dec 2026 10:50:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27ECE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gHXLJ20k
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38abd922fc3so5354799eec.0
        for <linux-tegra@vger.kernel.org>; Fri, 25 Dec 2026 02:50:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798195856; cv=none;
        d=google.com; s=arc-20260327;
        b=O0Jlm7ApFPF7TM3SwnAK4sIc3tjYOpjEK9O1NQ1L9XnKjSUoGeseaGBT0deU8uW0vS
         G+xlLdzbTJrJ23qvr5nufJpntnSWD9vSHc4hf5fYT9n4EFGWPdyTtwEMxvm6e9Jwr3NB
         +bTHBU7P32cDHVoPf18qtyFh/sF7DceYlTzols68TV8Gk8sq5wEdqquqtpLGTllcu3Rn
         9CdJhlK/nb3RrW7ZK6kZ2xhE415WH12ic4uAQFV2NImxTnjs4mBjiU25cgUYYQrvC5DK
         nUxGMxGEtg2rZLMVysckKhIcHJN0n1buZZQ0Zz2cT+jcb3VpA7vmszay+Q6VJwL/z89U
         9xpg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=LAh7Sz7dJJCuRcrOYLN7eYUDL/6WTSqxfyAOwGRJQjY=;
        fh=P/hYbrSvo+kKQqLvI5Pf/BdS0MzRHaf2LBE/QxTEjbA=;
        b=NJHX6Acf9QK41e5I4oSXujNblnoU1FwPbhb15n9fWmBHHuj78IMDbgV6PGM7gaNSE4
         NrvWXmiZz5c141JbDrDXAA4LNiZyKiNEBdHNhU+5Tel3BGsmfX0UlqcWUQ8wKcW5da/7
         Vt/EdEvrAfz0625QsdLcii3QsPkjSXDB+fo/LvpBozevtx3pLgvoDfyIfd91j8cra8iM
         Wl+79xsz6Jgjl6fNnogGlFc5bYDUHsfMZpjlpAb/9l7yGm6ajcYvo3ItnlcKJwTmr6Tu
         F4SbI2w6mpOD8O/rehiSQnz7uvA3V2Mp+14fQ0kvSffV2hHqi2+wb5r9WLmaJ9VwvCoF
         37Yg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798195856; x=1798800656; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LAh7Sz7dJJCuRcrOYLN7eYUDL/6WTSqxfyAOwGRJQjY=;
        b=gHXLJ20kh/sD6eBevQ0RdxldbA3C4TpNLIS9IU8rAdcRimsuRggOb79HkpHXSNDiq1
         IwU02c4WMau0YiCafB5mI3at+UESnI+vFjxSXTPNQDPiNfC50pCNetcrGdpFkbCI9eAH
         AhqnirrzC+skH3u83/Kd0EgWwzlGBDQul+kiD59mdDn9lejqS6vNu6tuY14qjhKXLHlv
         pp3stQ2vPuC+/J4nomKJrlMeBLbxPrCnUBOitEm0xtq12aLcM9v6aSsbVc+DX889VZOM
         dz11aXtcK3XQquqbbBjvPPF2MIRYCgnQ7PQIdB0oWOHPw/KuL3BcDtz+4+xEEIBeKHNf
         sbfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798195856; x=1798800656;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LAh7Sz7dJJCuRcrOYLN7eYUDL/6WTSqxfyAOwGRJQjY=;
        b=RG6hGkJWcD0DGsUNnA6hbHq5iJXniNp8/CuHTiKMRHZSzddJ1x7h8YNp3SzhGu6mJL
         RMvM1ULWNnOCvARSN1umBd6B7/w7ddKkqi2vYLkxQA7D2pnzaiVKTeyEJzYHN/qD9r6l
         YFy61I1t4XHGsclRDhq3QqVoXQHghkkAEoCnws94lubJzvcQncaGcfKwfUq+duE64n1k
         M+4z/TbN2Q5fc5V0bUYcK3DvCaLyZDvkukkLnmBjIwROIj7ogboJpxwg0lcphpxQ6Fxj
         RRWhTvdXfrKK1NSYcmM86PGvtUOQm2ApwHsHuvWSnungEppGW6XUcS71NhnhvoRt+iYv
         RISA==
X-Forwarded-Encrypted: i=1; AL+hErFE+pzsRDit0XAtDRm82ygoCgJwzL70Qmd1TIe7Q36N8sBjdY1mNGnOsqdzWmgDdw6ONzJ6IWW31pp+fw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHxZxZp+H5Jl6nCJz8E6dOafwQw8CqUoD1amtE7q6QE+ZQ/sdyC
	zcw95yEzCgGljIWoncf9BNOp7C4i2HbDgdTtfJePB7y8bOkZpIWFF4TwpzrB+7gIH2WQzitC0wg
	/pgWPIDlLT0zw5iNstPG5myoEBkl84rE=
X-Gm-Gg: AZFdTZcJlkxWqOUVPCcogOxO9D/p6PXlmDb75d/5gIsOQzYvYKsYO1VilRUV/N9+dFN
	CtltCA+Mcw6Z+gBYzxwsn6mned1aKdF6oVrpjLhiXdsgtTS7Dw9WMUd5zsd81N9MIUCDb1nphcv
	YXr/QQshsww7P9LxYWSg6uVYNB2o7HXh2FdZVHfRPoTq+Azl7IRZXruGRchfDMePm6lGEkUstUX
	mVeYZlelxbFtGN9ih5F7QFMp0TWii/bC60h42WxWe+KFvJmpcxBKb5jtUYyIdX5t6fvnGeI75Pl
	y8i2C8DcfnmJUqn3Fe87DFqzbcYkWH7tuXeBrLVDwDsJ4YCWfLwmzpS5ouNLhDMBA7hdeFB3zMV
	cW1Js4ibPVO0+Rd3GnjvfA6d1A366UDdgO4iSlxMrwT0e50ZvLzieHD4CBG95lJ2SnZ50W5m6BN
	xpASeDPHTYh7dIFJxcPvdMVJiw/cfvTqaZDS3l2/lLdg+KCYuHKL1T3HwuifYM3Jic8t1zn7NV
X-Received: by 2002:a05:7300:181f:b0:386:3e56:d039 with SMTP id
 5a478bee46e88-38b2783ccdfmr16843450eec.9.1798195856164; Fri, 25 Dec 2026
 02:50:56 -0800 (PST)
X-Mailing-List: linux-tegra@vger.kernel.org
List-Id: <linux-tegra.vger.kernel.org>
List-Post: <mailto:linux-tegra@vger.kernel.org>
List-Help: <mailto:linux-tegra+help@vger.kernel.org>
List-Subscribe: <mailto:linux-tegra+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-tegra+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-tegra+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261225-tegra114-disp-clk-init-v1-1-4b676e0531b1@gmail.com>
In-Reply-To: <20261225-tegra114-disp-clk-init-v1-1-4b676e0531b1@gmail.com>
From: Svyatoslav Ryhel <clamor95@gmail.com>
Date: Fri, 25 Dec 2026 12:50:44 +0200
X-Gm-Features: Aa3M54rZ8JuivHuCqxgZH6T6dHgDfyyngQIg3e13JLPVi4ZxI-9PPFclx19nVz8
Message-ID: <CAPVz0n3wPR1u90Fu5Pp1SM+fOcf82wKR41zBMhVkyk-rj0oZPg@mail.gmail.com>
Subject: Re: [PATCH] clk: tegra114: Do not pre-initialize display clocks parent
To: azkali.limited@gmail.com
Cc: Prashant Gaikwad <pgaikwad@nvidia.com>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, 
	Thierry Reding <thierry.reding@kernel.org>, Jonathan Hunter <jonathanh@nvidia.com>, 
	linux-clk@vger.kernel.org, linux-tegra@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

=D0=BF=D1=82, 25 =D0=B3=D1=80=D1=83=D0=B4. 2026=E2=80=AF=D1=80. =D0=BE 09:1=
4 Alexandre Hamamdjian via B4 Relay
<devnull+azkali.limited.gmail.com@kernel.org> =D0=BF=D0=B8=D1=88=D0=B5:
>
> From: Alexandre Hamamdjian <azkali.limited@gmail.com>
>
> init_table[] in clk-tegra114.c still reparents TEGRA114_CLK_DISP1 and
> TEGRA114_CLK_DISP2 to TEGRA114_CLK_PLL_P at arch_initcall.
>
> Because tegra_clk_disp1 has no CLK_SET_PARENT_GATE, clk_set_parent()
> immediately switches CLK_SOURCE_DISP1 away from PLL_D_OUT0 while the
> bootloader display is scanning out, desynchronizing the pixel clock from
> the DSI bit clock when simple-framebuffer/simpledrm is used.
>
> As in commit cb98598e68aa ("clk: tegra20/30: Don't pre-initialize
> displays parent clock"), pre-setting the parent is unnecessary because
> tegra-drm explicitly selects the proper parent in tegra_dc_commit_state()=
.
> Tegra20, Tegra30, Tegra124, and Tegra210 already omit DISP1/DISP2 from
> init_table[].
>
> This is a complementary fix for the simple-framebuffer node in the LG
> LH500WX1-SD03 panel series (v3). Tested on an NVIDIA SHIELD Portable
> (tegra114-roth) with simpledrm and tegra-drm across boot and DPMS cycles.
>
> Signed-off-by: Alexandre Hamamdjian <azkali.limited@gmail.com>
> ---
> I reviewed and tested this change on the NVIDIA SHIELD Portable.
> An AI assistant helped identify the init_table[] reparenting, drafted
> this commit message, and ran the builds and on-device tests.
> ---
>  drivers/clk/tegra/clk-tegra114.c | 2 --
>  1 file changed, 2 deletions(-)
>
> diff --git a/drivers/clk/tegra/clk-tegra114.c b/drivers/clk/tegra/clk-teg=
ra114.c
> index 392eacf91e35..bace0c657eac 100644
> --- a/drivers/clk/tegra/clk-tegra114.c
> +++ b/drivers/clk/tegra/clk-tegra114.c
> @@ -1151,8 +1151,6 @@ static struct tegra_clk_init_table init_table[] __i=
nitdata =3D {
>         { TEGRA114_CLK_HOST1X, TEGRA114_CLK_PLL_P, 136000000, 0 },
>         { TEGRA114_CLK_DFLL_SOC, TEGRA114_CLK_PLL_P, 51000000, 1 },
>         { TEGRA114_CLK_DFLL_REF, TEGRA114_CLK_PLL_P, 51000000, 1 },
> -       { TEGRA114_CLK_DISP1, TEGRA114_CLK_PLL_P, 0, 0 },
> -       { TEGRA114_CLK_DISP2, TEGRA114_CLK_PLL_P, 0, 0 },
>         { TEGRA114_CLK_GR2D, TEGRA114_CLK_PLL_C2, 300000000, 0 },
>         { TEGRA114_CLK_GR3D, TEGRA114_CLK_PLL_C2, 300000000, 0 },
>         { TEGRA114_CLK_DSIALP, TEGRA114_CLK_PLL_P, 68000000, 0 },
>
> ---
> base-commit: 4ec6bc80cce1534fe02ad10f031a47952b7affa7
> change-id: 20261225-tegra114-disp-clk-init-9ed28b63bac5
>
> Best regards,
> --
> Alexandre Hamamdjian <azkali.limited@gmail.com>
>

This one is valid. If bootloader sets TEGRA114_CLK_DISP1 parent to
PLLD, switching back to PLLP will cause hang.

Reviewed-by: Svyatoslav Ryhel <clamor95@gmail.com>
