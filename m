Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797499990;
	b=K8EZbMpPKrIsiiAzWgR3s+SRtraDBXZciPI0OCyyUzT+pn9Z17p1uJoLrcAh3GIS29vs
	 UXAsHhebfbXCjXG+GtmnihCxkDJlW0nY64hzv8BlsPBGhsFqt7AXejV7N2FFbxmTXaPbY
	 4BqHitBLQj3qQGWiXhb/t9WQMwm8RR8daJuJyhhBfM21gtHNRQdnmj4YqN67cvu5XlrAd
	 VxgSbZROzppagPMG/0+YALMSYlzJLimG8SVVsQgIFqXhyWqfpJMV9KexSvGWD9Y57hmLB
	 0ZMY4H5SQAqfTP9++5R2vWmdLhUtm4pmP4hyOeJq/1KeEYjlskJKP6voDTmlwYQ/T5A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797499990;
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
	bh=v1YTFQ5Y6tgvaOPBa62U9bBY65V6S8rXMYRzg+DrmZs=;
	b=zkDsTR7bz4sRSM6G9NNxjXoeDm79jtpW1C6SrUJbjCkVzmV2Lq7eHU3xqNudckNsg2dw
	 XTMZ5zIE0gMK7GzcgO4dmTqCyH7QwxiibZITwZ/eitJTFlEzXwPCGD7T8Ak9Ylqe4Ueg2
	 SseTPJtgDWFnRBBN8crlN9o9XLHWOQT6b9WkzWThryY1/KM1A3f9nlDyW3OxLPjSrKfUt
	 uVILefu/jS+nh2KM2Sf0lOp6QblmO2CE44Hz1pWpTla7fXBPzgdtu9bOFNEHKRcv0u/AU
	 M5BJNocCJa+6xpQA91+kBhJsS6L00glXfrBOFPY0/8w7r92sVxqhPRhIEazU0ki1dmA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=aXqWf4yc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.48
Received: from BL2PR02CU003.outbound.protection.outlook.com (mail-eastusazon11011048.outbound.protection.outlook.com [52.101.52.48])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EC2F606A31D;
	Thu, 17 Dec 2026 09:33:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4EC2F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=aXqWf4yc
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YynMDmIeednSO7z73UrIBUrtui2B2/hWAj9KGW0Anmdyer2AW53yQPsx5fh3f5sY2vSqH6SJ2JqcSaOT7EyW73Fa3/u3d83HSGYNexOwbfOxfMu/ONea22hBXjk8Wob0b6hFrb5J2xRCdnroUd80F4DkCudlCA/9oYxxBXnflh+N53cd6yap2lJtESIqNZo/UpezGbzfVcwBMldYwYwJKwzwUZGIKWCCWqpHncGCiXFdzNSWn9CWWiSVemn9sBA10e6fudgviXCPDU1rkAvUvfjoOhp0QKI1BRz6yOMCKA3nuiut5VOn02+TUE4kPLDRU1lToL8GIRNF3bLA8q/0SA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=v1YTFQ5Y6tgvaOPBa62U9bBY65V6S8rXMYRzg+DrmZs=;
 b=cBT5Ie7Vk4W1PZq4gNTfGGjGdz0W79ZAqSKnAt3mbMgmP9j5lUy+D8kwr9jSgt80MLZWdPTbBRWOoDPVgq15p/0DzaOBGq7ehg1Rwiy9POw5yy/gMAmzRtw86Hg3cVMl+rzieaa5XdIprH1d90IyXxFJciQMAM6T3wxgor8csERx8nC8r7+WZzHedTr8hRaWrnrX4tQwokFs2QmzCmUo8PRzSt3mMm5sQMPCvaEtwCU9oHRxkQUhM/uSfHjgwQTae4B07H0/bEZEvefLnufTsG0BenSaeYdiXNRMJBhZXxy9DY/qOvs5lqY04/EbvOPeGI3/U2Rh6F9dkSohXeIo8Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.118.233) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=v1YTFQ5Y6tgvaOPBa62U9bBY65V6S8rXMYRzg+DrmZs=;
 b=aXqWf4yclEHZAz1KaBFCvkHqpY1riRkH5erAMPNGlB8nA+d1357N7IlZXIufQdjkFEvugCkKMegyjuSa+loGrSD38geasewh3HJIvGRFMKLeOcLMQMScL5+bBbKC1bqr4cm1Y4PwhT+YG50QpOazUk7HYNXxSf3lnWy4uRfd3dnjrXPHs9aSQ2+yLkWd5jo+Jo38bhpFa/CEFCaEdsEk4MNCCmyo3j1HhCELIFj/CYxnvSFHAST0zS2Htt6nG6ktsU5Yuup81V/BA2r2/+/s73XPoylOOA/wy3s3qMWYodADWUDecL5x6jnrNMzNliNmFE85GJjzhAF4Jdul2qCFCg==
Received: from MN2PR20CA0040.namprd20.prod.outlook.com (2603:10b6:208:235::9)
 by BY5PR12MB4260.namprd12.prod.outlook.com (2603:10b6:a03:206::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Thu, 17 Dec
 2026 09:33:06 +0000
Received: from BN3PEPF00022BBE.namprd04.prod.outlook.com
 (2603:10b6:208:235:cafe::97) by MN2PR20CA0040.outlook.office365.com
 (2603:10b6:208:235::9) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 17 Dec 2026 09:33:05 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.118.233) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.118.233 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.118.233; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.118.233) by
 BN3PEPF00022BBE.mail.protection.outlook.com (10.167.248.119) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 09:33:05 +0000
Received: from drhqmail202.nvidia.com (10.126.190.181) by mail.nvidia.com
 (10.127.129.6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Thu, 17 Dec
 2026 01:32:50 -0800
Received: from drhqmail203.nvidia.com (10.126.190.182) by
 drhqmail202.nvidia.com (10.126.190.181) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 01:32:49 -0800
Received: from build-sheetal-noble-20261014.internal (10.127.8.14) by
 mail.nvidia.com (10.126.190.182) with Microsoft SMTP Server id 15.2.2562.58
 via Frontend Transport; Thu, 17 Dec 2026 01:32:49 -0800
From: Sheetal <sheetal@nvidia.com>
To: Mark Brown <broonie@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>
CC: Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, "Thierry
 Reding" <thierry.reding@kernel.org>, Jonathan Hunter <jonathanh@nvidia.com>,
	Sameer Pujar <spujar@nvidia.com>, Mohan Kumar <mkumard@nvidia.com>,
	<linux-tegra@vger.kernel.org>, <linux-sound@vger.kernel.org>
Subject: [PATCH] ASoC: tegra: Avoid resetting an active MVC
Date: Thu, 17 Dec 2026 09:32:48 +0000
Message-ID: <20261217093249.3984283-1-sheetal@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: BN3PEPF00022BBE:EE_|BY5PR12MB4260:EE_
X-MS-Office365-Filtering-Correlation-Id: 5e186a7f-79ef-4d44-4975-08df5c20c0d5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|36860700016|1800799024|376014|82310400026|18002099003|10067099003|261021123027099003|261021121427099003|261022075727099003|261026140227099003|261102123227099003|261022105027099003|261028144727099003|261009223027099003|6133799003|56012099006|11063799006|5023799004;
X-Microsoft-Antispam-Message-Info:
	fuIelJ3a+6XRhjL9iWz/uXRZmqFbL6DZGSAKCekXkwRJNFdXRntUriRYt0ouZNvWhFEi5f/Dy4GStS17H+SlVway1kScj+vom1sGtP9/DHtBVoj9m7N7Gt4+hnxNkcHSwvdeZTROjiLdp/mNk0dyBd/L42wOcXD0X++eAqvXc7yq42k8ykDZMvAZCbdeMONygjgQN/ivFuAxEQC5zrFH+ZWd14/tyiZ6guJgrqiqzWl9dHf6T1utyS6epXRWwzjaDa1p4OYvipkdp2Yim1dkpN4N2zChCcv9Q0rKtWrqldlNFK4y3bhWG/xLrMRxIIKnOyHX4JUr2OBAVNQl8tv2ES0UPJnEtQKXrEi0DQSxVwBbX54vXPsHOW7hX6r6vn+dEpvY2OSGETStbOn5hizmUojcvOhhGzYaevJtny/wyGoNRt0Rke1r1mWmWCVSPwSdgQPXGDG+TY+ad40un/dxQXXYjMuNZJOEe6lR3XoT6vn7Qk9TbSzCV5cIw8w2iOvGR8IKsTVy1zhCo0xmhCrZtE+OQCLDUt04SqP+xWPFWNwEELIBQSvCcTZkjXP+UPoPxV6oRaxxqyFhcnpG68Xoh9mYU8lbRleG+iPlzqqHjVP4W2Sm27/PzP3ftAJanxD6J/3c0jARdSxGXIYqIhyc4IhxnDBNTQ1uo/0EWc9C/TMH/tzXgTysjgWhO7rp49xqPB10I9Pc7oGlnGbe4kepgQ==
X-Forefront-Antispam-Report:
	CIP:216.228.118.233;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc7edge2.nvidia.com;CAT:NONE;SFS:(13230040)(23010399003)(36860700016)(1800799024)(376014)(82310400026)(18002099003)(10067099003)(261021123027099003)(261021121427099003)(261022075727099003)(261026140227099003)(261102123227099003)(261022105027099003)(261028144727099003)(261009223027099003)(6133799003)(56012099006)(11063799006)(5023799004);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	LPo8jAW/+b+Yb3PmZkhy5dvesHPHe0S2OM0tVEpFbkO3x5F+Xd9oYa8bngE/zZuB4q5a52kn9GMpbsOLn9Ol/ZrUsijC11KhWEuV4qg4Bvm9lU7pynRLoumzmGJOm6G7cqDpp0ZrrMyo7NGImq1miEZBlfRyFN8xuL4ymCJ/O4nb09Defo+4dHWpNiNW6QxIlAe8onkeu0qXMjW6K0DhHMpo56D+H4UsG3Nr9lcdhLGp5WaEoewydZp6XFQ5ym3ilgOYHXDFU0FQG8fHyedWmw5Nqrnuj169RuUVgy2HUzSb6qBP50WXMX90u5u1PwPvyaxzXq4UUTL6iK22wyWlQ0f8oM7jamCCshr22V816jF2dy6OiwznuUo0nkN+WlxEUtOoBIGMfQSmVRSiyWr6TQ6qOG1Qt7eZoBvsLjs4Ujio7L8HaptsEUXIdEC2FTxD
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 09:33:05.2007
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 5e186a7f-79ef-4d44-4975-08df5c20c0d5
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.118.233];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BN3PEPF00022BBE.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BY5PR12MB4260

Playback and capture can share the same MVC TX DAI. Starting capture
while playback is running invokes hw_params() again and resets MVC,
disrupting the active stream. Since the shared DAPM widget remains
powered, there is no new power-up transition to re-enable MVC.

Fix this by moving the reset to startup() and performing it only when
the DAI has no active users.

Fixes: e539891f9687 ("ASoC: tegra: Add Tegra210 based MVC driver")
Signed-off-by: Sheetal <sheetal@nvidia.com>
---
 sound/soc/tegra/tegra210_mvc.c | 24 +++++++++++++++++++++---
 1 file changed, 21 insertions(+), 3 deletions(-)

diff --git a/sound/soc/tegra/tegra210_mvc.c b/sound/soc/tegra/tegra210_mvc.c
index c39d29566209..46e0ed8e39ff 100644
--- a/sound/soc/tegra/tegra210_mvc.c
+++ b/sound/soc/tegra/tegra210_mvc.c
@@ -461,14 +461,20 @@ static int tegra210_mvc_set_audio_cif(struct tegra210_mvc *mvc,
 	return 0;
 }
 
-static int tegra210_mvc_hw_params(struct snd_pcm_substream *substream,
-				  struct snd_pcm_hw_params *params,
-				  struct snd_soc_dai *dai)
+static int tegra210_mvc_startup(struct snd_pcm_substream *substream,
+				struct snd_soc_dai *dai)
 {
 	struct device *dev = dai->dev;
 	struct tegra210_mvc *mvc = snd_soc_dai_get_drvdata(dai);
 	int err, val;
 
+	/*
+	 * The MVC may already be active if another stream is running and in
+	 * this case there is no need to reset it again.
+	 */
+	if (snd_soc_dai_active(dai))
+		return 0;
+
 	/*
 	 * Soft Reset: Below performs module soft reset which clears
 	 * all FSM logic, flushes flow control of FIFO and resets the
@@ -484,6 +490,17 @@ static int tegra210_mvc_hw_params(struct snd_pcm_substream *substream,
 		return err;
 	}
 
+	return 0;
+}
+
+static int tegra210_mvc_hw_params(struct snd_pcm_substream *substream,
+				  struct snd_pcm_hw_params *params,
+				  struct snd_soc_dai *dai)
+{
+	struct device *dev = dai->dev;
+	struct tegra210_mvc *mvc = snd_soc_dai_get_drvdata(dai);
+	int err;
+
 	/* Set RX CIF */
 	err = tegra210_mvc_set_audio_cif(mvc, params, TEGRA210_MVC_RX_CIF_CTRL);
 	if (err) {
@@ -513,6 +530,7 @@ static int tegra210_mvc_hw_params(struct snd_pcm_substream *substream,
 }
 
 static const struct snd_soc_dai_ops tegra210_mvc_dai_ops = {
+	.startup	= tegra210_mvc_startup,
 	.hw_params	= tegra210_mvc_hw_params,
 };
 
