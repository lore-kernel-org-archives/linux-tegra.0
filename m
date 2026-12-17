Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.4
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797499999;
	b=E6t4NnfNPPjO1QJ+IYf8VZ0wdJhNvR0N11dFiQkDau5kb4MQ6fWNyi2/J8rEAAqlNnQb
	 mnHZwteZtLJLQTDygMKKwsLWMaHe8oFb6+KCY3es9KBL041Q33B/LVbkVPMVslUA+Pn1f
	 NGSQd5+5fhVwMxTdnQPkTGtaT+w9rgxx74D0Ay+edg9ISQyP9Szq+RL4kK8aG4RwsC0ei
	 AATqobt7GHpiJQY+WE9B+1rbTDWA4lJ+R3c+i9ad2vtayCkp/txiax3lEd2hmA2OzpqVa
	 hPUdUWIWEWotb+h1OFaK7zSBWbwLL4dc4MDPRAShJGo5qr2ApNju9Bs9nsRNoiXi08w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797499999;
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
	bh=wq7SqlSLmt1fiUWKdxqECZrsCUYvK3/HFur3ZKz84bM=;
	b=iz8g6Edcd5903ipstYGkatAtMijwehEVTVUd0bmJKeVezbZ6VPavmRomqwTFH4QPK9Lq
	 WejOCeL2KOU047TML9nou7aJJ2Nm+kXh9l818o6sSOobkdc1s5Mh2BNwkB8aCEh4nJBbc
	 fEpqq2MNJ18SWSWXGATm+jhCU9d+82/xBtSqtRQq/0MSMzzj3XEEQKeF7U9j4WWJWfXcZ
	 1JT4Kgr4et7nDPV/aGmfp27MFTp7opgpexs4rPyQ8ussTr475QzKmRZ4UaoS55mElfZr0
	 nbOKi4X5/pEPkkB9ACNJirMsfRIEm95Y3hn/apdbgvYk9wZuPV0KDjYo7FijDop0HFA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=mQIsc5tD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.4
Received: from BN8PR05CU002.outbound.protection.outlook.com (mail-eastus2azon11011004.outbound.protection.outlook.com [52.101.57.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10974606A32F;
	Thu, 17 Dec 2026 09:33:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10974606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=mQIsc5tD
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=banZ6t9TFi/iLp6+5RszgUXSyCPfJVPSl9+Qx1BqR/9yp3CPZpwpGQYzDszm0Qg7J7x6LCOW0y0hyvAUpkEINC2Sni3M4xc0huicpjQQVJNKLfqOZnSjZp7z3fbNOKU5AOMwwUl3/A5kjjl/TIsfFGxkYKXrx67PZB5a01Krum/M0WPI//aF0GfsmCxBr8vfEPNT6iNfWSz/Ndbfqerc8a0pUAS1T0sJSDcTeoGWGm7fiTw2j6NLdQaB7FoNggOHThDNlhWDz3hPJiOK4Jvmj3urUFJ20qE2sOs1bP7pGYJfOuFi3onhXGWJVcHkE76g3yWs8tDk4XR/mHnv4N1aBg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=wq7SqlSLmt1fiUWKdxqECZrsCUYvK3/HFur3ZKz84bM=;
 b=LF6e2LXlLduOu4/ZAgIIvFHwCpErbrENBnnizqAP7ujk+B372YjWCHNEYA4RG4jyGSHZZUJEhTu91XbjZsGtJYfsAEctB0J8OGCzldf0zJosOzTR712PyYWmJQwfDx4umaTYlZwdSPMwYH+qQ1ib4Dv1P4Jw29t7kxd0443gQPY/8/VSc9G+l6WFlFVzU5VmIS3nRLkjPWBVlYWJWZlUndgjIRMegUOI569tajtPH0GCvwvHR8MAw9Yx3qbQJumdswPcIUP3PfsSBfR3pjqUld7DuHrhV18YhdM5wSYkPzVdih+p79srlzUdCKfBcznaKTvs7L4QiQ+kb0V/e0u8Yw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=wq7SqlSLmt1fiUWKdxqECZrsCUYvK3/HFur3ZKz84bM=;
 b=mQIsc5tD2Oc36xDpivjyzSIp0yA7B/WCmuq2eGpMnJKkIPtIMuDxocCyXh/Bc15I3S3ww+RPasIQsZv+Vx8lQFM3N8pMboeSf5DfPoQ19rv+bx+mLlpnRnzE2NE/FmLneHcFT2O8dn6YuvkdLBaxjK3ef6Cx2G8wIonuPdb6ShoqRE2zmz0FkdzdK4z7B7CcjilmXqLIlzOEywXKmZfLC2ax2qjJ5k01KKlcixeA1BsfOvOmHkRuL3iB1sM/qrWhWg0uDNTTuLj1xf7nJQQIuPBTCrNJ5X6Pv+lQtmIyCEIOnXz7hsQBT0zC+YulUfgQwNB0h/1VILUiEiswduNkoQ==
Received: from PH7PR17CA0066.namprd17.prod.outlook.com (2603:10b6:510:325::15)
 by CY5PR12MB6528.namprd12.prod.outlook.com (2603:10b6:930:43::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.16; Thu, 17 Dec
 2026 09:33:14 +0000
Received: from PH7PEPF00000012.namprd21.prod.outlook.com
 (2603:10b6:510:325:cafe::56) by PH7PR17CA0066.outlook.office365.com
 (2603:10b6:510:325::15) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 17 Dec 2026 09:33:13 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 PH7PEPF00000012.mail.protection.outlook.com (10.167.243.106) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.3 via Frontend Transport; Thu, 17 Dec 2026 09:33:13 +0000
Received: from rnnvmail205.nvidia.com (10.129.68.10) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Thu, 17 Dec
 2026 01:32:48 -0800
Received: from rnnvmail205.nvidia.com (10.129.68.10) by rnnvmail205.nvidia.com
 (10.129.68.10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Thu, 17 Dec
 2026 01:32:48 -0800
Received: from build-sheetal-noble-20261014.internal (10.127.8.14) by
 mail.nvidia.com (10.129.68.10) with Microsoft SMTP Server id 15.2.2562.58 via
 Frontend Transport; Thu, 17 Dec 2026 01:32:47 -0800
From: Sheetal <sheetal@nvidia.com>
To: Mark Brown <broonie@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>
CC: Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, "Thierry
 Reding" <thierry.reding@kernel.org>, Jonathan Hunter <jonathanh@nvidia.com>,
	Sameer Pujar <spujar@nvidia.com>, Mohan Kumar <mkumard@nvidia.com>,
	<linux-tegra@vger.kernel.org>, <linux-sound@vger.kernel.org>
Subject: [PATCH] ASoC: tegra: Avoid resetting an active AMX
Date: Thu, 17 Dec 2026 09:32:47 +0000
Message-ID: <20261217093247.3984225-1-sheetal@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: PH7PEPF00000012:EE_|CY5PR12MB6528:EE_
X-MS-Office365-Filtering-Correlation-Id: 4ce1a262-ddac-4767-b935-08df5c20c5e5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|82310400026|36860700016|23010399003|1800799024|11063799006|56012099006|261009223027099003|18002099003|261102123227099003|261028144727099003|261022105027099003|261021121427099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	b4Ix1JpSks4W5s2YFHsEIDaYH83HPeZESWpbZkOS90hmGoeU02yeW0yM/WwXuyzgbXVi0ZRu68C3lzfANb/QOLsExLih1gxJw+GO6JcM969DvOzt3o3VtB1AlDYb+SSuoDzMfNajqNOmPM1V1E3SQPuxHXEkW/xAEyt4Axecx9g0MQvt5yhBVJeyboOZ09PSztyd7Ulequ37Unes5v+Y+IEgNIE2fWLfyxGZq3MBtUrtuyimq209hMTW2Rsjqc3Q7/M5lw8hWbhHpES1KK7051T5peWSOObKNdzqGEzd98u92c0wjdTI1DKQnliH+uR1SiQtDcz1hM6zjDpvU+qD3hWeoS/syJHABOjs1WMHBIzJdPlEJzaVKEUbxFOaZiOKYsL2Axuc+6sdYK/5DhRZ8KfG2sZVDUz/cd/+TJIjmwNlANPXpeqmXUdlFk3b8yBQA0l9xL0oHLt9oKJXOwDIk7zLnLEbxR8+rAFaZWheVabACxT9Oj1RR8wg/Qa87pPXddn55chNp/LVsMKdKoT8ySLoCrvd4LNlluektscYkafQONxwa/z9Ahf77C3o38t2bMGFI1WIuihkBLZvTdFqsIm3kjpZiNZv1JDNbQCzg1VyIiWOsJJToDL1UDyj99By4NAm15meO7SWbyln7vEMGM/Z5H38UMuQDeDZEj1JlrApAcAgyj+VMiJXlg75Mo8FYmn9FU3sfcR+GH+g3/pbOg==
X-Forefront-Antispam-Report:
	CIP:216.228.117.160;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge1.nvidia.com;CAT:NONE;SFS:(13230040)(376014)(82310400026)(36860700016)(23010399003)(1800799024)(11063799006)(56012099006)(261009223027099003)(18002099003)(261102123227099003)(261028144727099003)(261022105027099003)(261021121427099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	4+DSQnLgiX76AjYfcV0CAwlbqFXTLCqI3RwaXNzgRkW/TQ4BhtttbxJQf18gIaDkseUlqS06YMmnV/QIRE9rWlDg6/MC/oJc+VvY97VQ9OW3+EUUqGZ7bh6+FAUmBKHPOX8s8zdwepw454YciI+BFZ92bs+JqElsV1j3dbwId8E40D/AHgppVJDDQiiy8qlq0/s+bVRUJ4IaRvRv7QuclpeCXWf2TtCt9Ipwd2/pZRMLfzQvC5cf4AMsUBcuZZ+A8snEsfMeje1beDC6FZYDRcBi7ujnr0suxDVxkB0EcJNh3ax1rnvuTE+HBXrNgc0dKtnfcZoec8zbNXNNzg2sAJc766SQmk/ApqQ8Plmqd6AgK/Uo5ML8es3iKD6a3Z4PR57tTXK4MZj0TXuAveBira/0jSVjTKypFOa/eamY4Bc+hhlcWPP66hzO6jDtGLul
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 09:33:13.7872
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 4ce1a262-ddac-4767-b935-08df5c20c5e5
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.160];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	PH7PEPF00000012.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY5PR12MB6528

When opening the opposite DPCM direction, the driver polls and resets
the audio multiplexer (AMX) even if another stream is using it. This
causes a timeout or disrupts the existing stream.

Fix this by skipping the startup poll and reset when snd_soc_dai_active()
is nonzero.

Fixes: 77f7df346c45 ("ASoC: tegra: Add Tegra210 based AMX driver")
Signed-off-by: Sheetal <sheetal@nvidia.com>
---
 sound/soc/tegra/tegra210_amx.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/sound/soc/tegra/tegra210_amx.c b/sound/soc/tegra/tegra210_amx.c
index a549995896ff..7ed23991a91b 100644
--- a/sound/soc/tegra/tegra210_amx.c
+++ b/sound/soc/tegra/tegra210_amx.c
@@ -103,6 +103,13 @@ static int tegra210_amx_startup(struct snd_pcm_substream *substream,
 	unsigned int val;
 	int err;
 
+	/*
+	 * The AMX may already be active if another stream is running and in
+	 * this case there is no need to reset it again.
+	 */
+	if (snd_soc_dai_active(dai))
+		return 0;
+
 	/* Ensure if AMX is disabled */
 	err = regmap_read_poll_timeout(amx->regmap, TEGRA210_AMX_STATUS, val,
 				       !(val & 0x1), 10, 10000);
