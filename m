Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797176885;
	b=xQ5DrMIHaRAOAAoTBiUaJYlDfKFa0mm6SlKRQ33QsAiD5yiwJPZ6keumriayXHZa3fLc
	 ac+YbIZNg0GVrteu7cP6X+3ecVvUi5c3cNnJkJ0PF6w0e6xcWVPrHoNkCTnFB93oKy4P1
	 8KzpdLW+/q1lOEOFzpdD0IwWAuOUtCxh84aLcBWIyyHSxLuMH5+3n2Kj+RA0Bh5uYiqCb
	 DwtJp11PzsaIuMJB5ukv2RHtNWNdpzdbM/FGuXOQIHGXkYILyUHNHHGWk6YWUi7vsdg68
	 xJ3Zu68Mp+lyuZfmPDVr+XjfY+ypNFzAPJjnnZ7CACAGdd2Sxnstf0/7CCO091boKzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797176885;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=KJxgNdeI1rYW6ZZHoZVHO5ZUm8yvP8wM4boyuRKxUvs=;
	b=lXlT8PH8tv7bdtoieprNa35Uxu0velb1aNcBDgy0Fw+AZND8BkIE+IMgFy52KvgzRnlO
	 XWId5/c1ueMP9Zxq7OPipkwd5uFKXf2Q0vjTDiFrMP86/cLQthWABOFdVIkViERE8OYCR
	 OdzGdhxCnIEFbD9iieFguQXWciwMxulgYyJ/lY/Z6CyR2uetLXhyFcDq8n0UtCfsX4bvA
	 mNpnMI6j8J9P14GG6kMEOM+NddbLwFFysPebh3gDODkgLk8tR3wgsRc94VM/7IUf8CgX7
	 tS4/60yTz4vEIfF86PNuGbW1PFjIIh9kt8NQTK8oCwcuAa/EcDRNQ6Pvdi+SUfRVU2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dbEJejtp;
	arc=none smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CA29606A31D
	for <linux-tegra@vger.kernel.org>; Sun, 13 Dec 2026 15:48:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CA29606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dbEJejtp
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3b83df6b9baso1087997a91.3
        for <linux-tegra@vger.kernel.org>; Sun, 13 Dec 2026 07:48:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797176885; x=1797781685; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=KJxgNdeI1rYW6ZZHoZVHO5ZUm8yvP8wM4boyuRKxUvs=;
        b=dbEJejtpONmBe2q69KMFveGBrdrKDsLd1klAkAsdS74o0LpemdfQzRU29Ev1IislId
         9U0daESgEMMc5NHLx7csQtHS+AQXy7jlJf1PX+NTmO4TdIH/vggqQvdrH5ybTQ9xq08v
         E64mCyiifRrjw3a2OxWoletz0EsrW4y0mSTG0+XNAKxgCCkrrVPWSi6Z4G/xCCzUda56
         +oGK0j7rbVCt8fkV1qroZug4sWYZ+gct4qd56IZ69bBkfvbj3LxTllx1A0nsCGihNjBC
         yZKtDcs2ImiUYbLlXOwerCtzpLYskjRupVUOnfoEafsoWpddnQSDzAUmw+6c9YKoqTjM
         F9yQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797176885; x=1797781685;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KJxgNdeI1rYW6ZZHoZVHO5ZUm8yvP8wM4boyuRKxUvs=;
        b=Q1OhtgW1icwKEvrwzKcpsevF7K4gSrg3jHWeJdDY46Zf48vvj1QE8zKPMmcXLgZPDF
         ocXbAPzOPNx9VraceQcFZMPsJk8dEskPYaTjRsfwDVYTi948dwbYcD4RLd1kwepOhYgi
         GFqgzsjSf7YdkDdVSSBktlbRLjyTLq8xIyXfDSVay69yhzbJDPPg1CFqYdSp8esyvuoJ
         ca1rExAsAUMXYUQiRP3lT7RWukGQ8uK1ih90EcxaK7nHrsEjSKkwYQWnhCEhO1LHuYMe
         gSxVfzf7l52MydM17yGAm1NFithQoinM/kbaU/n8kRn+zoHjlxfHWchgTRk6RV1u08GY
         e0+Q==
X-Forwarded-Encrypted: i=1; AL+hErG1FDm68TGNrwqIwXVjBWzT9n+gH9mavcD+k8ewLJDjCRWfWW60JDSW2llxc/hAsiwOLk7o3KNhs6g6cg==@vger.kernel.org
X-Gm-Message-State: AB4q+uFX31bJCe1FsZf0417H68zCLxB6+lp5/EBqyPYCCul3CNdrUibG
	nV70aNyrKXJQZeIdMCj+oVQmpF0F4MLaRkcYRyNnh9dWSXsJ5c+4WdQ6
X-Gm-Gg: AZFdTZctuB6AptFDHRG97/GjG4YFcGnddlQFCrYJw0nhr5cWoHZYqrKuw4UD+eQOyZf
	gTThATVwXrLbv6uVWkQCwDMxmpiwbn67jY2SB7QmDhJJJi0/pTpbOarMCVEDlCLeXdCXDyW2cu9
	+n3mjDLkQBQSeDQwzt02TmL8VF/RbO7vC+WFN5QLysyYsJ5zdxPJBfbw086SaiyGvduFln5aDEf
	79Sc7b4UdPakJKrNI/R3ECUp/CWyWZnbDgocJLZB1mj45mFWkZ3pih0gjxsIPw+nFqxlP4xnF7N
	RYlxjBFlSS+RegwJycvoagcg4GzeQNZj16Sc1TgzonI6GCn86V3pgXENPHgg98ow05cfzs3ev/7
	Ra8sQ6IBkXcaA6OV9LSBTe6wrnK2ekTvlLIg3xT7PV24fEle3YGPktWXU8o3PZVXTKW+YQHBFmt
	mVJxStLU768c84A5cR9uXu454LNk9SP8PoXaRkhDzsUVOMB8BPHN6z2DNJXl9jLZDQCUxr9KWGx
	EPc9jGQxi8iEClqVQil2IozckrldoDt/ZlZk4KtnpN+3SENV9LHDIPVES4urH3IlDWRIq4AxUv9
	+los9LSgbgDK0i3tJGPrqfJ9s/+z00fpv8P5hNxNyBjokQ2PRf+3ktHxSd8sgbio3UTV21RsqP/
	NRfRowb0ZtabLdgkBx8y/SmDG2scI7rKj9tMPd1OTDjmvFKKr9dJ8gv8myCwaOhrPhKX/7eK8Kw
	eJazSRIj539Mw2RLkxDLbbZLfSCfaY61RQBFsrIqw8Al3YUpR1so7K2yGQ8qlwu8TQ+ZOc
X-Received: by 2002:a17:90b:3e85:b0:3b4:916d:a141 with SMTP id 98e67ed59e1d1-3b8ea024a3fmr2925969a91.67.1797176884734;
        Sun, 13 Dec 2026 07:48:04 -0800 (PST)
Received: from localhost.localdomain ([2601:600:9200:2059:885a:5268:156d:4d83])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf0024c1sm12273558a91.3.2026.12.13.07.48.03
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 13 Dec 2026 07:48:04 -0800 (PST)
From: Siddharth Chintamaneni <sidchintamaneni@gmail.com>
To: Thierry Reding <thierry.reding@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Svyatoslav Ryhel <clamor95@gmail.com>,
	Mikko Perttunen <mperttunen@nvidia.com>,
	linux-tegra@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Siddharth Chintamaneni <sidchintamaneni@gmail.com>
Subject: [PATCH] ARM: tegra: tegra114: add missing nvidia,sample-rate to the DFLL node
Date: Sun, 13 Dec 2026 07:48:02 -0800
Message-ID: <20261213154802.5990-1-sidchintamaneni@gmail.com>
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

The nvidia,tegra124-dfll binding requires nvidia,sample-rate, and the
clk-dfll driver fails probe with -EINVAL in dfll_fetch_common_params()
if it is missing. The Tegra114 DFLL node in tegra114.dtsi omits this
property, so any Tegra114 board DT that enables the DFLL without
providing its own nvidia,sample-rate fails to probe it and gets no
DFLL-backed CPU DVFS.

Add nvidia,sample-rate = <12500> to tegra114.dtsi, matching
tegra124.dtsi. Existing boards that already specify a board-specific
value (such as tegra114-asus-tf701t.dts) continue to override it.

Tested on a Microsoft Surface 2 (Tegra114) with the DFLL enabled in the
board DT: clk-dfll probes, cpufreq-dt registers 17 OPPs, and the CPUs
scale up to 1.9125 GHz.

Fixes: 93ff9ffaf343 ("ARM: tegra: Add DFLL clock support for Tegra114")
Signed-off-by: Siddharth Chintamaneni <sidchintamaneni@gmail.com>
---
 arch/arm/boot/dts/nvidia/tegra114.dtsi | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm/boot/dts/nvidia/tegra114.dtsi b/arch/arm/boot/dts/nvidia/tegra114.dtsi
index a5958f3a965b2..74c35fa3a4187 100644
--- a/arch/arm/boot/dts/nvidia/tegra114.dtsi
+++ b/arch/arm/boot/dts/nvidia/tegra114.dtsi
@@ -987,6 +987,7 @@ dfll: clock@70110000 {
 		reset-names = "dvco";
 		#clock-cells = <0>;
 		clock-output-names = "dfllCPU_out";
+		nvidia,sample-rate = <12500>;
 		nvidia,droop-ctrl = <0x00000f00>;
 		nvidia,force-mode = <1>;
 		nvidia,cf = <10>;
-- 
2.50.1 (Apple Git-155)

