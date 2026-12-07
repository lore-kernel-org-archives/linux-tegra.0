Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796606731;
	b=GTMfcszDGgB4Wtas9wYGvKoSNBBFvJuvbMcCjyeElo/QEdN0884Iv3Q8UwJ58TnYpK3p
	 mt8CEjQy+68ckGRz+lTf4E5ivoRIpLFCeXAOqR7eDOvyQWI3AjBHE9+ZnOSRfszi/5+g5
	 JZLHgW5zErISbIBXPCdW7lWgsGGxBDAGMG+7YtVMMbnrQToS2P4OoBl1WybvADainMUC/
	 WJ2OVAgJ4yqtURDAawcdHSNoqY+NPdR+D7mamEUFzV7iwBZyNTmMuEPEWGiaCcTH7Jcgt
	 yHlInWWHCT5qmgI/CzHZyS/sIbTC5Hj2Loa9Es7OMwp24oAcOsLo0zfu5RwqgmjfpeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796606731;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:Content-Type:MIME-Version:
	 Content-Transfer-Encoding;
	bh=oG7yjQHIaYdR0cM58UeQHwCz+/J7X4X6+1uJVQ6zEEw=;
	b=nf7GGvAn2O4rr2EHAYh6xGnAS6KhgovwES8Qd+C6onf3IF+nmIaoLeM9SzzrpCnZXH0W
	 Y7qRJauidIM6pLKv5EsEWJtzPisqtpn1mtOW4L0NCVym5raGkmJf4K9a9kMwndSLfzGL2
	 1lhT3MXBB2hITJl2S1K+pmCe8Ugib/iBb55awSU/GlxW/Ta+A9Vd0c0W8/MTGrmUoN3//
	 Pvrrv/U8h3l0mfAtNHwcPpEK/ttisoZUFBosli0CP8Qq9d6cNj9dWpWvc2Q1R/htpqF9+
	 O0wOCji6wOThrkBsY4tcQng3Jx5Ytq8yWDVJLbDWy3L54IGlKUfx5CuRKEbwoGZ/ASw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Up3zligu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6286E606A31F;
	Mon,  7 Dec 2026 01:25:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Up3zligu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 700E11F0093B;
	Mon,  7 Dec 2026 01:25:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796606731;
	bh=oG7yjQHIaYdR0cM58UeQHwCz+/J7X4X6+1uJVQ6zEEw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Up3zliguSQ7yeqXF+QRsNmoUAy7//pFt9TwBXlpQjwwsjDY6OiHUCxUhpUzMkBzxO
	 8nH0Ppi3ELjL0MMrFeLDb/NAoae2/o5XEEHcYMU1VGU+Ru9WV5Uxta0/qOxdB3KWUM
	 yCVtjF4C6XFgboOhuZ6dwV1NWk1OVgFrtfoUr4NF8X5rq+gqYJu5feVoa4z1CkMzot
	 9W/hSfQd0GM0nFMOX0cx6AEkvE244GGPHAAuxuaF4TMdEdgjGMpMdd5yJfbBvRSo2I
	 Rdyu3LYEgFvRVRevK3QEysV8ZnU+oO56FJuA69eWt+Ke7qON+FW6PVbYOTGX1luH6l
	 iw0kqXg9y5/Cw==
From: Thierry Reding <thierry.reding@kernel.org>
To: Volodymyr Chapman <volodymyrchapman@gmail.com>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Thierry Reding <thierry.reding@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>,
	devicetree@vger.kernel.org,
	linux-tegra@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] ARM: tegra: nyan: Enable the 32 kHz clock for the Wi-Fi module
Date: Mon,  7 Dec 2026 02:25:27 +0100
Message-ID: <20261207012528.892987-1-thierry.reding@kernel.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261114-nyan-wifi-32k-v1-1-311c6f2163d4@gmail.com>
References: <20261114-nyan-wifi-32k-v1-1-311c6f2163d4@gmail.com>
Content-Type: text/plain; charset="utf-8"
X-Mailing-List: linux-tegra@vger.kernel.org
List-Id: <linux-tegra.vger.kernel.org>
List-Post: <mailto:linux-tegra@vger.kernel.org>
List-Help: <mailto:linux-tegra+help@vger.kernel.org>
List-Subscribe: <mailto:linux-tegra+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-tegra+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-tegra+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable

From: Thierry Reding <treding@nvidia.com>=0D

On Sat, 14 Nov 2026 14:12:49 +0000, Volodymyr Chapman wrote:=0D
> The Marvell SD8897 Wi-Fi/Bluetooth module on the Nyan Chromebooks needs=0D
> a 32.768 kHz sleep clock, which these boards take from the PMC blink=0D
> output (CLK_32K_OUT_PA0). Nothing in the device tree requests that=0D
> clock, so whether it is running when the SDIO card is brought up=0D
> depends on the state the firmware left it in. On warm reboots it is=0D
> usually off, and every attempt to bring up the card fails with:=0D
> =0D
> [...]=0D
=0D
Applied, thanks!=0D
=0D
[1/1] ARM: tegra: nyan: Enable the 32 kHz clock for the Wi-Fi module=0D
      commit: 9815c9492497=0D
=0D
Branch: for-7.5/arm/dt=0D
