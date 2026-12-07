Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796649085;
	b=TaN+MCuqvsCXacsQdVB4EHHy4cDtpD6tap26m76PX1e3YBHvQ/ZfkqXyggOUfUEd8HvG
	 TA4Cv9RbgDh4eZ+nUMSqdJhBFr9+aRLX/GVGsHoiANJRW2T4kP4jyN+lU3dUAXwVee1Qx
	 x2M6wmHgCpUIwJ1KzXU1QL2VO5aOh0S7S9at860C0ajS0gbjKX/uxhsDjYaEK0U5RBXkJ
	 L1Qopb5Cz3FJxeIHydlspWJEd7gcEp873pYsZwOmBi10O/hqB6fWGSeesr1knHcFWhekX
	 daD/2rUvjeFa/ad1Lra/Dm35Tmu/2DtdReWQ34B+pUh/M3DclsyHnaRRJHh10i9fq1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796649085;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:Content-Type:MIME-Version:
	 Content-Transfer-Encoding;
	bh=HqVnzOihFcphshHWAOU7mLNKMsKAgnNLrpKEfnVUhNg=;
	b=WbDo2mG7qdFr1vHSX0vDRjwQBJLulKaDKRwum39aaade25yKika8tyx6HsaRsjnSZ5uY
	 o0XG3Tv0NTOnhMok3m0rIvU/Dl1+kq+r++HPrD6VnlC9xF9EFNKCCIoJGDVLYx6D0mNXO
	 zg4+hzNHX2XbxyxznHpiku4RYgwsMg0Jnr0K8Q2X+H24VydqphHXHbEqDKCTY+Mybp3bC
	 A6yobZDTbPVDsbme0B3GGoV/gg8ZVARGoQ18dRnItKN0uW0YcORkzMsvHYpFBSLU3kgIS
	 FpsTJ72F7yM+crwOcs/Gx1t17gU7YAUIpoHg1pr56kpNJkcXEAvmoq400WhpVMhKRzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="XioG/24W";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3715606A31D
	for <linux-tegra@vger.kernel.org>; Mon,  7 Dec 2026 13:11:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XioG/24W
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D3861F00936;
	Mon,  7 Dec 2026 13:11:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796649085;
	bh=HqVnzOihFcphshHWAOU7mLNKMsKAgnNLrpKEfnVUhNg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XioG/24WJhJmFcTDYX9nRlgWiKLjLYrYfLcuaoLeKbkGMsYTjvLJ/NtrUV/PbxR+C
	 ebM5FjeA32VxCDmFyP62avHRlYd3LwgxZPyvj+4e6j0ZhRQBaSFOhSvcCopdD2HOZY
	 060ZW1PMAIVvDQazKyYh1yZEEgFj+71aSkZG80HTMOYVyrjDNebOfiRerZ80Ww7+zy
	 meFvOzWZoJZa8j0ZYNL5HLi8s/Ad4zv99ULb6ew5EWfLTNdKN6Ub35kgs3fX2GtHYI
	 c8+L5Hv5VKlaJue/XuV/ye36JjDCesAjtYE7Gj6wj44/q/CsfPattav1Fvd+FWa7WG
	 O8r271mpH+LYw==
From: Thierry Reding <thierry.reding@kernel.org>
To: arm@kernel.org,
	soc@kernel.org
Cc: Thierry Reding <thierry.reding@kernel.org>,
	Jon Hunter <jonathanh@nvidia.com>,
	linux-tegra@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: [GIT PULL 2/7] ARM: tegra: Core changes for v7.5-rc1
Date: Mon,  7 Dec 2026 14:11:13 +0100
Message-ID: <20261207131120.1407443-2-thierry.reding@kernel.org>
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

  git://git.kernel.org/pub/scm/linux/kernel/git/tegra/linux.git tags/tegra-for-7.5-arm-core

for you to fetch changes up to 80d074abc61b08908d347b0e797c83315d8bbc12:

  ARM: tegra: fix typo "fuction" in comment (2026-12-07 02:00:07 +0100)

Thanks,
Thierry

----------------------------------------------------------------
ARM: tegra: Core changes for v7.5-rc1

Not much to see here. A simple oneline typofix is all there is.

----------------------------------------------------------------
Hemanth Selam (1):
      ARM: tegra: fix typo "fuction" in comment

 arch/arm/mach-tegra/pm.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
