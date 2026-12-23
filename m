Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798034990;
	b=PShjyM8l3tHT9Lo8StdxpRWbBlfu/eG55j43S/haHtnrA6g3INw6sbpISMljFIsWjApx
	 fQdPoD2XUqPEji12z2pFX5tmLvE9RW2RN6+LF9c3U2O5gqplxSN0DasiaIrGRXmoiP/hs
	 P4WqGcG7sngdI6XNjsKEs0k/Q4DXhmAwCatypf0rG7sbZ8zfYYI1IXKyJbNoSOqydKM5t
	 WQXTfvYmj7CgFc4Ik63N7UP04QuBPTAsD+ux8qeRHZ5xKZ+YXkygjjFHoIiZdiIw6YIlP
	 jKOYOYZngpxfKqD2Oafk9xyfA+6fX5UbwSQKH16jbCGguoGDwtCNx5KJKq6vb8XDb6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798034990;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=CDS0tvK/CUhpCa22S0s8tHP9y//WeUnlsKWoiI0NT3Y=;
	b=5cFcS329x2j2Rjy/iYEQnx/gwEyhvM1lQvPjtZxtlRBDm8yrC6PQToBr+/JNZrG8FM/7
	 MsS/47vv+LCmzIHV5E1x4h1M39E6ozWmsnHbLDEwvO4y663x5RCV0kn3lp0zTsGmN0yvy
	 OdYafaOUdn8JUr70RxE1ZJpUg7UIND9mJMrgYt+ho6cm6XcRB48YciRrXg9dkIt7sj/r7
	 H9w+yYRx3BWjJ4Mlys7HTGyLB2wqOA6aVup/Ly4CZIaVW646H8bBsH4Ga2S8w51z4kvLp
	 lyG1qRyh008CSKbUNYGKMqVVIRhLYfijlGQ+T5tCLb6qmA//gVoBy3EGgKGA4pGa12A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Foc2R4Ij;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97C08606A31A;
	Wed, 23 Dec 2026 14:09:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Foc2R4Ij
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B68A81F000D9;
	Wed, 23 Dec 2026 14:09:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798034990;
	bh=CDS0tvK/CUhpCa22S0s8tHP9y//WeUnlsKWoiI0NT3Y=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Foc2R4Ij4zXqS+9vo+b5TXQ9cet6+M+uX/AlZfTo4trqLruqjHweiF5SgIWKzmp8p
	 pFqYgaf8IkQAdFhbk11i8apyXYp1/JKMibDmMiOurheaj89QNJKUBOAcqLT8fx7jfH
	 hTAzmBAVslp6gRV108oWXzbKasZAq0t1UF837GFEqhB9Nfn5QFFgKHqxPnRdhaL62h
	 F7bzXv/8/DWzQRTFiQahB+4+wpYLRj86Kg8urxcpxYVaC8Yz+VGYytPUaA+seCS0aD
	 6Iip1ieQaCZwc1QwJBVfeBOMCNxwaNEekAsP2HJvMczaQVbI6HF4mWFPG3udKq70Yf
	 TACQe47PKYs3Q==
Date: Wed, 23 Dec 2026 19:39:43 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: zhaofeng2 <zhaofeng2@cmss.chinamobile.com>
Cc: Vinod Koul <vkoul@kernel.org>, linux-phy@lists.infradead.org, 
	Thierry Reding <thierry.reding@gmail.com>, linux-tegra@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] phy: tegra: xusb: fix OF node leak on lane probe
 failure
Message-ID: <ayvV3TQQtrPDr5Nv@debian>
References: <20261109074711.1751-1-zhaofeng2@cmss.chinamobile.com>
 <20261130021449.537-1-zhaofeng2@cmss.chinamobile.com>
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
In-Reply-To: <20261130021449.537-1-zhaofeng2@cmss.chinamobile.com>

On Mon, Nov 30, 2026 at 10:14:48AM +0800, zhaofeng2 wrote:
> From: Zhao Feng <zhaofeng2@cmss.chinamobile.com>
> 
> tegra_xusb_pad_register() obtains a reference to each lane node via
> tegra_xusb_pad_find_phy_node().  On success the reference is
> transferred into the lane (lane->np), and the disabled-lane and
> phy_create() failure paths drop it, but the pad->ops->probe()
> failure path (e.g. tegra_xusb_lane_parse_dt() rejecting the
> "nvidia,function" property) jumps to remove without dropping it,
> leaking one node reference per failed lane.
> 
> Drop the reference on that path, mirroring the phy_create() failure
> path right above.
> 
> Fixes: 53d2a715c240 ("phy: Add Tegra XUSB pad controller support")
> Signed-off-by: Zhao Feng <zhaofeng2@cmss.chinamobile.com>
> Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>

This one seems like a better fix:
https://patchwork.kernel.org/project/linux-phy/patch/rc-b1-20261126-vc-166-f94c6693453a@gmail.com/

- Mani

-- 
மணிவண்ணன் சதாசிவம்
