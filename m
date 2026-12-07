Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796649083;
	b=0zpkgPG60W0ti1E8XF00oF+qw2f7kuawQmrXvGfPZMYZb/hTiDUHl5sA6V5T5m4o43HS
	 6kUr/wvQvrEs7yR9vNrC2xcxEpdw+mqHIKqWQ4Flx53xq+zOM7d/gy1jMaTA/f3fKfK7L
	 772F2nNVK7hFQ3intAMigXBDToxY791osxMrF/BOLGwr3iexf2E7Tfg2kB2IXCLcVM8KR
	 Y1m0daFqbspSQV9fCRAg9vZcZyy91YuHC8ASI/HJuf5Wt6I5xu+efrZGuUHhiW8IgApje
	 spe2Q6G3A8+trE8TSxoCVIauy+ZNSoCqyOictGVsqBDMsMz03x247klnKyr4fQl2Whw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796649083;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 Content-Type:MIME-Version:Content-Transfer-Encoding;
	bh=jZE/EyZTZEIXbgiOarshPj71QZqmCV72WrOdLdJ6J7M=;
	b=FJWVNdmRcEN78YlRKjvBkJ/l6OjdC45hUV0NOne4YIgx1qrXsooU3zUC7ujwyhW7OEUg
	 zUEVb3RhhCnt/0GWxgaRTGgYTPk/dC0Zvu8erkt8KL60fFVfVt6LExtvxYvj/IhYPcgMH
	 /0FEuOJ6plVVnSlFnmRJ0hdboVci7bXPkfpSRjFw2gw3ymWfbhF7L1luH8ytFuTsz+qzc
	 OHRJROpYrtLIupU2vYAP0BbGk2nG4uOt8a30856Hg8E/Ln38sxb1vApK6rP6xh/dPHjD0
	 7D6BmybBkVujyJvgSiGiODnrdp0AEPbxeMwha842gOBw5b09VPlQFvYB+h21ikx0ZLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b03FR2Mv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C06E606A31F
	for <linux-tegra@vger.kernel.org>; Mon,  7 Dec 2026 13:11:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b03FR2Mv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4577F1F00936;
	Mon,  7 Dec 2026 13:11:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796649082;
	bh=jZE/EyZTZEIXbgiOarshPj71QZqmCV72WrOdLdJ6J7M=;
	h=From:To:Cc:Subject:Date;
	b=b03FR2MvJCSTH5ACirNhNMnXjT2WpIOD7UDJe80OpU8tl+VcNMC1DZhxlsrzNq1mO
	 216LiksRHQtqWfUweyUuy2+2uMW25a1MbWiordrNuAZUkI2/C8lJmwiPQEA5ObHxJ2
	 ED8oPC4R6cJgxDIcTtgvLuSPAJQhpCzFz0zWg7P1YVjBppqV1UYiVUhvvetTzeHxxu
	 hv86Zjj0kSvhGDPx6IaiNPT2W2SUWAVjlNWaHoYMlthQARgQ2Fc+TIKcLVL3VstFFq
	 dTfmbBpQzQtqQ5La1wriukJeOGoXn/KvMkVtuQrp6fQKf11TFj24awbtgBMGzeiDrb
	 66YcL4dMRkUAw==
From: Thierry Reding <thierry.reding@kernel.org>
To: arm@kernel.org,
	soc@kernel.org
Cc: Thierry Reding <thierry.reding@kernel.org>,
	Jon Hunter <jonathanh@nvidia.com>,
	linux-tegra@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: [GIT PULL 1/7] dt-bindings: Changes for v7.5-rc1
Date: Mon,  7 Dec 2026 14:11:12 +0100
Message-ID: <20261207131120.1407443-1-thierry.reding@kernel.org>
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

  git://git.kernel.org/pub/scm/linux/kernel/git/tegra/linux.git tags/tegra-for-7.5-dt-bindings

for you to fetch changes up to d7f941a094a46f0e1a6da345055d227a2b36d116:

  dt-bindings: firmware: tegra186-bpmp: Add Tegra238 BPMP (2026-11-27 15:18:43 +0100)

Thanks,
Thierry

----------------------------------------------------------------
dt-bindings: Changes for v7.5-rc1

This contains definitions for the compatible string and clock IDs for
the new Tegra238 SoC.

----------------------------------------------------------------
Johnny Liu (1):
      dt-bindings: firmware: tegra186-bpmp: Add Tegra238 BPMP

 .../bindings/firmware/nvidia,tegra186-bpmp.yaml    |   1 +
 include/dt-bindings/clock/nvidia,tegra238.h        | 279 +++++++++++++++++++++
 2 files changed, 280 insertions(+)
 create mode 100644 include/dt-bindings/clock/nvidia,tegra238.h
