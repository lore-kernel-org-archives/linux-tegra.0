Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796204079;
	b=IKzUfENo2ClaQGxRg0OslI24sTPI/Riwt4OQi6/rhUkjVVPjEQI+S2NJpQlRTdorZBC4
	 fSPLhB++kf2sz4tUdFqXOd6h4XzHAZiP+kXnpLPIFG71vBfCcWC6Mj5TwEuAmScM+JwWL
	 /PhUczFZMM9hEMquxOPL0JqE/Ak4LbGs+/+JUhVGCLIg/v8u+8F+njLZCUZ4hIqijCdiC
	 +Z+w/5RRJ35g8LU7Jj0X7PUexj1ajOb5fwC9mcWKtlK6sXp8fG21T0kPO0sIlmHNfWbkb
	 YaqfiCbJsYRMN6MCsRBUMK27CoMUUewe/VJWznXwmIxI8SmvPd60znArdTpFeW0LJLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796204079;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=kwK2eZ3oEv1cCjRxRn5vlMfMqydRKOjgDtJqvwE0WKM=;
	b=CDANadI0Ipttup8fyN8x8cE5hJbMcte3BRg4pEmvBq9RLrsLjANccxEwqEtFPnkIFlJv
	 gN9gEwD7LuA/Qg7fRkUlK9C7CxsEDDhp66G6v46mvNK1YJBoCorbBQRcDsBIJVbrOwADS
	 2tXTqZdpY/sOID31zuRMVy5UWj3ehta0JrAAKb6sj6vM14ytmM3Fjj2040kRvzg2jOtkN
	 F4BfJsc7a/tL7ju/Iw4qWTUN3W10cgeykeEitIfBS/yG2FIKgmlUWQ3soQoAMCTmzusw9
	 V/jqqpT47LplqhhcNl77vEU8XQo84UfCO36MjJSmTnfV3y1E5T54LdGLs8evvGsA+JA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="D/37nBpB";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1547606A32F;
	Wed,  2 Dec 2026 09:34:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D/37nBpB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 37DC31F00899;
	Wed,  2 Dec 2026 09:34:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796204079;
	bh=kwK2eZ3oEv1cCjRxRn5vlMfMqydRKOjgDtJqvwE0WKM=;
	h=From:To:Cc:Subject:Date;
	b=D/37nBpBKB3oUL2nNn1/48TUFmU4xvEUSINjIgeBdX0H/596H0cmlDye+lwovNxG9
	 2xZj4pnz6mBu6WjUTmA/nXrLl5NLmjOI2tDbGMW2Vj0iX75nUY2QAGlkGy71RYsdCQ
	 UkX3KktQo0gFMweb+uxV5VwrNG/OyCy6GVukjvIqJigS+ntSDye43mg5evH+PlYbL0
	 /dS8lxUzq3fBSVC7VV9pTcMMI80Fdbw2Q+8hdurLCWW7Lq3K+wJY73iO5EUl43GqRb
	 ztgFUkXwQoi0NbJYhReNGSxRkBmudi9ucrEW9U0FcAT2KpXKaXrFGHrZHMDaALBeYj
	 xsMKpA6Xa8I9Q==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org
Cc: linux-kernel@vger.kernel.org,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Aneesh V <aneesh@ti.com>,
	Benoit Cousson <b-cousson@ti.com>,
	Boris Brezillon <bbrezillon@kernel.org>,
	Christophe Kerello <christophe.kerello@foss.st.com>,
	Claudiu Beznea <claudiu.beznea@tuxon.dev>,
	Grant Likely <grant.likely@secretlab.ca>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jean-Jacques Hiblot <jjhiblot@traphandler.com>,
	Jonathan Hunter <jonathanh@nvidia.com>,
	Joseph Lo <josephl@nvidia.com>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-tegra@vger.kernel.org,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Nicolas Ferre <nicolas.ferre@microchip.com>,
	Patrice Chotard <patrice.chotard@foss.st.com>,
	Santosh Shilimkar <ssantosh@kernel.org>,
	Thierry Reding <thierry.reding@kernel.org>
Subject: [PATCH 0/8] memory: Fix Critical and High issues reported by Sashiko
Date: Wed,  2 Dec 2026 09:33:47 +0000
Message-ID: <cover.1796203994.git.lee@kernel.org>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
X-Mailing-List: linux-tegra@vger.kernel.org
List-Id: <linux-tegra.vger.kernel.org>
List-Post: <mailto:linux-tegra@vger.kernel.org>
List-Help: <mailto:linux-tegra+help@vger.kernel.org>
List-Subscribe: <mailto:linux-tegra+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-tegra+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-tegra+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These issues were reported by Sashiko.

This series addresses all open Critical and High severity reports in
the memory controller subsystem, rebased onto mem-ctrl/for-next.  It
fixes a devm lifetime use-after-free in of_update_property(), timer
teardown and re-arm races during suspend/resume, child depopulation
ordering, REQ2ACK bitfield and divide-by-zero bugs, AMCR bitfield
shifting/masking, __fls(0) undefined behaviour, and stale invalid
custom_configs pointers.

Cc: Alexandre Belloni <alexandre.belloni@bootlin.com>
Cc: Alexandre Torgue <alexandre.torgue@foss.st.com>
Cc: Aneesh V <aneesh@ti.com>
Cc: Benoit Cousson <b-cousson@ti.com>
Cc: Boris Brezillon <bbrezillon@kernel.org>
Cc: Christophe Kerello <christophe.kerello@foss.st.com>
Cc: Claudiu Beznea <claudiu.beznea@tuxon.dev>
Cc: Grant Likely <grant.likely@secretlab.ca>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Jean-Jacques Hiblot <jjhiblot@traphandler.com>
Cc: Jonathan Hunter <jonathanh@nvidia.com>
Cc: Joseph Lo <josephl@nvidia.com>
Cc: Krzysztof Kozlowski <krzk@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-stm32@st-md-mailman.stormreply.com
Cc: linux-tegra@vger.kernel.org
Cc: Maxime Coquelin <mcoquelin.stm32@gmail.com>
Cc: Nicolas Ferre <nicolas.ferre@microchip.com>
Cc: Patrice Chotard <patrice.chotard@foss.st.com>
Cc: Santosh Shilimkar <ssantosh@kernel.org>
Cc: Thierry Reding <thierry.reding@kernel.org>

Lee Jones (8):
  memory: atmel-ebi: Use non-devm allocations for of_update_property()
  memory: tegra210-emc: Stop timers on suspend and prevent training
    re-arm
  memory: stm32_omm: Depopulate child devices before disabling clocks
  memory: stm32_omm: Fix double FIELD_PREP() and clamp for REQ2ACK
  memory: stm32_omm: Avoid division by zero in req2ack calculation
  memory: stm32_omm: Shift and mask AMCR value in stm32_omm_set_amcr()
  memory: emif: Avoid __fls(0) and underflow in of_get_ddr_info()
  memory: emif: Clear invalid custom_configs in get_device_details()

 drivers/memory/atmel-ebi.c               | 40 +++++++++++++++++-------
 drivers/memory/emif.c                    |  6 ++--
 drivers/memory/stm32_omm.c               | 29 +++++++++++------
 drivers/memory/tegra/tegra210-emc-core.c | 37 +++++++++++++++++-----
 drivers/memory/tegra/tegra210-emc.h      |  2 ++
 5 files changed, 84 insertions(+), 30 deletions(-)

-- 
2.56.1.911.g883d8bcb20-goog

