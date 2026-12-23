Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798030017;
	b=MmXhumuI5w4A7Lr1kFumJH1nNKj8EuXGeavFwUyiP80c5d6C/spAxbLT5JI4794d9Xk1
	 0aAx7y+jrWMU+3ak2bZOzgcthOPU4Ypo9VD0bv0oavTz3r30QqhGkbFMAZ82ZPt+nMA+1
	 IWub/yqZA/Jjgu2IUPlVBKQYHtXh3F8kequcMORwu3ECCHLnI5zzNUPdT84PvWU3gy+fD
	 8FXWNCWrVzZhXWSJvUnyBDaGCn6Ia263mlzPNRZT+3i/wj52Tl+SYjrvyoS2/xXbnqFN2
	 /VZeobIE/XUA+ASmW/5/MkyaNOF0J4xJlfh901IJWGIlUh+Q6UdrRE8SLNUApiE6qhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798030017;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=dBWI6t1yc51z1syIDP72kKaSz39nJiaMvzMPYPT06nw=;
	b=yfzoLJ3zolf0VG2bi/Y3hm7122WSk4puK7qGPkTt3wucGkk1gKulETfZdgtc3fibivEV
	 vmo595/OJ09b8C/zTS7KTfYmoelvaxl2fGWxwyVIRfmMhnWmiM99+Zpnh4rL2yB24Sd7t
	 JRGF6O3GmCV3CDtdwk39FRWl1eK6UvkrKom/nc6OPcTo9NsPdpohM8UCWZy3c9bmQ0rja
	 nUzYJLapd4hVb64/iCXMOqneKoA+fl5p86B1pWp7EHr5iyJcb2oF7C8rDTeLSnc63ZAY0
	 I2vFg/RdEx47c119EAK208sn+K9X4rckmoTrDPCXOQd52JUEWTLrqryHH8Ip+LFbysQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O2OnMjRZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F33B606A31A;
	Wed, 23 Dec 2026 12:46:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O2OnMjRZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B9C8F1F000D9;
	Wed, 23 Dec 2026 12:46:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798030017;
	bh=dBWI6t1yc51z1syIDP72kKaSz39nJiaMvzMPYPT06nw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=O2OnMjRZHLSXGzpyzdXhgGQlfPdHdXmYWUYRFI7XXjdD76HP+X14OyS4xYMZluz55
	 d8H860QFEa1QwiATVqIn/N2wAx6zQv2ralryUeZ8oAZWur9OeBKus7fTX2mfnNj/Gc
	 FQdhrn1cxZkJqp/04DU2SbsZXoz7u3LpRYGZZRtstwWluw9EK7zQZwXoaCMtY18u/q
	 P8CDKMR0B33kASW7MUrJAX6WYGjzr3o96ghcJB9JmSZD5VmpGROR8HNGRWjqu3pCvh
	 RELvb/gryOuCGvZnFhA/D7PqHbOOuWfosJWjrn4VBCVOEvZpFL8RzwD1f6C/Y4mm8j
	 NW0crD6X37q1g==
Date: Wed, 23 Dec 2026 18:16:49 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: Yige Jiang <yigejiang86@gmail.com>
Cc: JC Kuo <jckuo@nvidia.com>, Vinod Koul <vkoul@kernel.org>, 
	Thierry Reding <thierry.reding@kernel.org>, Jonathan Hunter <jonathanh@nvidia.com>, 
	Neil Armstrong <neil.armstrong@linaro.org>, linux-phy@lists.infradead.org, linux-tegra@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] phy: tegra: xusb: Fix OF node reference leaks in enabled
 pad setup
Message-ID: <ayvCfbVfMOZa7bGD@debian>
References: <rc-b1-20261126-vc-166-f94c6693453a@gmail.com>
X-Mailing-List: linux-tegra@vger.kernel.org
List-Id: <linux-tegra.vger.kernel.org>
List-Post: <mailto:linux-tegra@vger.kernel.org>
List-Help: <mailto:linux-tegra+help@vger.kernel.org>
List-Subscribe: <mailto:linux-tegra+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-tegra+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-tegra+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <rc-b1-20261126-vc-166-f94c6693453a@gmail.com>

On Thu, Nov 26, 2026 at 11:59:07PM +0800, Yige Jiang wrote:
> tegra_xusb_pad_create() looks up the node for an enabled pad and passes
> it to the SoC probe. The pad device stores that pointer in dev.of_node.
> Neither the probe caller nor the pad release callback drops the lookup
> reference.
> 
> Give the pad device its own node reference before device_add() and drop
> it in tegra_xusb_pad_release(). The caller can then put its lookup
> reference as soon as the SoC probe returns, including on error.
> 
> tegra_xusb_pad_register() also looks up the "lanes" child. The PHY
> provider takes its own reference to that node. Drop the local reference
> after successful registration, as the error paths already do.
> 
> I used an AI coding assistant to trace the node references and prepare
> the diff and commit message.
> 

This sentence belongs to the comment section (after ---).

> Fixes: 53d2a715c240 ("phy: Add Tegra XUSB pad controller support")
> Signed-off-by: Yige Jiang <yigejiang86@gmail.com>

Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>

- Mani

-- 
மணிவண்ணன் சதாசிவம்
