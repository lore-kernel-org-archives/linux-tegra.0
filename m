Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796813413;
	b=2Al05e7brEbmLf7VUJ+6Fyw0wUVntBUX5MB1ObWGO2dUoFV296kn191AeJaawdXV3A32
	 5xctfgeFW5eBran1nGzVs75uS1kpCxhGLAt3+hUF0ZB87E0wp50UKdRvRzOyNf3VQNfuS
	 a9kdyQOzMbjOaLaS0ai1ynomunoLRgCyCGeR25KLy1ixPEepOLJKKwjpDjQnOoJPHqLFk
	 tq7Pul0biw2U+DkO2RHiv4j9y3ddn1SGO6Y8iHpArI0hZ96gC7x1BbBLMebVgHBeKqelD
	 5u874eICJhykKnYJm1Zv2/Et1STtnBSCdzj2PTRiGNt8ILlaawKoAVHRjSYex1CwKNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796813413;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=48Lks4Pa+dXHmwpAEPzLo70+pvnozqqHhjJvw+VEm4M=;
	b=kfds0XuxyYRofx+AaPN8Ztnbr8tBOwEkg9QVcGdxPL6mQM6f5eHNuRtA9ERm0PJ+joqO
	 fsVhtb3rx6HJxKEXJkH2zuZLI7i9UIra9wV1yUMwVLGJTIBwoUiCvS2a175PNLM65G4YY
	 RunYt/khu1Qgs4lhtE4ouPefJvDtzG1M8VRo7eyhD4qGB7HyPRH/rYUK9yhFE9E5hyViA
	 xSbNpCBA8RENRLrmiYPqce3I/S0rXaO5r4uxiKapbrEoPgygmOBxP98P4+Gux+SiAatOO
	 w7s3Geztj7/V2U48M5UxZR4dlmR64K+XzE9WwkZZaYJ9l6jiai6v3z32J71rPlcDdLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f6bdyVCN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53014606A31D;
	Wed,  9 Dec 2026 10:50:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f6bdyVCN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7DFC61F0092B;
	Wed,  9 Dec 2026 10:50:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796813412;
	bh=48Lks4Pa+dXHmwpAEPzLo70+pvnozqqHhjJvw+VEm4M=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=f6bdyVCNDMX+xBJ7AiFsXQbBXstZw4KHBljMRmfcIk+X3tf1whhScOGa87puL0GvN
	 J5fBtCqViomkLp/chSx/jmm3u149kvzYzcSiv8vAcr98WN/5S65c+kxg6gyw/3aoli
	 mXpQXjBnkS0nde+pryy6+EQ4u8yDhbe63a4jDyI5Mo9yC3ZQE/7FmOVWQiSeZ50v9C
	 7dtyzAhtk/u/F4lCmaQzhOUiNIDNbdGFP2YzenV3KlpuzBaMBC98Z+2+S3DLeWVInZ
	 7qllKJ/rVL1EHyzOiMIrt9QrFqOcNJiR4m4+yy9j6tX62+qZLVV93eCUkqx8S2s6xi
	 lgZghaRo+nhxA==
Date: Wed, 9 Dec 2026 10:50:05 +0000
From: Lee Jones <lee@kernel.org>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: linux-kernel@vger.kernel.org,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Aneesh V <aneesh@ti.com>, Benoit Cousson <b-cousson@ti.com>,
	Boris Brezillon <bbrezillon@kernel.org>,
	Christophe Kerello <christophe.kerello@foss.st.com>,
	Claudiu Beznea <claudiu.beznea@tuxon.dev>,
	Grant Likely <grant.likely@secretlab.ca>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jean-Jacques Hiblot <jjhiblot@traphandler.com>,
	Jonathan Hunter <jonathanh@nvidia.com>,
	Joseph Lo <josephl@nvidia.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-tegra@vger.kernel.org,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Nicolas Ferre <nicolas.ferre@microchip.com>,
	Patrice Chotard <patrice.chotard@foss.st.com>,
	Santosh Shilimkar <ssantosh@kernel.org>,
	Thierry Reding <thierry.reding@kernel.org>
Subject: Re: [PATCH 0/8] memory: Fix Critical and High issues reported by
 Sashiko
Message-ID: <20261209105005.GJ12361@kernel.org>
References: <cover.1796203994.git.lee@kernel.org>
 <179681097284.84286.5119020817249720926.b4-ty@b4>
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
In-Reply-To: <179681097284.84286.5119020817249720926.b4-ty@b4>

On Wed, 09 Dec 2026, Krzysztof Kozlowski wrote:

> 
> On Wed, 02 Dec 2026 09:33:47 +0000, Lee Jones wrote:
> > memory: Fix Critical and High issues reported by Sashiko
> > 
> > These issues were reported by Sashiko.
> > 
> > This series addresses all open Critical and High severity reports in
> > the memory controller subsystem, rebased onto mem-ctrl/for-next.  It
> > fixes a devm lifetime use-after-free in of_update_property(), timer
> > teardown and re-arm races during suspend/resume, child depopulation
> > ordering, REQ2ACK bitfield and divide-by-zero bugs, AMCR bitfield
> > shifting/masking, __fls(0) undefined behaviour, and stale invalid
> > custom_configs pointers.
> > 
> > [...]
> 
> Applied, thanks!
> 
> [1/8] memory: atmel-ebi: Use non-devm allocations for of_update_property()
>       https://git.kernel.org/krzk/linux-mem-ctrl/c/4ac6fc45a6295ef639fb4271f13b6b6418c156f4
> [2/8] memory: tegra210-emc: Stop timers on suspend and prevent training re-arm
>       https://git.kernel.org/krzk/linux-mem-ctrl/c/f9b16112e9b1eba14f7572c61a4035c2a67fda77
> [3/8] memory: stm32_omm: Depopulate child devices before disabling clocks
>       https://git.kernel.org/krzk/linux-mem-ctrl/c/830695c2f589b6bd56a32ae32c4dae3145099d7f
> [4/8] memory: stm32_omm: Fix double FIELD_PREP() and clamp for REQ2ACK
>       https://git.kernel.org/krzk/linux-mem-ctrl/c/6ce17de330cb9de9818ef0922c45b1c176f71596
> [5/8] memory: stm32_omm: Avoid division by zero in req2ack calculation
>       https://git.kernel.org/krzk/linux-mem-ctrl/c/36d97e4777f672d9882f6b09141e6f301b23b490
> [6/8] memory: stm32_omm: Shift and mask AMCR value in stm32_omm_set_amcr()
>       https://git.kernel.org/krzk/linux-mem-ctrl/c/5f0dfd303c9f0c5d6e6efcf9681272f6e063c15c
> [7/8] memory: emif: Avoid __fls(0) and underflow in of_get_ddr_info()
>       https://git.kernel.org/krzk/linux-mem-ctrl/c/f438dda7268b822caae9f1b2824082d8d663cbb1
> [8/8] memory: emif: Clear invalid custom_configs in get_device_details()
>       https://git.kernel.org/krzk/linux-mem-ctrl/c/9e21906a85bdc79ede434a30ed77f5c42613065f

Superstar.  Thanks Krzysztof.

-- 
Lee Jones
