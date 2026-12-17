Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.37
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797499992;
	b=Iz0+uwmwMt7nN827BU7SdoFwzjMJLsv0SV5UNtbzkzSfXioxhwgJ24hO3VwbhVEQe90d
	 ZPMNSqURXxsS+vwsPboVL/CUuuKkcNTzga0nJyLuDiR1E6ulE/Gf/FhbRidm8Zdk6aH9Y
	 ZtkLjuXlTpNqE0c1tWREDNTUFcJ1ysE4lq1x2e2wcEymGD8ps2w6iI3CJQBrOsSPfAD/A
	 vu1Mryo2OP66/pd+t/3F+PfE4cQVmFVC3JLnOzumPBx2kxOmLzkWwzdoKPFgWJbjllChl
	 IGEfBeaS6KirQsnMHhavLU93xRBh5Kl5DbYXAfyS8JrHnsHZfos0RIJRt7suqEnIsJQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797499992;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:
	 X-NV-OnPremToCloud:X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=mkKGI7fw4WHNcXsn67Fp380Clilo6tq2BN7rLTGSsV0=;
	b=ZkmmwUXgOCliNGKQGO6tR7jgvXDx/1IjOZy0lDCJgWJ8PgFFTplR/z5O2wQyiUV84/IR
	 uD5VCuM9Z6a0brbjaeAdELZc37mYpoYPZXOW8LCOSRQWEjE0hTj2hQIIEX52VkiLm784s
	 aR+8zWhlRwav55J8NqCGlijdejTjw7BSoUZ+3igi8YiwRpcr7KAkw2CwAJDH6X1t7c3VO
	 /WcTzV7MslZNBPRrVt8mEHzfIoXDQpuUieSQPKmoxvbZVQScL5jio65IUb5Ujb046daNE
	 gCE5stcN7m9ubzPwyJiR/Y5g/KbS3U/nqwlLxezOqlSva9IGkHicjic7H53ugV3fIgg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=O2JB5QvD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.37
Received: from BYAPR05CU005.outbound.protection.outlook.com (mail-westusazon11010037.outbound.protection.outlook.com [52.101.85.37])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E5E2606A31D;
	Thu, 17 Dec 2026 09:33:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E5E2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=O2JB5QvD
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ynqVb6LYoJqJLZSz0i1opSIprtrlkfCczpOH/wzPFn13AfgrnjRfJapsLItqfWiOxRAHxnj8Do/BP2W7+brb8V9Ck4/Z8IzkYp1jAL5EZ0Xou19n8gCAebw9HFIQq63J+K0YO7qUazPI9VvxwKAWjP3t7qPJPthnzLRK5heAEe0D1LMOEIfeuGtFojDozg/QrexaB65Z3MsnkMKbT5qQkxCZjBxCPH5fvaaKo4/J0ZP2fKndtD6yG2IZV2LzSHmE1y1zXGTIOtQvvRClzIpgqOyAyUpQWx4kFZ4dlx7f+1dXaDnlB5XN+sYrdyTUz8gavad6TE3KgCx1daa9ZT2NAQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=mkKGI7fw4WHNcXsn67Fp380Clilo6tq2BN7rLTGSsV0=;
 b=HsgaL7RXNd6gwo1cvFBpF6flixfnzinu82P45shM3hjwa/4ONfqxDntsG6LcAAW3eTrr5GrMMnqKDHdsNLTpGH/rzhQxocW0OHmAc6kSBNtW1AAfzt20ulpbGhkzL+COKrzCAk1aQAS29yPDRNHA9AL+PswW4hZe5dzuB16gQSVnxY+mKEr86H66uP6bI/DphEB0QLfROS3Db6VB1HZrq2KqhsXzuX42LLbC7Mq8gb0MewVTLBymscXaVTkokSfnucEUPH+oPCla2+YhtBvKD7AAAXmU4tSiYpW8DgavHxx13HpO8XH3fKtQg6/KkAgNUuixwzmb0Ybix2+jH/2mWQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=mkKGI7fw4WHNcXsn67Fp380Clilo6tq2BN7rLTGSsV0=;
 b=O2JB5QvDpkcQGgHH95jItLaZzq2jJk56lLLGarOnB6GvGNmXd4sgg9BN/YjRE8TD3Wi3R3n/I3k1pJcRB4WUlA0aD8KsRzC82vFBicVds5TM/kMbl2eIVzxTwldIgKK/hMebQlOsYU1CPqJO5mCg3ktvQMvATdcMEiHeZS4qLtJO4sK1WoZWYO0TQtGKQurPC/qw+A1rckqrLhtBn0LwaPguRCmeaL9w6iYGq1yaJHAv4ClcznDr6QK5J5KarsMU4tGyDGXV5LEUk6D8wMdEvtM//lV+d8Sd/xTSTdvNDhIGdb9kUgh+7ynxTtm7sxL3rXLVUMbTuuplXw+vSbLrcg==
Received: from DS1PR04CA0012.namprd04.prod.outlook.com (2603:10b6:8:44f::7) by
 MW3PR12MB4377.namprd12.prod.outlook.com (2603:10b6:303:55::11) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.15; Thu, 17 Dec 2026 09:33:07 +0000
Received: from DS8PEPF000000E4.namprd05.prod.outlook.com
 (2603:10b6:8:44f:cafe::43) by DS1PR04CA0012.outlook.office365.com
 (2603:10b6:8:44f::7) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 17 Dec 2026 09:33:07 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 DS8PEPF000000E4.mail.protection.outlook.com (10.167.23.202) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 09:33:06 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Thu, 17 Dec
 2026 01:32:51 -0800
Received: from rnnvmail201.nvidia.com (10.129.68.8) by rnnvmail201.nvidia.com
 (10.129.68.8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Thu, 17 Dec
 2026 01:32:50 -0800
Received: from build-sheetal-noble-20261014.internal (10.127.8.14) by
 mail.nvidia.com (10.129.68.8) with Microsoft SMTP Server id 15.2.2562.58 via
 Frontend Transport; Thu, 17 Dec 2026 01:32:50 -0800
From: Sheetal <sheetal@nvidia.com>
To: Mark Brown <broonie@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>
CC: Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, "Thierry
 Reding" <thierry.reding@kernel.org>, Jonathan Hunter <jonathanh@nvidia.com>,
	Sameer Pujar <spujar@nvidia.com>, Mohan Kumar <mkumard@nvidia.com>,
	<linux-tegra@vger.kernel.org>, <linux-sound@vger.kernel.org>
Subject: [PATCH] ASoC: tegra: Avoid resetting an active SFC
Date: Thu, 17 Dec 2026 09:32:49 +0000
Message-ID: <20261217093249.3984303-1-sheetal@nvidia.com>
X-Mailer: git-send-email 2.43.0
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
Content-Type: text/plain
X-NV-OnPremToCloud: ExternallySecured
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS8PEPF000000E4:EE_|MW3PR12MB4377:EE_
X-MS-Office365-Filtering-Correlation-Id: edaac107-5dec-47df-b876-08df5c20c1da
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|36860700016|376014|1800799024|82310400026|18002099003|261009223027099003|10067099003|261026140227099003|261102123227099003|261021121427099003|261022105027099003|261028144727099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	d/dtFgJEu8hNWAwR2OFSPIBxv7AWRRQhulZiFU29QosGvV/8y0GVWevU/MbN4vZ2F4FN9cYqWxOk0QM5eK83HcuitxcFKBL6fvfp7z3ba/I2QOjQeywc+srPv/IH2kYCZcVtrRAMpDaYOYBDeZqJyReRYLDP3zAemjzZBx2Vl0KZ+5I7dqHFqu641W/V0VqrSmw8ixHScZWy7C7MIemLozCMOL+msj0jYQJ8ufy7ibTWmWGWP4O0PZvfvwaq6zTNdFUD8T21cusKphTZyU6rBWuTgaqmvLBDACxl7pkJSg9dmlLJ8IhiYoOP6nIIOSNoi+2bQnU/LsKsfFrnRFX3s4BnFNRVxLr1e7O1ZEVfpWMKapOpvRMItd+q0L7wba8ZPmsO6vq8+6zWIRHo35VvtAdpDzQuG0E24v3k+3YU2MEGDHwyJdLcjioK+NPYS/j3kWE7ygDm3VNVF3LmCSkU3B3QsO6icgs65+M2c6wufS7/zL4i4dVgLicbC8mWA6brKd7C9pdtRCxyrplyFCQ3UzFOmB3t0xMawRHSliImVuf5AaD5qbVXbHM2TQGPEbhX8RSMdg/CF2zRbp/WcqT3bSheevbygZxHiXVH0M8LGmbFBZL9rquoplZMCIc273qwZLVNG6vkDX4Rn2F5gbe0MLUYDq7hXE7K1PPlyNcd37dxnqWbag/ZgZGRgkcnUgLuN2W8IGy+pOx/xh6n9eCH7A==
X-Forefront-Antispam-Report:
	CIP:216.228.117.161;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge2.nvidia.com;CAT:NONE;SFS:(13230040)(23010399003)(36860700016)(376014)(1800799024)(82310400026)(18002099003)(261009223027099003)(10067099003)(261026140227099003)(261102123227099003)(261021121427099003)(261022105027099003)(261028144727099003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	LSfxvwt5LPEJr6QxOVyKe1jdSW08Jtbr8bvvEbu7R2k6CO9YyWasuMrijpiLBIgePb+aWzjKsMS+5w/VWUnALPEfgiSd+M3kyt4EzZNPAc0LMrA3dZRq32dvvdTXLULlSnkCFLPMBZzqlSLjf8tLaIGOAIpzU0CmIoCHlr+uXZ2ewPK310Ihp9is3oGa6NIGsnYpz8iMjvqqgI+5FEf3tzFHi4un6CKJGiGO+jsleovAdy8BoiR1L7em6CTTIfZDTMQI9/APMzLMGdlaJwR8U5Yuxzl+qZU5Bw0jrU6NGLppzwoIE4Md2mcr7GfmjEOrCsPC1d7d6ZWXDGR0tnOWqfQlCMKJ7jigoC0xRPaVh2l7aMUTpOV9ZJSJqKgf0aA/SLHaHlZXYv4wXsb9q2hT7JkQdZ5NNlSm+F7VTt5aO2kGaOHABAYxwCPuBvGQNRL7
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 09:33:06.9536
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: edaac107-5dec-47df-b876-08df5c20c1da
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.161];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DS8PEPF000000E4.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW3PR12MB4377

RX startup resets the sample rate converter (SFC) and clears the
coefficient-RAM enable while the opposite DPCM direction is active,
disrupting the existing stream.

Fix this by skipping both operations when snd_soc_dai_active() is
nonzero.

Fixes: b2f74ec53a6c ("ASoC: tegra: Add Tegra210 based SFC driver")
Signed-off-by: Sheetal <sheetal@nvidia.com>
---
 sound/soc/tegra/tegra210_sfc.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/sound/soc/tegra/tegra210_sfc.c b/sound/soc/tegra/tegra210_sfc.c
index d9e5b5a6fb47..c0e01b3c284d 100644
--- a/sound/soc/tegra/tegra210_sfc.c
+++ b/sound/soc/tegra/tegra210_sfc.c
@@ -3203,6 +3203,13 @@ static int tegra210_sfc_startup(struct snd_pcm_substream *substream,
 	struct tegra210_sfc *sfc = snd_soc_dai_get_drvdata(dai);
 	int err;
 
+	/*
+	 * The SFC may already be active if another stream is running and in
+	 * this case there is no need to reset it again.
+	 */
+	if (snd_soc_dai_active(dai))
+		return 0;
+
 	regmap_update_bits(sfc->regmap, TEGRA210_SFC_COEF_RAM,
 			   TEGRA210_SFC_COEF_RAM_EN, 0);
 
