Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796648701;
	b=Hbkho3m/R7he5fo63psiSlYVWtZ51CSn1muUMGXJxzk0v+avf75RRSTFiQRBKXolneTq
	 aZwYtDX56jOTP57LHguWjoZP+u5Ub5N6kalpDkeZCmA1lDgh6p4OFiVp++NxiunvyfEqf
	 +Z7A/NZZZBy1j97KtZZyW9KMTU2uQwDEWZ2RAbr0DhrRhqvzsppDMQWYakQCr69CBze1/
	 ifA/sthPk4P+y9i+fbi7lY6OpYcjNriZz72V7q7iyjI1IuqGzVtKCoAr11o65xSgp0Jhd
	 pmH368PuA7UdjBKLUCucz0RMIGCniKXqlx1hzSj11aOoiQr1Rc7dfwPc7xq4T6rBh7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796648701;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 Content-Type:MIME-Version:Content-Transfer-Encoding;
	bh=8NpOU2FNY0xY/LEF/4IH91vpLl9Lqd4RsHgPQ+TbS7s=;
	b=SAIYFgJFpylpyUT5EUHqMUv6h/UK4OA8jGQWF09GePFI2xrBGpAU3tqWadwjR9LgiHwa
	 G4ELFGcuVm4UmRATsYs/zDdOPDKnjpWBIeqbLscgkxI/DgokL8bLyJ2R6ihbwQrHLzb+F
	 vpdb+UCph4ZSm0SRi6iHl6G7eEx1qVMjBiYbpO3k2vpRB5pjOFktQNM6yf4/dGbdRUBAE
	 7+V5WD2QvjTrnR99PdUtNUOY2NE+bbXUgz/kmICROxYpdZR9PL4Hu+jvDouiVSyDBWu5r
	 frty27x05yPQvYXoevVdDiFsurf2fU1DlV10cek7WdVmhGUMHE9I0eoZues508rDJxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gkJ3O66X;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 817B5606A326
	for <linux-tegra@vger.kernel.org>; Mon,  7 Dec 2026 13:05:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gkJ3O66X
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C61161F00936;
	Mon,  7 Dec 2026 13:05:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796648701;
	bh=8NpOU2FNY0xY/LEF/4IH91vpLl9Lqd4RsHgPQ+TbS7s=;
	h=From:To:Cc:Subject:Date;
	b=gkJ3O66XARSjQR4ugHHMyGYRbSNr9H1+r5GNVhEoySIp7ps35o34HHPum6iBBsAcv
	 KLOX9bCYpYMouyYf/uZPWIz2/Q7pmyYoW2kU9uH3ECawzZk1HyAXrA5ZL5BN1tRY+B
	 o0i6vVOx7VoFIbKyC84QQjHSYqtyzBnbo7NgQ1qWef+5wDslLTAfBdK/rRRHc4EL0g
	 zZlxZmoAK5jK2gvE20PaRFQ42f26rtt3RmHCSId0wmRkMruMpBrkBAGsLmi7HCunyU
	 RexONOExMIl+zUYtebC7Au2ZEitShqn/R72/WrPCw8CBhntpYmQ/rZnHkTyT8w+std
	 UMCfpRchO6Q+A==
From: Thierry Reding <thierry.reding@kernel.org>
To: arm@kernel.org,
	soc@kernel.org
Cc: Thierry Reding <thierry.reding@kernel.org>,
	Jon Hunter <jonathanh@nvidia.com>,
	linux-tegra@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: [GIT PULL 1/2] soc/tegra: Fixes for v7.4
Date: Mon,  7 Dec 2026 14:04:55 +0100
Message-ID: <20261207130458.1402943-1-thierry.reding@kernel.org>
X-Mailer: git-send-email 2.55.0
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

  git://git.kernel.org/pub/scm/linux/kernel/git/tegra/linux.git tags/tegra-for-7.4-soc-fixes

for you to fetch changes up to c810a7d641c5daea788fd1e6e88cd9ca6d393006:

  soc/tegra: pmc: Fix NULL pointer dereference in powergate debugfs file (2026-12-07 03:02:01 +0100)

Thanks,
Thierry

----------------------------------------------------------------
soc/tegra: Fixes for v7.4

This contains a NULL pointer dereference in the PMC's debugfs and adds
support for nested power domains that are needed to properly boot up the
NVDEC hardware unit on Tegra210.

----------------------------------------------------------------
Artur Kowalski (1):
      soc/tegra: pmc: Fix NULL pointer dereference in powergate debugfs file

Mikko Perttunen (1):
      soc/tegra: pmc: Support nested PMC power domains

 drivers/soc/tegra/pmc.c | 23 +++++++++++++++++++++--
 1 file changed, 21 insertions(+), 2 deletions(-)
