Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796649094;
	b=cAbNStKgPE5ifwFTuADaJGtcBFX4CWIhbgPtJJGkpxkzs7kayQXCiRLy1+lYJL/gLVzm
	 SzEbqVsdAKLia19gs9oPDoAsBQ4OSLsBf2DFRJ4RSOrnIUot0d4oQ74lNnYriRD3f1RB+
	 gL0ZJpjagRW4m6mTJY+lR2RWT9vEf5fBWgmv6n3KQl1ARWGmTVqklCS5ChfOa4h+nSYCX
	 tMgLeY8O6t186n+jV4SuKj3g8HdzqOTptl4X7Fhqq9VrHGk+oVERilWOLwGXdCvLPYW41
	 8puPFK8H6F/qM3kWSYH/Hnsue+YGzT8IWX4AQuY6O+HDIM5QMszZZ88lmr36mUV14NQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796649094;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:Content-Type:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Ahhp2Cx3KXfo3sa1uXGBOKUStVpblelH8VJMs9eDzFc=;
	b=UZg2uiacPbMjg8D5zO6vR/lpBNo0XFWjwuqQeC6V2zBjvlLgQ4OtHbWHIa/3FgFvXnJ6
	 mMTgY7uH5gRvAYoPFc7idcHIhHb56epunMEkK9t/cWqY+TkLXbXzhIoih8Wu/4QonH1IU
	 cHJrNnvIxNm28Z65VIKqFwZTlifoBNJkAXbD5F6AYBGXjrfKX3tB+BnDox31S0dFXEWqy
	 BepERjkb12zoyv0s+iC0oLaB/060tiLKCZALpnoep153TB2zNzeFzw4rC/c+G54xmCQ7v
	 TnloIsTO3H7/LR3ZwWBE1CC3nsO4oPKUluqdu1V8CCcmY945GITCiX8ET4/UJswCk3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="BSgaqi/p";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AB9D606A31D
	for <linux-tegra@vger.kernel.org>; Mon,  7 Dec 2026 13:11:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BSgaqi/p
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 666651F00A1F;
	Mon,  7 Dec 2026 13:11:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796649094;
	bh=Ahhp2Cx3KXfo3sa1uXGBOKUStVpblelH8VJMs9eDzFc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BSgaqi/pLtJcZ8iONRWgi3grOuiKWHzV+2+X0vhUYLXzqLuMM71f7A1NJWIChumkR
	 zDI1bw5hvyOsc+pthrclufTm5sLebGzXgQH3o6DHcWO1VaAv8/auIM/FDv98qz2tW7
	 1xzO3daOA5tAlrTErMrTV0WXPT562jZb0fhLI5Gp22v9iaWB5f024XwWOajq+ELccm
	 3PkD4wkS+TvKJhGqZ3ROAGhs1tH6KCiJ8ckqc6RHs2Js+c54H+EXNofyV3FZ0zQ03G
	 2Mhm6ON2Ko+7cjkaS8ENcUJ67Xgn0NxGecEXVBDu1pjHtwUsEBhaNvqwoEmqkHWIjF
	 WVwKURTDWL5FQ==
From: Thierry Reding <thierry.reding@kernel.org>
To: arm@kernel.org,
	soc@kernel.org
Cc: Thierry Reding <thierry.reding@kernel.org>,
	Jon Hunter <jonathanh@nvidia.com>,
	linux-tegra@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: [GIT PULL 5/7] ARM: tegra: Device tree changes for v7.5-rc1
Date: Mon,  7 Dec 2026 14:11:16 +0100
Message-ID: <20261207131120.1407443-5-thierry.reding@kernel.org>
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

  git://git.kernel.org/pub/scm/linux/kernel/git/tegra/linux.git tags/tegra-for-7.5-arm-dt

for you to fetch changes up to 9815c9492497d24040eee06aad40cc4c10746cd8:

  ARM: tegra: nyan: Enable the 32 kHz clock for the Wi-Fi module (2026-12-07 02:24:30 +0100)

Thanks,
Thierry

----------------------------------------------------------------
ARM: tegra: Device tree changes for v7.5-rc1

This contains a single fix for Wi-Fi/Bluetooth probing issues on Nyan
boards.

----------------------------------------------------------------
Volodymyr Chapman (1):
      ARM: tegra: nyan: Enable the 32 kHz clock for the Wi-Fi module

 arch/arm/boot/dts/nvidia/tegra124-nyan.dtsi | 3 +++
 1 file changed, 3 insertions(+)
