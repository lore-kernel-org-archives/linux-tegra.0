Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796649097;
	b=vLgmklgWoRFxiZxqsac63eG2kP6ZRjq6aG8UPa4WpwO8QNoFY+5BI+3vQJGseDnBRDmt
	 auW+T7EpjrUQEm5l2WAtVYjehdM19Aou+yr0YWFG3clS+kpA8NcPpAtUVXUDrAEI11rvs
	 WJWoqDpll8GsQCMZEnqMv2pCg+ZbDrUkSv3nhmvS0dSDWdcy9vDUSXKlPMLSgY+0IBRyW
	 uFuQ04Q5A11w7KmtHJTDLN6HqCX90zM42CWyXSrPGb+XoxFeRSSF3Isezh2CMO/Z/UoNG
	 LXe2lQfzGUNYW4X8WSRgKsZbEq0EnjD+HZ6JP2Jl9AZ2gVGeNTVufTrpGgdxyGup6Yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796649097;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:Content-Type:MIME-Version:
	 Content-Transfer-Encoding;
	bh=TTwXDEl3Y2i5WhdDyiVoQKzo1SYOCK/J8E3GrznBoMk=;
	b=HsevfuGt6fh29W0EF9fOa5GCoHHSSatDzExdVfj0zVqk/h1MAEs+lSWwNN+DY+EnojI8
	 md8WGxslTBUIbXamns3ghxX+Zxc7kHjjiKEDwlJqObILPLeoZ6R0Z6z96MfctoUdBLDrd
	 DPPvp4Uk0UmT3tq9JikEZl+KQ9b3PPTAAL+G6FM3ssLjrXpTIStfOe2AfMwN1AKfitdc3
	 sQNvbMBGQ4JXEAKC4dqTTpa4MsrckdGwaQX+DXgNKSEWtd/QYN3VMJEbl+lhXRihveoc1
	 m5zAdKZK9H4aZqDdUbq1kBChMARf2csD49FRH54ESSUipRiHH9KWM6t2Jhs3sJt+Daw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T+dhkuAv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A2A1606A31D
	for <linux-tegra@vger.kernel.org>; Mon,  7 Dec 2026 13:11:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T+dhkuAv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 34BCC1F00A11;
	Mon,  7 Dec 2026 13:11:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796649096;
	bh=TTwXDEl3Y2i5WhdDyiVoQKzo1SYOCK/J8E3GrznBoMk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=T+dhkuAvLgtnjwZYbTXx7d/HHfHcLRub0jrhr76K9jR8avLMvw3OH+4UQokzv9iaL
	 HXyfHvD2oeOWSxSIPo4ba/J2kmn+9YnARBE8/uA2Y9y3HBtpoPCBp5kTv6J4EjTdBL
	 tKJyQ1nawFvImtiq8lcI6FMJxtFgwPFFdrTyCLxcv+t6ZcuscXew5A33jammFi/arW
	 JNuqrYsOAxKuVO5iJLdp7o7oEfA7ZBiYyL1ygrNXrv7DqBICnzOsq4SepDczsL2qds
	 PoJgzTz/vZ/gUrMH4w0s9akBbavutvznTVN7cWb2NXdaRmtukS4APmVU/Owgp0ig+1
	 iq1RPvCvhanlg==
From: Thierry Reding <thierry.reding@kernel.org>
To: arm@kernel.org,
	soc@kernel.org
Cc: Thierry Reding <thierry.reding@kernel.org>,
	Jon Hunter <jonathanh@nvidia.com>,
	linux-tegra@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: [GIT PULL 6/7] arm64: tegra: Changes for v7.5-rc1
Date: Mon,  7 Dec 2026 14:11:17 +0100
Message-ID: <20261207131120.1407443-6-thierry.reding@kernel.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261207131120.1407443-1-thierry.reding@kernel.org>
References: <20261207131120.1407443-1-thierry.reding@kernel.org>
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
Content-Transfer-Encoding: 8bit

From: Thierry Reding <thierry.reding@gmail.com>

Hi ARM SoC maintainers,

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/tegra/linux.git tags/tegra-for-7.5-arm64-dt

for you to fetch changes up to db88ac9ed4ef45e35b1868b35ea5faca4a6d073c:

  arm64: tegra: Enable and mark the Tegra264 GPU PCIe controller as ATS supported (2026-12-07 00:35:48 +0100)

Thanks,
Thierry

----------------------------------------------------------------
arm64: tegra: Changes for v7.5-rc1

Contains two changes that enable the integrated GPU on Tegra264.

----------------------------------------------------------------
Mikko Perttunen (2):
      arm64: tegra: Add node for the GB10B GPU on Tegra264
      arm64: tegra: Enable and mark the Tegra264 GPU PCIe controller as ATS supported

 arch/arm64/boot/dts/nvidia/tegra264.dtsi | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)
