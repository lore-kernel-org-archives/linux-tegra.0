Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796811763;
	b=bXqGwV/aSnB8prHZEx7Wt1E2nbrAIUZYB/zqDhY66HS9s7Y25slsg4SXoLWqZP/fjyqY
	 f7xkjw5JMtoGu3HisttyihXRqFtGiSherEylj/BhysSaK0TWh0HNtNKA6g1epDG0aEn8z
	 vQfQLzB/8rCOLnSQcaTLG7cpDnpnuzi/QK4WJEf10tGXJ57Y8iQCEJ3oV5fHfMmVMa60U
	 ekxPuqhjW6seQJWV+LGk2bboNwr73jXEr8B7JxWZlRHlSms/9hc7LgA8xliBanxM7x83g
	 r0nwjUOgyRzutXtQESJvJmOJXJ9BfgihEngn7t0GtYXgX39hAigW5HHN3THohecgEpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796811763;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=jT+aK2u19V6zP/iM6mnUTstid+DCeOduBOB+EA2sLbk=;
	b=vHP7P5PzLi8tIINlKfeZJfPE6bnVu28d40akt5swXHFeQ2tbnoms3S11nlNLj8C7dMD/
	 OLBP5uk12YlTo1Wk/qK6y2GRe3CjZi4yuGH4WApAi7NaUTn5J5wPBdYUmPDse6+w7vYTC
	 peMXzuTn1Y7Kj/Ri5VRiDZQJyeEjaGgt/zD9nBGa3dGOhhZDWC70WMMM0gxa709p8m4Xp
	 FUnZ18i5Ps/3NkMe5Wxuhk6TkoJyPDHvthjsPVirIdmrGM46/MGD9aHZx+iwL1NP0BPd1
	 myDMrCadLVBaSg/frhRtpV61IJ1nvEm1pQOagcxtYPq1NpI8ikonQzOGWyeu+s4IrRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gohDmPgu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id C0689606A31D;
	Wed,  9 Dec 2026 10:22:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gohDmPgu
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 5B6541F0092B;
	Wed,  9 Dec 2026 10:22:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796811763;
	bh=jT+aK2u19V6zP/iM6mnUTstid+DCeOduBOB+EA2sLbk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=gohDmPguMkA0aXgWJkWItxul95YG/5SdpuBQHkwROFsPvgiANEcwgcaUQlj+0B3C0
	 /USQ3LeY8nT6C0e/Nkss7/lhsxwXoIiC6p6Nm4r5TxPX1JrUAgRpXtUYsgWhwOJsMZ
	 jxtVfjD08e1xwNuiS8xVuWqzoBbW2AwRC7CKRRQb9W4IvcmmLtc3pnF7VwqJoAc1nW
	 MdALB0nkNVmkcMgTES4GKWFi+j0RX5hKhG/qKtwWYlrwUuc5IPyOBp/XltqcrRINOq
	 NzjVcdXI4Vm06tKYeS+qr3iTiNqjLKtXVas0HDV9UhgbQlx29MMJA3FPLYYS+ooBVd
	 gl7edB0vRWNzA==
Date: Wed, 9 Dec 2026 11:22:39 +0100
From: Bartosz Golaszewski <brgl@kernel.org>
To: Allen Pais <allen.lkml@gmail.com>
Cc: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@nxp.com>, 
	Arnd Bergmann <arnd@arndb.de>, dmaengine@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Xianwei Zhao <xianwei.zhao@amlogic.com>, Frank Li <Frank.Li@kernel.org>, 
	Ludovic Desroches <ludovic.desroches@microchip.com>, Florian Fainelli <florian.fainelli@broadcom.com>, 
	Ray Jui <rjui@broadcom.com>, Scott Branden <sbranden@broadcom.com>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, Lars-Peter Clausen <lars@metafoo.de>, 
	Paul Cercueil <paul@crapouillou.net>, Eugeniy Paltsev <Eugeniy.Paltsev@synopsys.com>, 
	Manivannan Sadhasivam <mani@kernel.org>, Zhou Wang <wangzhou1@hisilicon.com>, 
	Longfang Liu <liulongfang@huawei.com>, Andy Shevchenko <andy@kernel.org>, 
	Sascha Hauer <s.hauer@pengutronix.de>, Pengutronix Kernel Team <kernel@pengutronix.de>, 
	Fabio Estevam <festevam@gmail.com>, Keguang Zhang <keguang.zhang@gmail.com>, 
	Sean Wang <sean.wang@mediatek.com>, Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Andreas =?utf-8?Q?F=C3=A4rber?= <afaerber@suse.de>, 
	Daniel Mack <daniel@zonque.org>, Haojian Zhuang <haojian.zhuang@gmail.com>, 
	Robert Jarzmik <robert.jarzmik@free.fr>, Paul Walmsley <pjw@kernel.org>, 
	Samuel Holland <samuel.holland@sifive.com>, Orson Zhai <orsonzhai@gmail.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Chunyan Zhang <zhang.lyra@gmail.com>, 
	Patrice Chotard <patrice.chotard@foss.st.com>, Chen-Yu Tsai <wens@kernel.org>, 
	Jernej Skrabec <jernej.skrabec@gmail.com>, Laxman Dewangan <ldewangan@nvidia.com>, 
	Jon Hunter <jonathanh@nvidia.com>, Thierry Reding <thierry.reding@kernel.org>, 
	Vignesh Raghavendra <vigneshr@ti.com>, Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, 
	Deepak Kumar Singh <deepak.singh@oss.qualcomm.com>, Vishnu Santhosh <vishnu.santhosh@oss.qualcomm.com>, 
	Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>, Guangshuo Li <lgs201920130244@gmail.com>, 
	Bjorn Andersson <andersson@kernel.org>, linux-amlogic@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, linux-rpi-kernel@lists.infradead.org, linux-mips@vger.kernel.org, 
	imx@lists.linux.dev, linux-mediatek@lists.infradead.org, 
	linux-actions@lists.infradead.org, linux-arm-msm@vger.kernel.org, linux-riscv@lists.infradead.org, 
	linux-sunxi@lists.linux.dev, linux-tegra@vger.kernel.org
Subject: Re: [PATCH v5 01/30] dmaengine: add tasklet-backed channel BH helpers
Message-ID: <54ffd7x2xcamgi4n2iufwtvjsk76la5ll4u5k5e5lympoenvse@h7mj56m34nai>
References: <cover.1796741955.git.allen.lkml@gmail.com>
 <89d317d0b1fbdcdc7e7b8683f607e59759f09ecb.1796741955.git.allen.lkml@gmail.com>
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
In-Reply-To: <89d317d0b1fbdcdc7e7b8683f607e59759f09ecb.1796741955.git.allen.lkml@gmail.com>

On Tue, Dec 08, 2026 at 07:19:18AM -0800, Allen Pais wrote:
> DMAengine drivers commonly use a per-channel tasklet to invoke client
> callbacks. Add helpers that initialize, schedule, and kill a channel
> bottom half, with an initial tasklet-backed implementation that preserves
> the existing execution context.
> 
> Convert virt-dma to the new API and remove its private tasklet. Update all
> drivers that directly kill or override that tasklet in the same change so
> no stale users remain. While touching the completion handler, avoid forming
> a result pointer from a NULL cyclic descriptor.
> 
> This establishes a backend-independent API before changing how channel
> bottom halves are dispatched.
> 
> Signed-off-by: Allen Pais <allen.lkml@gmail.com>
> Reviewed-by: Frank Li <Frank.Li@nxp.com>
> ---

...

>  drivers/dma/qcom/bam_dma.c                    |  4 +-

Tested-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com> # bam_dma
