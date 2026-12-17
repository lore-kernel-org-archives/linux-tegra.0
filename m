Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.208.34
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797499996;
	b=0WhMn1REfxCHVAcjpU90QOUt3Fn2ZsP/vH+N/RclUeVKKsY9Lg59kZXI8fsLZ1F/LsEg
	 KSiPqq5ylTxN4IPSP6yRg7w6KydinlV74yh/7ejqZrTyisaMQo3BbuUzmTbZ2K0J4ryaO
	 UI3AIQELUQDjqnIq0RIoWm1UCGTUQLLoMLHqaFAq7APJhJn4/tCHvYRsE8gq7o/IFBo2y
	 KIrWj+r5k0eyUFaufg1J2Rtb9vGYVwHLMoXJJ6/fI1cZ9jIoy+Aw92JDmiIF9Fnz4Vc42
	 i2Pdy9xakv4DvP0eklFkW4gQzzBM/MNIKrLRHsT22hgUI55z6veiJsdKxyMoQuuhpnw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797499996;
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
	bh=nBh0t5dXQWQBcm5nJAxf9gOgtqMrMYD2eI9nGjx0T3w=;
	b=WXmTyJ2lCJ8WNshXsVDlFw7NYio1QS8H/b5ZP3GKHUoaBdlUBO+DKZuFPZ6mBLSaCqZ5
	 ubTFiwJNcyxHUSsPUxfRmYQvwlW6hBxi6VVf7kl296eeXMHs6Pov/dbXxfLME6eH1UT2s
	 8lwjaRZ4cbxecvOmRSqjMBjU8Op5W3o56w8JQVTRkVbaEwx64QxBYlLExtvGRjk3kMXgu
	 mZbLUx2143Aafdbl2BYgF1LiFtN3814jlebY4CKiZIOAbEZbSSpHKjDcVn6t7IsqraSM5
	 LcnaEY32QC+5V1BmDlUmnUCJ+wK85Syw5TU3rcvsX6Eqs7A5TlZTnLcxO4gsxMcsspA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=X6RWeEoJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.208.34
Received: from PH0PR06CU001.outbound.protection.outlook.com (mail-westus3azon11011034.outbound.protection.outlook.com [40.107.208.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D457606A32D;
	Thu, 17 Dec 2026 09:33:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D457606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=X6RWeEoJ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MUfb2iEWLwhSW9dMIjnOTc/SKKv1m0LfmmTzF4zLVW9WdnwMYFEMXuHhF0R6EGZPfd2XwjXnq42Rq7cSAgAxyiyZhbV56I0iUIC5besaTWAhyRPl4EqvOZ9KbJYFNNzzxZa8BGGkuda/QpZp6e7cGRxFLXY7j6e7UPzxcL9UObbqNCxo4WTj2aQzTamQnN7dRAMLcpIUXT580Nxo8m9KV2LNWlKPaPncJWVWFiRqeBXAoid54zC/wot0qoS1EMeuUnkMBDvznRqUkMVDVJX0e0S2RVXAzjpLXOijmkYJv5Ls5wuTyGcUAxgtpuJulG539HTvLwOu0BRsfdnHSEQ86Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=nBh0t5dXQWQBcm5nJAxf9gOgtqMrMYD2eI9nGjx0T3w=;
 b=D0Z9LKWSrXexkKXoNB1CXj2XVm3t80qgjof9dT/HnrHxjcP72kpqIEO0f3v6FeEolP5KLAbClAlx8iaBBdATZbJSK5bHullTwaOaRzI+NhJa5XBteQFVXqYfupcbP1jSLSwjoCgwo5l+6z9okKeopGjpmrXPiyJ5lMRdoTwRDUAwOqeWjZYneRLM8YEOizM+LDn9WvSNUEhv0ilKLLOZMrKuFUhGkX5f351UYGARmGE4XWHsSX6sSFlS6ngXYEp1nxB3j2im/MUzRnzraCkM2q5K5s1Ham3AKfVP3wqi6FzlvRfaTLs3wTxJNKTqplSWyRC5MwH552FfMjEtANsieQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.118.233) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=nBh0t5dXQWQBcm5nJAxf9gOgtqMrMYD2eI9nGjx0T3w=;
 b=X6RWeEoJsB1q4tF4e2jLw1afTqsrdjLKXT11JFl1Hg5mcII95CWt1ZyITTH3J/pga1Kv+AMnYhESFQu5I3mXdqBA4yfLPEWsU9zrJg8RboDhsh7uFNzIMfDXN5UqttRucPQXGrvBsIl9Kd4nT1NQKjMjA60PizUGoa3WDn7pGijADlqeMPkmTTDdVukcCFG7N7HIt9WJ89voO54zqTAbwCo5GjuUFmoA9JHxXSxRsMkCat/zuM6sqLk+SC1S/Gn79khkd9QEdpMdVcgIEBfxbLp/aZtUJvL1S7WioJj1CrRlKe3c0Jpy+ZZL0d73trFK/suyIT9qK8l/x9o1b+GsjA==
Received: from LV3P220CA0075.NAMP220.PROD.OUTLOOK.COM (2603:10b6:408:2c5::16)
 by MW4PR12MB6900.namprd12.prod.outlook.com (2603:10b6:303:20e::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Thu, 17 Dec
 2026 09:33:10 +0000
Received: from BN3PEPF00022BBC.namprd04.prod.outlook.com
 (2603:10b6:408:2c5:cafe::87) by LV3P220CA0075.outlook.office365.com
 (2603:10b6:408:2c5::16) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 17 Dec 2026 09:33:10 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.118.233) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.118.233 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.118.233; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.118.233) by
 BN3PEPF00022BBC.mail.protection.outlook.com (10.167.248.118) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 09:33:09 +0000
Received: from drhqmail203.nvidia.com (10.126.190.182) by mail.nvidia.com
 (10.127.129.6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Thu, 17 Dec
 2026 01:32:52 -0800
Received: from drhqmail202.nvidia.com (10.126.190.181) by
 drhqmail203.nvidia.com (10.126.190.182) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 01:32:51 -0800
Received: from build-sheetal-noble-20261014.internal (10.127.8.14) by
 mail.nvidia.com (10.126.190.181) with Microsoft SMTP Server id 15.2.2562.58
 via Frontend Transport; Thu, 17 Dec 2026 01:32:51 -0800
From: Sheetal <sheetal@nvidia.com>
To: Mark Brown <broonie@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>
CC: Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, "Thierry
 Reding" <thierry.reding@kernel.org>, Jonathan Hunter <jonathanh@nvidia.com>,
	Sameer Pujar <spujar@nvidia.com>, Mohan Kumar <mkumard@nvidia.com>,
	<linux-tegra@vger.kernel.org>, <linux-sound@vger.kernel.org>
Subject: [PATCH] ASoC: tegra: Avoid resetting an active ADX
Date: Thu, 17 Dec 2026 09:32:51 +0000
Message-ID: <20261217093251.3984335-1-sheetal@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: BN3PEPF00022BBC:EE_|MW4PR12MB6900:EE_
X-MS-Office365-Filtering-Correlation-Id: 8e5bf205-9762-41a5-7b35-08df5c20c3a2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|23010399003|36860700016|1800799024|376014|18002099003|10067099003|261021121427099003|261009223027099003|261102123227099003|261026140227099003|261028144727099003|261022105027099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	wMrL1czaju8deLz65qjaBmj8usRUpLYU+VBBeO/4V5rSlIji7i6faF+3sqGa2Avj9ri4rI4sOWqhLdj1jx37baPrZtaoSkFFAIV+YE1ZmOI21u8boKEAS0pX+HWu/vpffAvcEO0/0ms4XTOgFB6LSeWqnbkNbqk7AIG4osqSt5ENc38U86bsOFBQRyivWHJNohErXX52HTpApjIaaq4CgcPtkWDgJ+h6G9b3UmCI2mMu8zojPdOmqc48DWRmG2dD6oojF1xfuIoAzUa78AzR79nyl+LZoBMh2qMgFNFUEaEH6v5ZXjzdBXzLWYZ/7U5OLgYcOlbuupc1y3oQ485xsYdGBwZiZxqZkzXpe6YR1q3kdxyp9xWcKUuXbnhc95tqrFIfvqvADNIos0ndkRi+zqpqGMZnMyaCjB6HXb+HeXV1waW0aKfwaOtXNqChHzCNlKrztnb804Yb+s4yQ7WTLBWx+h7e0hbkbh5EAcLoRn7BT1s6uT7t3JhV/7UMp0mB+lRSuQhD53La+7w/YqmqEv3aUThOD3i6zm2e0tFkeLpbTefDHgnZUkG8NErjfP4g2xpBU3XkUl0ZEC4kt73drUBpmICWEe0hDDnRpSX0CVHhwD8EridH3mJGRNCz3zqayqpFXrqbGahPCWpOhwACWD+UzXcORUQEyDmbeIWBN68aif0NzW7n04s+cDNYV6v88+U0btSsQb8r5s3/Y2ghDg==
X-Forefront-Antispam-Report:
	CIP:216.228.118.233;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc7edge2.nvidia.com;CAT:NONE;SFS:(13230040)(82310400026)(23010399003)(36860700016)(1800799024)(376014)(18002099003)(10067099003)(261021121427099003)(261009223027099003)(261102123227099003)(261026140227099003)(261028144727099003)(261022105027099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	Fwfpy+WL2AEWrDyOfr0d41y3QPMOu/fHsYey5IRmFbAwLhbBhMJfXn2D3QdCRtLJNJF1k6EWfmS9TPg9WQuEQNWxl4xGCN0BCw/UUEbqjS8J1D6pz9jWck9z/f4CFGIGKmBiiM/wg4r5wvPUQibITrY8aWcoKvtNJD6ih3aHaefuyD2DKgsSBqpZ3YO/1avo2wvVXP6nKcAEwepGFWwRJodCisEh4+XEazOWGAqf6UBxZIvCginn5G4ikRQ97a7wjb+pu9HNCHOQkgcQCz/ZLiYkO6rmYMuGdsHDUndcg2M2F2gpgT8zTdTwWHw8jWsZU5HgmsXTh38YhCXCwtVShlqrUsCvHlni/1GBWbTrvx5ZCVKVZUU1tvFpkV3q1evHLMQT7sYceumJZ7z89UtcIgGAjhSpAOmpr64LGEzEdSzJLVcUXKhiNZ/TECdg0IAA
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 09:33:09.8912
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 8e5bf205-9762-41a5-7b35-08df5c20c3a2
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.118.233];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BN3PEPF00022BBC.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR12MB6900

Opening the opposite DPCM direction polls and resets the audio
demultiplexer (ADX) even when its shared RX DAI is in use, causing a
timeout or disrupting the existing stream.

Fix this by skipping the startup poll and reset when snd_soc_dai_active()
is nonzero.

Fixes: a99ab6f395a9 ("ASoC: tegra: Add Tegra210 based ADX driver")
Signed-off-by: Sheetal <sheetal@nvidia.com>
---
 sound/soc/tegra/tegra210_adx.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/sound/soc/tegra/tegra210_adx.c b/sound/soc/tegra/tegra210_adx.c
index 238527382a11..7a9ccc7c7d23 100644
--- a/sound/soc/tegra/tegra210_adx.c
+++ b/sound/soc/tegra/tegra210_adx.c
@@ -91,6 +91,13 @@ static int tegra210_adx_startup(struct snd_pcm_substream *substream,
 	unsigned int val;
 	int err;
 
+	/*
+	 * The ADX may already be active if another stream is running and in
+	 * this case there is no need to reset it again.
+	 */
+	if (snd_soc_dai_active(dai))
+		return 0;
+
 	/* Ensure if ADX status is disabled */
 	err = regmap_read_poll_timeout(adx->regmap, TEGRA210_ADX_STATUS,
 				       val, !(val & 0x1), 10, 10000);
