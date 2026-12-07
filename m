Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796648704;
	b=l/p9zawTiSUjRBdxKQXKz8Kz789yCZU7owO2uXwVWX4Us7/hTGKuu8QKcgsz/YHseb1W
	 nOQJtfryui9aph+YuYRbvJi3Arfdiseigq08syqqHOS4pJ1pSTNU6tml1dkVeVk3nEQzR
	 uYqazEWS2K1KKjjf7LmaAVeQ4u9NSDPVWDeW1dwEPNuSeQIz6tJ/3egqmtzzSC1RIRmXv
	 sXEFOlMTAEshNMS3gOh60Z9O38iKODoYyolRzKaF2kiQcZ7Otju529sv97iMTpyk6R84n
	 8sOW6t4agxsUlz8S/gbjRqb28hKy6tMnw9vWAdwpiH4oxnIJsmYrWtPk0wVFxvLq2RA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796648704;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:Content-Type:MIME-Version:
	 Content-Transfer-Encoding;
	bh=bNkGU3bxzYO5vct4AEiBHETaNVWDgIsegupydf5bSWQ=;
	b=scrdfFdFkyxHuRqg1BVusBGDLp4otOw98SZHYXSgDgbSC+lhVm0Ag4/aFPNHtQxBMxfY
	 AydBdXjUhZjyxfsVVKXc3pC9gJQbm87RE1aFp0hMIJxvRboTF09m3qmW+NihN06nu3ORD
	 EaaHpP/S8hdJEfHVJIQMDYKJr+mG0muO2r4Mduth6yKceACWL8uGhgO6LsPCLRVPlsmXb
	 /QT8gdOeoldCokuRmxqbNF09t3sS1PT7wuoVKTPvb1fQdz9GLSPgF9QYXPkuPMo1qjKWo
	 +YomIjyOaeUgK2oJc4DjNB3C+GOmxFCg3TCVKutw3v/ecBqWofCW2jimL0rJF7BtLbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LhTp4nWy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25600606A326
	for <linux-tegra@vger.kernel.org>; Mon,  7 Dec 2026 13:05:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LhTp4nWy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6DB031F0093B;
	Mon,  7 Dec 2026 13:05:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796648704;
	bh=bNkGU3bxzYO5vct4AEiBHETaNVWDgIsegupydf5bSWQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LhTp4nWyBKVV+Twirv7CfNcJbEmNlA48WWS8IUQPE9uuCT8dCFOZimL5vG8Gm6V30
	 3cTIJZl3IV5Pt9C9piywPYKgjpM2mFdm7Wh1hcORWoIApRcSpwdb4GVcy4BNygtPZH
	 ZcjeuiIhjO/mpW3JNfxBj4epqyBQtQTue7PTIwzhEvlWqy7UEjNB3YVfbm8NLxZFxC
	 CWe04+xqrYtqGzeDvJV38Ix5UpIO5ejoDjKiBWz9PsnS3UH7VTHmANE8wGu0OpGjYX
	 ctfbY1VTr7zs8jywX3nlR5d7wA9KyUpS0L+tuMmZzA9Oqn6DC8cldq+Fs400z35IV3
	 cFbGEcB9qsnhg==
From: Thierry Reding <thierry.reding@kernel.org>
To: arm@kernel.org,
	soc@kernel.org
Cc: Thierry Reding <thierry.reding@kernel.org>,
	Jon Hunter <jonathanh@nvidia.com>,
	linux-tegra@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: [GIT PULL 2/2] arm64: tegra: Fixes for v7.4
Date: Mon,  7 Dec 2026 14:04:56 +0100
Message-ID: <20261207130458.1402943-2-thierry.reding@kernel.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261207130458.1402943-1-thierry.reding@kernel.org>
References: <20261207130458.1402943-1-thierry.reding@kernel.org>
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

  git://git.kernel.org/pub/scm/linux/kernel/git/tegra/linux.git tags/tegra-for-7.4-arm64-dt-fixes

for you to fetch changes up to 8ba5d858f3477d70ac5da09b7b887e79f5fa6cea:

  arm64: tegra: Override ethernet FIFO sizes on Tegra194 (2026-11-26 11:52:25 +0100)

Thanks,
Thierry

----------------------------------------------------------------
arm64: tegra: Fixes for v7.4

Fix several errors due to missing power supplies for EEPROM chips found
on various Jetson boards. Address range translations are corrected on
the Tegra264 SoC and the NVDEC power domain is parented to the NVJPG
power domain on Tegra210. To round things off, the RX and TX FIFO depths
of the Ethernet controller on Tegra194 is overridden via DT because the
registers report them wrongly.

----------------------------------------------------------------
Jon Hunter (3):
      arm64: tegra: Add regulator for Jetson AGX Thor thermal sensor
      arm64: tegra: Add regulator for Jetson AGX Thor system EEPROM
      arm64: tegra: Add regulator for Jetson AGX Thor module EEPROM

Mikko Perttunen (3):
      soc/tegra: pmc: Support nested PMC power domains
      arm64: tegra: Make the NVDEC power domain a subdomain of NVJPG on Tegra210
      arm64: tegra: Override ethernet FIFO sizes on Tegra194

Thierry Reding (4):
      arm64: tegra: Fix address translation on Tegra264
      arm64: tegra: Fix memory size unit in comment
      arm64: tegra: Remove PCI ranges from VISION chiplet
      Merge branch 'for-7.4/soc-fixes' into for-7.4/arm64/dt-fixes

 arch/arm64/boot/dts/nvidia/tegra194.dtsi            |  3 +++
 arch/arm64/boot/dts/nvidia/tegra210.dtsi            |  1 +
 arch/arm64/boot/dts/nvidia/tegra264-p3834.dtsi      | 19 +++++++++++++++++++
 .../dts/nvidia/tegra264-p4071-0000+p3834-0008.dts   |  4 ++++
 .../boot/dts/nvidia/tegra264-p4071-0000+p3834.dtsi  | 18 ++++++++++++++++++
 arch/arm64/boot/dts/nvidia/tegra264.dtsi            | 14 ++++++--------
 drivers/soc/tegra/pmc.c                             | 21 ++++++++++++++++++++-
 7 files changed, 71 insertions(+), 9 deletions(-)
