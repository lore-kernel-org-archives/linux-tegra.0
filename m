Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796996277;
	b=teGVXgH3Uo55EFvww6n8RwmG2TB6N6AGAJjYQEnLOzOA7Xqpgrv7jTyGnOC9rLqSvYoP
	 nVD7SlwKz02oPUags94gZo2QaM48KYX2d6hKqGS3X6HkutfRpd3dLlA+U33cj0khwSb4h
	 aPRer/arVoHtDRRVyS/BJSqzN6DfD+GxB5dSDualS3LAsanRNZPx8fa85c4vG720fx7pi
	 TgAORdUfvLRSbu7Vs99i9+DTFE54ZPzUKNgb99TVEICMERdmE4axCa6ojBZXVU2/XUMag
	 xIoulaO7gMeFyay8fwy6wq/w6N8uzXm0H2UDTsTM0nSy2jrHDkOLWib0O45FgHbR/4Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796996277;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-ID:X-B4-Tracking:X-Change-ID:To:CC:
	 X-Mailer:X-Originating-IP:X-ClientProxiedBy:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=oEY0nnR/ZXTm+xo6JelGPgmST4xy8bevufzJU+J/EBI=;
	b=bCCVhOCAUABIMtmBF0m/AuIqRs43ldXZPYHmM94qKjz/Lm0xso1WU0isvEZHaK69QHYN
	 a5ynDmdQmJzbcmkD+EQMBUglmciGbbd+GkYWjRt2DyHrjjqZfnnkVzPo+h76R3MBo84uh
	 tYU4DLo0PQPtWPHE5Y+yrsQOz6a8j11zZjZzWUm2eoPriNkxlsNFNCRa63zSWTwDlkN4w
	 FZ+3HLYIZlLEAPwpMsJk6+LN07PTlowI1x/aFj5vtdX/3TIz8QeK1ElcYE8vA/PNTdrL1
	 BVBBbdBkQVhrYNJD2BedmL7LRBwNoq4Y32nX2LM5xg2FIbGWHXQhuIw57Egd+p/gr1w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=ji+VskkJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.53
Received: from BYAPR05CU005.outbound.protection.outlook.com (mail-westusazon11010053.outbound.protection.outlook.com [52.101.85.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33331606A33B
	for <linux-tegra@vger.kernel.org>; Fri, 11 Dec 2026 13:37:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33331606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=ji+VskkJ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=d9vnlgTJIfqGXtwbTXnn9NOgtxu5LC4zX9wqBQux5GtgnpZIpeY0uL/iBbi3yhZg4WOT5HTCbxsP3UZMEtJasgCfYmMqrQ6LJQ+MdvHrMi349w0ZHfBPKbhhcgdfCMQ0F+FmkP06H4qU3X7qElIvuhTAVVZF5LcFMukMQEGj0Y+7u02Pc6UHpz510sprAQUXWQj7fwRrwibKHimwmJ0E4e2z6pdTMaKV8khsvHGQ8VL+U0YgNiFkyiKvL7IQw000tuWyTqiGuO5GO0epGUDGgSdVrd79JDyr7NgbyF5Ie/Z2o8WGRuz2vOU0Dqvqn1ylFVxkdjlPRxNd5vymZVkRlw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=oEY0nnR/ZXTm+xo6JelGPgmST4xy8bevufzJU+J/EBI=;
 b=vDurWXl+WnnMVWyFzougG5C0BJzGPOde/Q2DYOOxDCPmcyjJInMwx+73DSlyR58hUSfJG8aA678+XXr3IsbOqFTEENGaKDSOQu7UxEmcRt9NKUSVO3yDm7CJhu+EftiV/lzRPN33KvTuBHJUoTIlZvgf7KTR93Ik92mBW0aOJ/f6i1De9nRqNf+NsMCYvfizFFVs0xSEEuSoD1xuXCBxtXq39+/UHnTcgTPnrQQcSlVUA6WzaCAiPJr3Lpr0g1TBcg5xttD0oeIpvuHasheFd7sJf9Z5Yr/XA2OH5jAqBpKXuJyeKSiTLBc5CZa0jORC2nHe0ZsZ454JZSpvEj609A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=pengutronix.de smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=oEY0nnR/ZXTm+xo6JelGPgmST4xy8bevufzJU+J/EBI=;
 b=ji+VskkJKg+cudrQ/jzMu+1tntLiySG0Fw1MrPiQ8NnDednFmE1TzlnoTOfWLCYkDaNiKUSC6DQ1nzwmzyd/hcKqctql+2D6zWeFaYZ//XGcohN+xxZ0aJhLpFuHmQ6++f/R2mKB2WRukABulUCqc9VRBIxxSMl56VCrhb4Vpo1b4s+XkTrZiV1mC6hAjDA01Cv9k8HBL35vwHXIrNMmfDusB/TRV5J+pGXO2E9ratg+b1M7Bxb6cKcwB9Wh8k53+LzzQk38+dR4kAzMsxorwvRMcmc793hnuLNfYpHRhOD9JkAVqEySXRYFvroScnAEi4XjboBjwjz1jnJL1W8EBg==
Received: from MW4PR03CA0222.namprd03.prod.outlook.com (2603:10b6:303:b9::17)
 by PH8PR12MB6988.namprd12.prod.outlook.com (2603:10b6:510:1bf::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 13:37:48 +0000
Received: from PH1PEPF00062F2C.namprd03.prod.outlook.com
 (2603:10b6:303:b9:cafe::96) by MW4PR03CA0222.outlook.office365.com
 (2603:10b6:303:b9::17) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Fri,
 11 Dec 2026 13:37:47 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 PH1PEPF00062F2C.mail.protection.outlook.com (10.167.243.133) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 11 Dec 2026 13:37:47 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 11 Dec
 2026 05:37:22 -0800
Received: from [127.0.1.1] (10.126.231.37) by rnnvmail201.nvidia.com
 (10.129.68.8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 11 Dec
 2026 05:37:21 -0800
From: Jon Hunter <jonathanh@nvidia.com>
Date: Fri, 11 Dec 2026 13:37:18 +0000
Subject: [PATCH] reset: tegra-bpmp: Set can_sleep for shared reset
 serialization
X-Mailing-List: linux-tegra@vger.kernel.org
List-Id: <linux-tegra.vger.kernel.org>
List-Post: <mailto:linux-tegra@vger.kernel.org>
List-Help: <mailto:linux-tegra+help@vger.kernel.org>
List-Subscribe: <mailto:linux-tegra+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-tegra+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-tegra+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261211-tegra-bpmp-v1-1-92951fea044a@nvidia.com>
X-B4-Tracking: v=1; b=H4sIAI38G2sC/yXMTQ5AMBBA4avIrDUxJf6uIhZag5GgaRGJ9O6K5
 bd47wZHlslBHd1g6WTH2xqAcQR66taRBPfBIBOZo0QUO422E8osRkgs07TKq6JXGYTAWBr4+mZ
 N+9sdaia9vwfw/gFqSandbgAAAA==
X-Change-ID: 20261211-tegra-bpmp-218339697db4
To: Philipp Zabel <p.zabel@pengutronix.de>, Thierry Reding
	<thierry.reding@kernel.org>
CC: <linux-tegra@vger.kernel.org>, Jon Hunter <jonathanh@nvidia.com>
X-Mailer: b4 0.16.1-dev
X-ClientProxiedBy: rnnvmail203.nvidia.com (10.129.68.9) To
 rnnvmail201.nvidia.com (10.129.68.8)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH1PEPF00062F2C:EE_|PH8PR12MB6988:EE_
X-MS-Office365-Filtering-Correlation-Id: 2a344020-424f-41ee-6271-08df578bf166
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|36860700016|376014|82310400026|23010399003|18002099003|10067099003|261102123227099003|56012099006|261022105027099003|261026140227099003|261028144727099003|261022075727099003|261021121427099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	9mNNJJdJQjzXW3VHafeHDYgwbKX7Tiw24kaQ+QzAlHyvw+O6DqQtXTX1t/2uwNEDbf2s+2I+B6HfYVaggsdAwifz2wThiTbv61WZHq7UOh8+ejqNvod7ykg9g9MyhsJeVvtryjmUMEwa87XnLPnHd0B8dQD/m0Vz4EvifTLLlo3K+AxezaWeDPefzRGZyqWvpRVIynQuH8ylL3D2a+PJLjDOCC+dsh/Ar6tKiOJslk5FLOhKKzZx8zxsTejGS0OOIb3icyZXd6y5/Mc6WwuJ5S4p/2oJkfow3XiXF3yyzMPWSbdy8dSVW2V2KkTwa9+BO5tT3NWCoKauVEHAOKkzqECTjbUGJWJD5IRb9JZ/wha/1DxXt5GfEffmN+qnm4GJrcl0K6WWBxHtL+UrOx+n/Q7QIamXl0aZ0hNJKtW3cetA02ozuyD0uQFDQi8aBCvyi6M+I2hpc5Eyj6PHDdPoghEGW8M1NV5l9tnLtPZOubvTn3+nnx97cFEthL9PFjzVK+AKeKoLFKtFEx06QGwLidbNGSNR+lL0FAczzs0zVj+r0HSJI5iGzRNagfyd9pBaX2qrd11flE08ex3Ico63bJLf9iVN5e1Ioftbg1xe/vAQm5DBzr2IxGlUkZi1+uCreQmn2m08Z4iB8532cRukUrYzqiyQ4noLrjkTKShe+FwrqFnm0uRoMhJJAzzq07x4pxWZb5LCm/x+hwLNjd29pA==
X-Forefront-Antispam-Report:
	CIP:216.228.117.161;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge2.nvidia.com;CAT:NONE;SFS:(13230040)(1800799024)(36860700016)(376014)(82310400026)(23010399003)(18002099003)(10067099003)(261102123227099003)(56012099006)(261022105027099003)(261026140227099003)(261028144727099003)(261022075727099003)(261021121427099003)(261009223027099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	VfpkeBmMDkLLQe6S2HViTFtxXmfZasiVGA4mBvpzBGkqI8noAxF8M5AEc2K+ezfAd1j4LTMufua2YwjIvt6883Be7NYfzTEOfen5jKeOb0JeW1bmyxmE85NllmEBYX9Y66KpR+yly1Y8QTnD1Z/GAYydgUcwKmvxPZL1Zrr3BdGFEWK09xVsOOQrhFRZA06VJXncms98wZS/pY7B5UesAD01s7YziMRJStbJs4boT59GLp47Go/5CFQBGQWYt01+BiYwD5SJVEo1GctxVZ9ufjYka51pE0QwL4ZKzvr/kqU++ZP4KCEcpPUtisRwILTC0DkUYe9TBkW0RnKKKaqDtbwbG7CzVwlpspVy528zPMWHTpvKu0uKOTtJujQYKASBIHFQS+su6DumqrnTmXBhsYvzKq5nB/gxyTyuh7r/WWBTkIyZEhWaWOoH5HzQB035
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 13:37:47.1071
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 2a344020-424f-41ee-6271-08df578bf166
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.161];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	PH1PEPF00062F2C.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR12MB6988

Commit bd357ffa1145 ("reset: core: Serialize concurrent deassert/reset
of shared resets") added a 'can_sleep' flag to indicate if the reset
operations for a reset provider can sleep in order to serialize shared
reset operations. The Tegra BPMP reset operations can sleep while
waiting for IPC completion and therefore, set the 'can_sleep' flag for
this provider to serialize shared reset operations.

Signed-off-by: Jon Hunter <jonathanh@nvidia.com>
---
 drivers/reset/tegra/reset-bpmp.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/reset/tegra/reset-bpmp.c b/drivers/reset/tegra/reset-bpmp.c
index 4c5bba52b105..ef33bdc94b0b 100644
--- a/drivers/reset/tegra/reset-bpmp.c
+++ b/drivers/reset/tegra/reset-bpmp.c
@@ -70,6 +70,7 @@ int tegra_bpmp_init_resets(struct tegra_bpmp *bpmp)
 	bpmp->rstc.owner = THIS_MODULE;
 	bpmp->rstc.of_node = bpmp->dev->of_node;
 	bpmp->rstc.nr_resets = bpmp->soc->num_resets;
+	bpmp->rstc.can_sleep = true;
 
 	return devm_reset_controller_register(bpmp->dev, &bpmp->rstc);
 }

---
base-commit: 065bc586f60ad077f3887e9d1ebf3b8b9600aecf
change-id: 20261211-tegra-bpmp-218339697db4

Best regards,
--  
Jon Hunter <jonathanh@nvidia.com>

