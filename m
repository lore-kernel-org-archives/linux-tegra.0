Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798183345;
	b=KsdkP6sKYHuWvO4R5+NMCWXp/ZFW9Dteix/LWbJRJX2sd/zl4TNusdS3dfi6eqHyWw9W
	 B97qzvcew9/2Cx5y1bRwXeA1fRxPyO/OykAhKFmUyODf9Mv6636v5oEbYOAhSrgVVKB0o
	 aJ6ymuZj1r6uW6K7WhNZS8oQbQ9nljofisfjrHyLZiW3Hs3g7B6Vs91CojW+pqnIW7RH5
	 3iRV6A9UJT03gEHjvy7j9W1gvLZzrZc0IRoRFlsHJq+3QQd/RHhjbMaPQp3dUYtiko2G3
	 IExU3jW2FX581otyztYGhvTqCWLDfqfjFNSN1xZMW9jao8Kn46OldNSSSyV6o+ORBsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798183345;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=WCNuBo7L7mYMXvFPbqhEQhYCOjJQc3XbOOefl04T4/o=;
	b=nPxZd7bzmaMvMg9xRLeRkuGo2TrUgWKqhsCm41S3Ot1901sqTA6bcY4ajxaqN/LqE2iJ
	 tTvThc8yzzuFJG81uutFMIBzkpyK3bmACtL5KOTNCiyJHFeuo7HVlBodhSw6kWypSj1tX
	 Ktyff2Dhm2/X1ZFXmHLMA/lBUKxMBsnF8vG+SIlx6lr+gblpyzTZfO0mhvdcQnw5sHzCM
	 jp+UrQ0ip1IC3nsbS1+mqa4o/1eGTnGW4ACox0JLhO9ACXoNr2N7SPT8gqK691rYPvL9d
	 IdzVj6PInKjf+syLNaJw5aEYmmVHT2hGsvi7aRatuL2OOKaElNapywh0Ov1Fdlr8lHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j+94iBgG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4DC9606A31A;
	Fri, 25 Dec 2026 07:22:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j+94iBgG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 35D171F000D9;
	Fri, 25 Dec 2026 07:22:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798183345;
	bh=WCNuBo7L7mYMXvFPbqhEQhYCOjJQc3XbOOefl04T4/o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=j+94iBgG7HjmyBUdMKfFEhX2obizwSKA3lunMA0e1fJcdcv+b+z4hTKNp5InQyytH
	 4DMOJXd7o4tC81pfNHWVF41jEyTuKGvP0j7lE2cNpg7bvsqwR5wOUabIykKAoT233q
	 gKquOU8DibHAj4Pd/tIuJqE9iu8ia8jGtv40l5GbtR0qehBcRhUXGpwPtrCn5ssOaq
	 +IhpBQWLjdWM9kKWpmRFEW+FMliMGipRcNaaJO0SSEA8Chk1GHFbOHn8+BFirPtjbb
	 PFZWhMAGZX2XuR8ds56d+/7zTqyZarGNmjned8HUwYfLTDw+H3fekegaT5+RcP1DjJ
	 jGp1KTlpESXUg==
Message-ID: <sashiko-outbox-287972@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] clk: tegra114: Do not pre-initialize display clocks
 parent
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexandre Hamamdjian" <azkali.limited@gmail.com>
Cc: linux-clk@vger.kernel.org, linux-tegra@vger.kernel.org
In-Reply-To: <20261225-tegra114-disp-clk-init-v1-1-4b676e0531b1@gmail.com>
References: <20261225-tegra114-disp-clk-init-v1-1-4b676e0531b1@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-tegra@vger.kernel.org
List-Id: <linux-tegra.vger.kernel.org>
List-Post: <mailto:linux-tegra@vger.kernel.org>
List-Help: <mailto:linux-tegra+help@vger.kernel.org>
List-Subscribe: <mailto:linux-tegra+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-tegra+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-tegra+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Fri, 25 Dec 2026 07:22:24 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] clk: tegra114: commit message references non-existent
  tegra_dc_commit_state()
- [Low] clk: tegra114: missing Fixes trailer for commit 77f71730341e
--

commit 68ff5e0e99fe1a4ba4a98280a27cfd9baebe8744
Author: Alexandre Hamamdjian <azkali.limited@gmail.com>

> clk: tegra114: Do not pre-initialize display clocks parent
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
> tegra-drm explicitly selects the proper parent in tegra_dc_commit_state().
> Tegra20, Tegra30, Tegra124, and Tegra210 already omit DISP1/DISP2 from
> init_table[].

[Severity: Low]
Does tegra_dc_commit_state() exist?  In drivers/gpu/drm/tegra/dc.c,
tegra-drm sets the display controller parent clock via clk_set_parent() in
tegra_dc_set_clock_rate(), called from tegra_crtc_atomic_enable().

> This is a complementary fix for the simple-framebuffer node in the LG
> LH500WX1-SD03 panel series (v3). Tested on an NVIDIA SHIELD Portable
> (tegra114-roth) with simpledrm and tegra-drm across boot and DPMS cycles.
>
> Signed-off-by: Alexandre Hamamdjian <azkali.limited@gmail.com>

[Severity: Low]
This fixes display clock reparenting breaking simple-framebuffer/simpledrm
boot display.  Should it include:

  Fixes: 77f71730341e ("clk: tegra114: Initialize clocks needed for HDMI")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225-tegra114-d=
isp-clk-init-v1-1-4b676e0531b1@gmail.com?part=3D1
