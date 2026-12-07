Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796649091;
	b=s/lO3KNUZ3yOIYJdX5N9Cg8TbXkZUDAqfJfRhT+feo1ssrqcicRbAg6AKeAFifGSt7+W
	 9UOI0Fi9JroeIyR5B+AA/h6CdB2xmcRVXWgZM6i3syVq5Z9N0NiV80OCpMmTBdHTpOA75
	 A1iBTc3/2nKpvkvgYBR1u+qExOeYU2zc3NTtaMcuYNPm09ygBllk6CHpBkOzuL3ACieCb
	 IXBzzXpD/KpOOlFWYtzFfYImjYsw24usaA1pKpU0qMnbp688iRH7/XbTKqjWcCplaXEry
	 22ECXpDPWnbHYBhpqwyV5sy87MbdLk0r5pJKMnfzTzm4V39hYzuApAWy7EUxcy0Jkag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796649091;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:Content-Type:MIME-Version:
	 Content-Transfer-Encoding;
	bh=54RupgLvTPSf+7mcRZqnwEvkDRyERnW2Wo4RRoy3U4s=;
	b=gHZGRVwGcPVgtfx0/uuZyY4OMIFp+rxmOOgu4LcH4jMZkPsok2EP71ppRQOQYE6Stcn9
	 5h20Ctknk5kO5Gsx7bt95w/Utm1BSRVrrmAPS1z78abo2XNAW87wAv8kSHCP4aCw+77BT
	 5xk3Slxo45w+3XRmVGsQ9QVQNPzo38XIb7RIhy/X2Cc3W4i5x9+rJbhFhMXLnqZhrvaEp
	 fs+GsFL5lLgPBphyXO1T3lAWTbuXZITxdRZwXA0bIqUCAhJhtgmeMw2m0MoGtseXRkf9R
	 b1HI2/Tv+yNovWd5h9neStl3YFnuFFONGRQgAyzYyZWUfQHNcgB1ce4o0e1yJSYC3tQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dujr9n2T;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49F90606A31D
	for <linux-tegra@vger.kernel.org>; Mon,  7 Dec 2026 13:11:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dujr9n2T
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 923391F00A07;
	Mon,  7 Dec 2026 13:11:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796649091;
	bh=54RupgLvTPSf+7mcRZqnwEvkDRyERnW2Wo4RRoy3U4s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dujr9n2Ts5Jevy+DBT8290OPB6GllId1+eWidSYaNnEZ5gSL5vJMZ44EN2W/Pgk03
	 /SOCig8E2q5NhKsZOH6xdQIvcsT1CoVbEI9R+uL3+c5puI/hsntogLSUGMIWMaM04/
	 XMg8Y+cpP73pd6IQ7L6z7YDH5etOhaoD85NhV25sPsBWNSOGtbnMHDKm8JiwHZ/A3K
	 j1pGBtA6NEfuky9VjB5mOUbLvZzFU4RSK2zyUxD555w1cML7Lrn2etmx8zbUKV5AQn
	 x87AruunMXBvMD6ZpFgyseYma71oVk20wMrMeFU8Eu6H0/gM70m3sPmMK86vNpqOQy
	 G2/fth53a9aDg==
From: Thierry Reding <thierry.reding@kernel.org>
To: arm@kernel.org,
	soc@kernel.org
Cc: Thierry Reding <thierry.reding@kernel.org>,
	Jon Hunter <jonathanh@nvidia.com>,
	linux-tegra@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: [GIT PULL 4/7] firmware: tegra: Changes for v7.5-rc1
Date: Mon,  7 Dec 2026 14:11:15 +0100
Message-ID: <20261207131120.1407443-4-thierry.reding@kernel.org>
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

The following changes since commit d7f941a094a46f0e1a6da345055d227a2b36d116:

  dt-bindings: firmware: tegra186-bpmp: Add Tegra238 BPMP (2026-11-27 15:18:43 +0100)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/tegra/linux.git tags/tegra-for-7.5-firmware

for you to fetch changes up to cf747c0738cf704adaec5cefb3a5027c166f20f9:

  firmware: tegra: bpmp: Make atomic_tx_lock a raw_spinlock (2026-12-07 01:07:01 +0100)

Thanks,
Thierry

----------------------------------------------------------------
firmware: tegra: Changes for v7.5-rc1

Tegra238 BPMP support is added along with a fix to make the EMC clock
uncached since it's controlled internally by the BPMP. This also
contains a conversion of a spinlock to a raw spinlock in an atomic
context to fix an issue with PREEMPT_RT.

----------------------------------------------------------------
Johnny Liu (2):
      firmware: tegra: bpmp: Add per-SoC EMC clock ID
      firmware: tegra: bpmp: Add Tegra238 support

Thierry Reding (1):
      Merge branch 'for-7.5/dt-bindings' into for-7.5/firmware

Waiman Long (1):
      firmware: tegra: bpmp: Make atomic_tx_lock a raw_spinlock

 drivers/firmware/tegra/Makefile |  1 +
 drivers/firmware/tegra/bpmp.c   | 69 ++++++++++++++++++++++++++++-------------
 include/soc/tegra/bpmp.h        |  3 +-
 3 files changed, 51 insertions(+), 22 deletions(-)
