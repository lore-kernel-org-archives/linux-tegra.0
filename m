Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796649088;
	b=LTUkbht+jm+DgadaRZZcRg80qxHKstoPwmeqllYxSoKC7lai13c0YlRjANp9nBWyukGi
	 JSZW9x3SM/opUm6Gu3d5P3o4WwvMdbdMf71pWmrJQM/SfcRISJJzNIYngtjCaafxIulbN
	 34evR96mNleQtBQqpWVrOTc/8WB5NXGisurqJzsNuRLEqxJmuu7UJDQSOL1UDp6XB7MLD
	 /+G/a37u9nTNIzAtw7J7ANFkkz9oPFC/3EY0T7f0B3xOZa3gOuQ/AOIOAxeL/msu6zKOV
	 LvUllLq/s+vmfab/zGKJC15vQXYNmoBBm4hlCIW46M0B9p7YB6dcFxb+a/dNG4r91Xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796649088;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:Content-Type:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pJu5pbgQPVM/p8xVJ3F7Ywrn/N4Set1KCJ4DGZz7bb4=;
	b=KpjQ0IHPEI9yWVcmq4fzY2WZEwoUqmRll7gQe2HWfvYvajODDIowUW4OmfoHZ7PSKGCC
	 l5J8G5QuzuOrd2/V1GDVPIYMNonXXSM/RBgop25yQ1XTihOMBcsN6CL3qGwIWL+G2GhDk
	 bKfd/tZnbzOFD1Z7kaVJ0hz/lU9pNyp21vm/eJH59PhyCRL3M7SVWdKr794/3LJR/W4Up
	 3sUIqxBO5IQR0ouZKpRrbgG8y+E2SQYkrjmDpdFMgVKXyF1Psbn9v9on/jw1Adx5Og2BB
	 YDl33vmdIN9THOxi6UMFz6O7rzRvpRRplbjpBPVC2jgLyUirMnh5Rw3UnkxYNp18sVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xr9wVsyo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 763A9606A31D
	for <linux-tegra@vger.kernel.org>; Mon,  7 Dec 2026 13:11:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xr9wVsyo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EC9071F00A13;
	Mon,  7 Dec 2026 13:11:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796649088;
	bh=pJu5pbgQPVM/p8xVJ3F7Ywrn/N4Set1KCJ4DGZz7bb4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Xr9wVsyoUl0+IOwJZ0JAHn5qIhZfBkRI85n4PBOd1io5YpQZQUPhHdBBmBIaTFzN1
	 nns6PjSllXidntflDErH6/Mac33+AT4yKAYFKMR6qS0UEQLhsu3/TbEFKeEwKUii9v
	 2TlMFlzOlgaIMcyJLzdtIyE9P9WF/9zDHSwDd3tHqzV3hfGVzviFbmB+iswABQyeEG
	 lLeRSl3xYSXOScEbDTOxAJ5yb5I4bunmxQyUtnOM8GTyuhOx4W/Jj1amZagTQLuwK5
	 tyecKF2Y5IT+P7rbaJmwLNE6PkPJ3P3ZSpVX7kIpOqRkJKO1nGd8wRXYtMPm4TCPlS
	 PHsdkED7m4Fhw==
From: Thierry Reding <thierry.reding@kernel.org>
To: arm@kernel.org,
	soc@kernel.org
Cc: Thierry Reding <thierry.reding@kernel.org>,
	Jon Hunter <jonathanh@nvidia.com>,
	linux-tegra@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: [GIT PULL 3/7] soc/tegra: Changes for v7.5-rc1
Date: Mon,  7 Dec 2026 14:11:14 +0100
Message-ID: <20261207131120.1407443-3-thierry.reding@kernel.org>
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

  git://git.kernel.org/pub/scm/linux/kernel/git/tegra/linux.git tags/tegra-for-7.5-soc

for you to fetch changes up to 50bb5ba8510230aded2d4b2b327b85aad2b577e3:

  soc/tegra: fuse: Replace chan->device->dev with dmaengine_get_provider_device() (2026-12-07 02:19:11 +0100)

Thanks,
Thierry

----------------------------------------------------------------
soc/tegra: Changes for v7.5-rc1

This contains a couple of minor fixes for the Tegra114 speed values as
well as API updates for DMA engine.

----------------------------------------------------------------
Frank Li (2):
      soc/tegra: fuse: Use dmaengine_desc_set_callback()
      soc/tegra: fuse: Replace chan->device->dev with dmaengine_get_provider_device()

Patrick Fischer (2):
      soc/tegra: fuse: Fix Tegra114 speedo fuse offsets
      soc/tegra: fuse: Store Tegra114 CPU and SoC speedo values

 drivers/soc/tegra/fuse/fuse-tegra20.c    |  5 ++---
 drivers/soc/tegra/fuse/speedo-tegra114.c | 16 ++++++++++++----
 2 files changed, 14 insertions(+), 7 deletions(-)
