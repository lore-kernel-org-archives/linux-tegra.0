Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796978951;
	b=e0x/JNIHp72gbZsu+vL2Wqhsu8tB4drTouJ6y0A5s/MP1N/Y+9TYlsVuWuU2WslUJkKI
	 DBpGYQnkNnW4qBdE/ElVOOWSov1PbJcy7vM6hxl3YnpJGJrjntiWIvuFIww+XNnFlSbTT
	 Kb1LTWLAa/PtYGbWxvuX2+luC+CygTgebMgbShNMZxQQ+Wc9/PJ1wr4uB3kBvFSqhYd/+
	 fP2Nmp128z5i9lyRR2ps8Ma5vp7EK6Wrou8qhWXbee+lbrjtpsNxHDoqWv50NPFreK3rM
	 Ad57DUPC5zS+bWsjiLkEmPdrlXI80mbwFjVeNx9fSLNK6o5Wa9/RSTQqDMyD+SFaLmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796978951;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=Gj1bJd+b4siXFBWpSDg+iYYgPnqGIWZB61Hu7XfL7xk=;
	b=v537rZLU9/Qnw7n4gA2wlkaV5+fKMul7kKtBxqUiLW3Vtb7K/3G5b/FKI9z+jNKlEf6T
	 14QI5aZ+5BZJul+hmVMbT4dDkfsrnpe9E8W745hzMFnGNsAx+dU1Mt5kIhkPU4aXsJ3RY
	 +4z/4a3DT5UfMAd64K9ULxePyhfTh6UDBEAhsHmMbwMaGRt5LMLykMlS118Gjq7ZEOzXv
	 hu+5CllDhE7M3B9B38wkO3cmVfRSYIjE4P+0Wjd/1ACCgbtdiGNpp+ESBXLH7SyMwPgtl
	 HNB/qKisAxxywxzNPN+o4WWQXV4q6MCNHC2goXxrT8/vli633LJzdhG3EOOQKWx9FUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=bGeZJrf1;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23E3F606A6A0;
	Fri, 11 Dec 2026 08:49:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23E3F606A6A0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=bGeZJrf1
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 97C524E41968;
	Fri, 11 Dec 2026 08:49:01 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 490FE60495;
	Fri, 11 Dec 2026 08:49:01 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 5C83E11ED126D;
	Fri, 11 Dec 2026 09:48:25 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796978937; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=Gj1bJd+b4siXFBWpSDg+iYYgPnqGIWZB61Hu7XfL7xk=;
	b=bGeZJrf1r1xOlrpQxsfmcOX6nTX8f+ieih6pY+g2A5fqyUt8xJoN6uCEoy8CVLQe4kj8sQ
	uj4zGVtBrPRgsl4MckDOWturVFdfelcNZaZ2nzu3DI3a3+8TF+UYvGjy5YVj3GXkn8KV9+
	TrINXgSnMV3CK3Bo8g6vuEmMx7zklRgh2St/m7ysUdrAw8bZ4Uqv4sVZW1mdWLkbo8uOq8
	vUSvG5ebEQpXTvmzmzhI2aR7gef9xwMKeIJmZFOkFKFGWFGKWGnqNmqYkBF2u7oTJWuWv0
	GKdWsbysCiqbauFenK1rxBe4z64R7Coegw3o0Q0txhii9b6ybRXi9eNpK4OtIw==
Message-ID: <3261c7ae-9fd0-47ad-98f7-0acfd77f17ff@bootlin.com>
Date: Fri, 11 Dec 2026 09:48:23 +0100
X-Mailing-List: linux-tegra@vger.kernel.org
List-Id: <linux-tegra.vger.kernel.org>
List-Post: <mailto:linux-tegra@vger.kernel.org>
List-Help: <mailto:linux-tegra+help@vger.kernel.org>
List-Subscribe: <mailto:linux-tegra+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-tegra+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-tegra+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net v2] net: stmmac: Stop the DMA on shutdown of platform
 devices
To: Alexey Charkov <alchark@flipper.net>, Heiko Stuebner <heiko@sntech.de>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Maxime Coquelin <mcoquelin.stm32@gmail.com>,
 Alexandre Torgue <alexandre.torgue@foss.st.com>,
 Roger Chen <roger.chen@rock-chips.com>, Frank Li <Frank.Li@nxp.com>,
 Sascha Hauer <s.hauer@pengutronix.de>,
 Pengutronix Kernel Team <kernel@pengutronix.de>,
 Fabio Estevam <festevam@gmail.com>, Keguang Zhang <keguang.zhang@gmail.com>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
 Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>,
 Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>,
 Romain Gantois <romain.gantois@bootlin.com>,
 Jan Petrous <jan.petrous@oss.nxp.com>, s32@nxp.com,
 Chen Wang <chen.wang@linux.dev>, Inochi Amaoto <inochiama@gmail.com>,
 Yixun Lan <dlan@kernel.org>, Troy Mitchell
 <troy.mitchell@linux.spacemit.com>, Emil Renner Berthing <kernel@esmil.dk>,
 Minda Chen <minda.chen@starfivetech.com>, Chen-Yu Tsai <wens@kernel.org>,
 Jernej Skrabec <jernej.skrabec@gmail.com>,
 Samuel Holland <samuel@sholland.org>,
 Thierry Reding <thierry.reding@kernel.org>,
 Jonathan Hunter <jonathanh@nvidia.com>, Drew Fustini <fustini@kernel.org>,
 Guo Ren <guoren@kernel.org>, Fu Wei <wefu@redhat.com>,
 Jia Wang <wangjia@ultrarisc.com>,
 Nobuhiro Iwamatsu <nobuhiro.iwamatsu.x90@mail.toshiba>,
 Matthias Brugger <matthias.bgg@gmail.com>,
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
 Giuseppe Cavallaro <peppe.cavallaro@st.com>
Cc: linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org,
 netdev@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com,
 imx@lists.linux.dev, linux-mips@vger.kernel.org,
 linux-amlogic@lists.infradead.org, linux-arm-msm@vger.kernel.org,
 linux-renesas-soc@vger.kernel.org, sophgo@lists.linux.dev,
 linux-riscv@lists.infradead.org, spacemit@lists.linux.dev,
 linux-sunxi@lists.linux.dev, linux-tegra@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-mediatek@lists.infradead.org,
 stable@vger.kernel.org
References: <20261210-rk-dwmac-shutdown-v2-1-712cef3a9764@flipper.net>
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
Content-Language: en-US
In-Reply-To: <20261210-rk-dwmac-shutdown-v2-1-712cef3a9764@flipper.net>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3

Hi Alexey,

On 12/10/26 09:42, Alexey Charkov wrote:
> Close a running interface on shutdown, so that the DMA stops before
> kexec hands its memory to the next kernel. Do it in a helper shared by
> the platform glue drivers, as none of them but dwmac-sun8i has a
> .shutdown callback and nothing else on the platform bus stops the
> controller: received frames otherwise keep landing in buffers the old
> kernel had posted, until the next kernel probes the device and resets
> it. Leave the PCI glue drivers alone, as the PCI core clears bus
> mastering ahead of kexec.
> 
> Don't rely on userspace taking the interface down first, as kexec-tools
> does by default but not with --no-ifdown, nor an initramfs loader that
> issues the kexec syscalls itself: on an RK3576 board with the link up
> and LAN traffic flowing, the next kernel then fails to unpack its
> initramfs ("ZSTD-compressed data is corrupt") or oopses later, with
> frames sent after the handover found in its memory.
> 
> Leave an interface armed for Wake-on-LAN alone on power-off, as closing
> it detaches the PHY and asserts its reset, while a running DMA is
> harmless once the power is cut.
> 
> Hook the helper up in every platform glue driver, and call it from the
> dwmac-sun8i shutdown callback ahead of the PHY power-down there, which
> leaves the DMA running.
> 
> Cc: stable@vger.kernel.org
> Fixes: 47dd7a540b8a ("net: add support for STMicroelectronics Ethernet controllers.")
> Suggested-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
> Signed-off-by: Alexey Charkov <alchark@flipper.net>

That's better, thanks.

However I think we should split that :

 - Send to -net the new helper + rockchip using it, as it's the one
   you've tested on.

 - All the other glue conversions should go to net-next in a separate
   patch (once this one is merged in net, then net merged into net-next).

   We can't test on all these and having all of that in one
   patch will make a potential revert break RK again.

Maxime

