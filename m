Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796349909;
	b=2BmI3zNTkzaM2QdGqdVYJZ86SxE4eiAiH/R+GwUtBh+sCPHasW+BHzHLaiTdKnF8DZoR
	 giMaL1RP67PeShS7zP9u9N4C1KBBSBsTbyF/w7e9RRJduc3lrKnjupntgLfA+MnJKY/bO
	 /Xvj4u77OFexyL1CuDWcYMnGSxPkvBP1G0ZiSM1jznpLkzmIVQaaGTQTwlujgEHCT7koE
	 UOtEJmVnyFj/X/pXJLM+KyvbNCrFrUJ/5KRw7WymkrxfbtzPGaKBAKiZgL23KrC2yDd98
	 j9EIQ7Lqd4uf/BFOVH6jkLjV0ReNTfOlsoyGj4yLFp70c/Z6TaQrdiAaR9AbE9JsUdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796349909;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=z8j1h1KxadB9H8i7S+GXvCLTjXjH2VWoPMY5br9HCMU=;
	b=Com+Y2Inu+6sZ0FX5c4zQtVXllQ1BcrHCNIL8eUKxnPiEa94OsFTZ5toxX6cClaC6La2
	 sDOh1mhJaeYdWEYjoEK65g60z1CBjoOWcuCg2ditv3dZ/h0Y1TBJ+XdKqLr1pF2g5SbDK
	 wEKmmmH6LdNxuPFjufgiz9FnfH4fk2XSaSyF87AIIRMGs1h7Z79aRhBEcFRnh6m8ctPKM
	 KXLVL5Yk/eKErMmuZlASfIqXuN2bWSjKUNSP+DbatL/8f000CiO/4OUYIfIt87+CaqXpf
	 YRteY8DY899Gv2YyW1Dy4Yj+DIirI1RR1SKL7GTsiQILi0UK/zMGPqEiBOrMdPMZfrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=G6kmEHV+;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F1A8606A322;
	Fri,  4 Dec 2026 02:05:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F1A8606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=G6kmEHV+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=z8
	j1h1KxadB9H8i7S+GXvCLTjXjH2VWoPMY5br9HCMU=; b=G6kmEHV+Q4+Eu98pQD
	JWFQfn3R16/5woe5t0Sq/lEc0HaS0oOZQaIXs2PjcbMq6KLhY9MloCFmg5+SkqNk
	xHZEJQVpdrKe3YS+si6Ez+1dlC7fJe2njL7oEEj6GOZm0XI1mP+n652g0AznQ7qx
	IxPhbXPnkuXcmx71s0oZ6lbLg=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-3 (Coremail) with SMTP id _____wD3PxzGHxJr3HrSLw--.51669S2;
	Fri, 04 Dec 2026 10:04:55 +0800 (CST)
From: Pengpeng Hou <hppiscas@163.com>
To: Daniel Lezcano <daniel.lezcano@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>
Cc: linux-kernel@vger.kernel.org,
	Pengpeng Hou <hppiscas@163.com>,
	Thierry Reding <thierry.reding@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>,
	linux-tegra@vger.kernel.org
Subject: [PATCH] clocksource/drivers/tegra186: depend on WATCHDOG_CORE=y
Date: Fri,  4 Dec 2026 10:04:52 +0800
Message-ID: <179634989278.74470.12737000663467494135@163.com>
X-Mailer: git-send-email 2.50.1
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
X-CM-TRANSID:_____wD3PxzGHxJr3HrSLw--.51669S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7tryrKryxtr1DXr17ur1ftFb_yoW8Wr13pF
	48ta42kr4DXF18AFsrta97uryrWas7Xry5WF4Fg342va98AryUAF4qq39rCFZrArs7A3sF
	q3sY9F4FvFWUC3JanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pRwvtPUUUUU=
X-CM-SenderInfo: 5kssx2xfdvqiywtou0bp/xtbC7gdYIWsSH8chHAAA3M

The Tegra186 timer's built-in code references watchdog core routines.
Its current dependency allows a modular provider for those references.

Require WATCHDOG_CORE=y for this driver. The already-valid built-in
configuration remains available.

The issue was found by our static-analysis tool and manually reviewed.

Fixes: 110a25357584 ("clocksource/drivers/tegra186: Put Kconfig option 'tristate' to 'bool'")
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
---
The original patch was prepared with Gemini. Codex assisted with this
review and revision (Assisted-by: gpt 5).
On x86-64 with COMPILE_TEST, the timer was selectable with a modular
watchdog core before the change and was excluded afterwards. A built-in
watchdog core still allowed the timer. This was a configuration test; no
target binary was built.

 drivers/clocksource/Kconfig | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/clocksource/Kconfig b/drivers/clocksource/Kconfig
index da83483296d5a0aacb9b857b0cb02626f0e1bd0b..e30175dc2e08d69716f55ad0578218047486a174 100644
--- a/drivers/clocksource/Kconfig
+++ b/drivers/clocksource/Kconfig
@@ -189,7 +189,7 @@ config TEGRA_TIMER
 config TEGRA186_TIMER
 	bool "NVIDIA Tegra186 timer driver"
 	depends on ARCH_TEGRA || COMPILE_TEST
-	depends on WATCHDOG && WATCHDOG_CORE
+	depends on WATCHDOG && WATCHDOG_CORE=y
 	help
 	  Enables support for the timers and watchdogs found on NVIDIA
 	  Tegra186 and later SoCs.

base-commit: d06ce6f1eb5eeffd4ebcfde345dc34a98131d106

