Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798043048;
	b=JOilz8Zrs8qsy527TLp/QsLpxfTRp5WCoWLU52CNXPtB7UMP1+UYuQrKDN/RbQwkZPw3
	 tw2TYouaZlYdujwhFGJsd3ReTLBj4vcbrJ1oA6JhXdL3racTCrP1YQDUYReLU4zt6Mf6x
	 opyH8Jrd6grgxudrAiz4ezpBSwpPCj1PGqIqGxv64MMQOmwRhiI2hSiqimx3f1V0XpoXx
	 i8Xed78H9nAygwk5ISN58iFo8aMQS57QXcrUVWHPwIcit8V01BDUFOvQSCwsvIeXFivgQ
	 tijgvOc+BfJbo8g70yT+EGCqUlWmEvltJ5SJBwTXjjAbXrM8eo6IoDR9XDJiSnFBzjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798043048;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=pZ2fDL62Cd9+DeVUoW3H68+lgPYu+p9Vtq/dHpOimj4=;
	b=RF3srZOwrocskqY+o4hDkLooO/gXPprowSESBfCWBw14lTcHnOAOaUqtZnpOndFb4bg/
	 8HknbPwQ76VKlg8MZR3jRd5q1eGkiJ2+Jw2nS9tXe0XW6BSXPtSBZaKSOrVht3rnoUM61
	 7XdTdLQQI9/4zlH+kWWXMtrZ4+iv800YAPYplgilEIOjh4ZIsI4fmbqtfat/pRdCkaokb
	 ciJt5kK4oPdeG+gay2Nm8R9JWOU3W3bdzhkGmuBc+Ns4vpKq6jVs0ZnTlN3BfLyfhZAAh
	 /rOO56CrbHj8LXhoFyhdTzpFaFOQ+svvBxQPG7qlPcYEPjo27WQpfOm69BaLooKD51Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QoH00BGr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB6B4606A31A
	for <linux-tegra@vger.kernel.org>; Wed, 23 Dec 2026 16:24:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QoH00BGr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 523931F000D9;
	Wed, 23 Dec 2026 16:24:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798043048;
	bh=pZ2fDL62Cd9+DeVUoW3H68+lgPYu+p9Vtq/dHpOimj4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=QoH00BGrPx7iE6kaQ+LcYAj3E5e3oIyVuQZ2AnjwfC/glpArnVKQsBqwZ1uT1TOpB
	 4EriURwie0L9aqIsECFPp4l1Yg8UFjYeyumdcN3Ps24vlizI5EVEmJ0dOJiNwr2U65
	 r723J9VjWNDNmMN0UA/288FUSceCAGh/neRfGN8G0pJjcswcI9NHMpJf9hohoWYc1G
	 7dbND9GykH9NQ5mNZrGCcoW/yLcxGXfONYpCrXw2jFxjbom5aq7LFWAZgOg+zvdijV
	 hCo6UeyV526o4lWByQZxl1+n+c0ajtAJeqtY3zHRwogBhMDxfjHhogMO+vxOYDsloo
	 /oYzTGODauZxA==
Date: Wed, 23 Dec 2026 21:54:01 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: Jon Hunter <jonathanh@nvidia.com>
Cc: Thierry Reding <thierry.reding@kernel.org>, JC Kuo <jckuo@nvidia.com>, 
	Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, 
	linux-tegra@vger.kernel.org, linux-phy@lists.infradead.org, Wayne Chang <waynec@nvidia.com>
Subject: Re: [PATCH v2 0/2] Update USB PHY fuse calibration for Tegra264
Message-ID: <ayv1jPiKUkmijigB@debian>
References: <20261202-tegra-phy-tegra264-v2-0-2ef15ed73f2c@nvidia.com>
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
In-Reply-To: <20261202-tegra-phy-tegra264-v2-0-2ef15ed73f2c@nvidia.com>

On Wed, Dec 02, 2026 at 02:52:16PM +0000, Jon Hunter wrote:
> This series adds additional fuse calibration for the USB PHY on
> Tegra264. The first patch simply adds the definitions for the
> additional fuse registers and the second patch updates the Tegra USB PHY
> driver to use these registers. Given that the first patch is trivial and
> there are multiple subsystems touched by this series, it is probably
> simpler to merge both via the PHY subsystem with Thierry's ACK.
> 
> Signed-off-by: Jon Hunter <jonathanh@nvidia.com>

Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>

- Mani

-- 
மணிவண்ணன் சதாசிவம்
