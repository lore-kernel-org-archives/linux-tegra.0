Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.55
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797499990;
	b=ffZ2fCQLg+rfkN6upJrijZrp8+rrIpcKnIYpnhxBllb+kdAJY8ex4sifLoIsCD0Te8Iw
	 G9I1zjkwmKuo/SlKWAKHAdNUZtEWWTxy+KWOcEQKArP+BBaNAW90fYeHho9IA+VL5eCjG
	 6PyZpdc9i88+Ez1mvu94m0nBVNqqhgo0AuXuOzJYnwFukp2jTU8Mdo2wHUDoIlIEE1VfX
	 ine9sglTEpozobQdqTyMI8nHbbf1gpC7B0cp9OHvpiJ7ZhZF2kiALU77kas2WuQCQbt9z
	 8DeukM/CpvWAs0kf/i2yNLDOHNEajkU2UpfLCMyytDf1TRmeKf8sikn8YVjCwBvDDaQ==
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
	bh=Rdrm+DHh7VWPEUGcpKYa8/6W8wC4ckMdQKiCbGTyKoA=;
	b=y4mSQccpD4OPMeGpn0Cd8bmlMqffueQyZi1cwP5h5+N6W45iF1IITbnlwdOk8B64Ei+n
	 CxZE+qPATSfx4RLfw5ExN2mochq6uTXg/eTqZgHqPTTmJgItXy6PAeQFE2W1aujrH2dHP
	 CCNRtXnODq3b1x+Vbq2sKebQXgcGJNRUhhKPqvDnYX1mCJJce9+zis3BKcnNhwrxeLMlU
	 k0ukQY+WU7971N4Jr8M0WTZqVnubMXnflHalHVhJc/W9KDdsjecU/YOnmgV9c1Ck1pptW
	 +AN+hgByba255Mg8VPFlrRonwS6AA9koTMeM4QWlOKT681uXJpm3YadJ2p9b5WinTCQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=IbMinj70;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.55
Received: from DM1PR04CU001.outbound.protection.outlook.com (mail-centralusazon11010055.outbound.protection.outlook.com [52.101.61.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A788A606A329;
	Thu, 17 Dec 2026 09:33:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A788A606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=IbMinj70
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Lib1Z7Bt6aaHlDjD9NZ8vQ52oeCTLIjiA+d53DTp9fbQWXwmN0VD8PQC33kFToWQghKgNy47UatLV6Bgvx70GBmnkUT5UtKMraVkA/v2/kwY79gz/oNNWOZdoNaelLqWEODEebi+o3z3KlDD5o6XLIjBEQ77q+8063uOZ+F3pIdDKjjdkhlJh3lVwn4kQm11FqU9cYa4Zm/+VpPSWBiKCa7IxwWQrhYC5KBL/m6Rshsu38VgHkKNtjkeaZNSEjYpxB/UpNgKFeUlftuOKzqUasqH9kyI90KFwLdkO6yuA0dysD0wneOMwC90h89Lmm9uU2bJXYOJuv0x8fe86KKIVQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Rdrm+DHh7VWPEUGcpKYa8/6W8wC4ckMdQKiCbGTyKoA=;
 b=nI5PVmAYDRvj/coRkRLmQ5ETfn1t0JgiWCkzq3BYUyg3CAylHaR3zmgveCi7Ol0qBkQ8x/1wrPMNrRsL308+7svHAEDyaHmyWi6hnbk8etoMk46t3QYW3Nb/JeDOwMdLwn/QLxjth/+BCwef0VNScYS9g1rhIxwdUPofsJZ5e7BmkJvq06AUt4TtYnoGbZhNjwVqsrJC6ETcCU6HhhmoSQ1X4g9BI31n2frpnKGscf0fEdyLayDi95cNf1fcEY7Z5IgEIUYF1YK+Ombr+t1KMk9ItaIREjzRTVENplPrsmPsjVETn1E8Z3VnV6EOCfPXu4sxrSCJAHkVXEVOCu7Wxw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=suse.com smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Rdrm+DHh7VWPEUGcpKYa8/6W8wC4ckMdQKiCbGTyKoA=;
 b=IbMinj70LWVC1YFEwLTPQduCFqTWcpbBB7UPOPboXSGRhujdq8T5emjcBhCLxv4X/R4Sr1Jdy3q8lbuXRoGg0rA4QYvzh2nSCRCr0RxhHMicygkd5JFsnLPnJ/aC/F3tmU4E0a+cLvglbFuadaWMXPoy7LUEFVF+SPVmkApj1Gb0+w3Kn8s6v7M1eyieULsMWEqKVf7MtbsYAe19L9EWjXWhpsaAdW23KA4knJVLVEpiIgwlccwuk1s+vNUBj3fup+OwB1bWrQXIsZH+E6wjkibHj1pelbnXl67ewGAiVFmrI0PIKQjR5NIxIhYj4oYyNDOzlqZDBZqMhtT+4koS4w==
Received: from DS1PR04CA0004.namprd04.prod.outlook.com (2603:10b6:8:44f::19)
 by MN2PR12MB4336.namprd12.prod.outlook.com (2603:10b6:208:1df::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Thu, 17 Dec
 2026 09:33:04 +0000
Received: from DS8PEPF000000E4.namprd05.prod.outlook.com
 (2603:10b6:8:44f:cafe::42) by DS1PR04CA0004.outlook.office365.com
 (2603:10b6:8:44f::19) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 17 Dec 2026 09:33:04 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 DS8PEPF000000E4.mail.protection.outlook.com (10.167.23.202) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 09:33:04 +0000
Received: from rnnvmail205.nvidia.com (10.129.68.10) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Thu, 17 Dec
 2026 01:32:47 -0800
Received: from rnnvmail203.nvidia.com (10.129.68.9) by rnnvmail205.nvidia.com
 (10.129.68.10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Thu, 17 Dec
 2026 01:32:47 -0800
Received: from build-sheetal-noble-20261014.internal (10.127.8.14) by
 mail.nvidia.com (10.129.68.9) with Microsoft SMTP Server id 15.2.2562.58 via
 Frontend Transport; Thu, 17 Dec 2026 01:32:46 -0800
From: Sheetal <sheetal@nvidia.com>
To: Takashi Iwai <tiwai@suse.com>, Jaroslav Kysela <perex@perex.cz>
CC: Jonathan Hunter <jonathanh@nvidia.com>, Sameer Pujar <spujar@nvidia.com>,
	Mohan Kumar <mkumard@nvidia.com>, Thierry Reding <thierry.reding@kernel.org>,
	<linux-tegra@vger.kernel.org>, <linux-sound@vger.kernel.org>
Subject: [PATCH] ALSA: hda: Wait for DMA to stop
Date: Thu, 17 Dec 2026 09:32:46 +0000
Message-ID: <20261217093246.3984200-1-sheetal@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: DS8PEPF000000E4:EE_|MN2PR12MB4336:EE_
X-MS-Office365-Filtering-Correlation-Id: 0ff043d7-8456-4c86-cf37-08df5c20c023
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|1800799024|376014|82310400026|23010399003|18002099003|10067099003|261102123227099003|261028144727099003|261026140227099003|261021121427099003|261022113327099003|261022105027099003|261102130727099003|261026121527099003|261022075727099003|261009223027099003|11063799006|6133799003|56012099006;
X-Microsoft-Antispam-Message-Info:
	vVhbdMpHF92532NQbS1rDkYm7tT03Q6uL10zmKXi/KbV2Dd0jBCXHLRcbl22voB+Dn/RG3AUpU+uAtnu260d6If9gZ7HuAazT11moItLv/XYV8tfug8ntfT8vePVnwOM56tmf+a33Wz02ki7RIoZR4UfddXY+R/kYEYGY+KVnFndTevobCrUiSugpcZABTH8R14vlXKNSjIVMtlbMhVreX/5ZFO2zSNS+T/8Hpr3KjwX/AX8e3OJdq3HPbLRFCNlwi5zHogkCLX1P96IV3fZ1wEqosEmML0u21UIbvoEsSLFsgKQsZiul+Bjy7VTaMMszT3N3Yz9Xn9Ttob9smsKWFo/eoTZ8W5DcOvfsEYGCCwetVDtEoBtd6tfs4upZ1RjYwlrIJmMNZuSww/tN0/gRq3YG2V2tqvRVCnuQg2ywtJfPZLMbgtdiGDvAfnSH7duHEg/GwpbNqBOj4WgRzAURtMihZ9sJ94MGjkr7qjBdK2VVGfMaF8EJa4B0Cu5A2vYNhDMogYNedzY1d8CFnuUheN93GDoTdZkJ9Upk8XFPPpOcV8zxdqJ+ahsgrb5Zva3VytBpVY1T+PCdpgS+P2cRxxkGiXKJ5zMUdpAWnkjsWXzaCkqLbtzHV6cb9MjQjVlWkPDSGxvDpDtVStknsMq4s8A8I73cnvtiqrAKA9WuMvK0T8dW5TXv/nwKUmcA7QBrC7af0WerW8ZQa2B281SGg==
X-Forefront-Antispam-Report:
	CIP:216.228.117.161;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge2.nvidia.com;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(376014)(82310400026)(23010399003)(18002099003)(10067099003)(261102123227099003)(261028144727099003)(261026140227099003)(261021121427099003)(261022113327099003)(261022105027099003)(261102130727099003)(261026121527099003)(261022075727099003)(261009223027099003)(11063799006)(6133799003)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	6qvA+ulqgJsw4VWkYI9E9lKkx95Npq4s+ddtwGscI+Pxe6nhLmpD8Qduo3S4en5NJIEiM1CWjwuOFJQUZqOeLHPOkAj8Xh/llf9WVK1b2WwyMZb2b8gB1QvZ9+H1oEpuaLY5qT+cEL0l9xg30Eq6pdO7UldtsQ+NJ6P3lG7soAkmNIduOg3Np8hfduqBDZWpuLImVRlFIA01IHAeNgJVylI3vinrxPWu2eW0nLbAiJh3ehhwKjDNQNlDvyyNFDJVtFfoKAnHO8Wq+QwQPu4FzFnZnjPUbJkasfx1dfIBDO40bYpcqgfcCPfVy6tnK6tOBZ35un1o88sDXZo/wY+ovz65x9goH0HLM+/S2f4GSpMi+x/N8PMmLQfM58RIWfaZv8wBNZbfbWRsvPBFdrSkLfXwB9bbmyqqw1goEZhI0QZKoKIBMFJqVx5CbOdiDEnq
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 09:33:04.0805
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 0ff043d7-8456-4c86-cf37-08df5c20c023
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.161];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DS8PEPF000000E4.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN2PR12MB4336

For Tegra devices, access_sdnctl_in_dword is unset, so the byte-access
branch in snd_hdac_stream_clear() is used. The byte-access helpers use
aligned 32-bit read-modify-writes on these devices.

SD_CTL and SD_STS registers share the same word. After requesting the
SD_CTL_DMA_START bit to clear, a status or stripe write can read the bit
as still set and write it back, cancelling the stop request. The
subsequent sync timeout resets the stream, losing its DMA configuration
and causing zero-address DMA faults on resume.

The SD_CTL_DMA_START bit is referred to as the RUN bit in the HDA
specification. HDA v1.0a section 4.5.4 defines clearing it as asynchronous,
regardless of register access width. HDA033-A recommends allowing at
least 10 ms for it to clear.

Fix this by waiting for the SD_CTL_DMA_START bit to clear before
updating status or stripe. Polling the SD_CTL_DMA_START bit is
implemented regardless of the access_sdnctl_in_dword configuration to
keep the code consistent.

Poll at 10 us intervals with a 10 ms timeout. Continue the clear sequence
on timeout so that existing trigger sync recovery still runs.

Signed-off-by: Sheetal <sheetal@nvidia.com>
---
 sound/hda/core/stream.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/sound/hda/core/stream.c b/sound/hda/core/stream.c
index 0091c4ef6486..10f4ef0c0a0a 100644
--- a/sound/hda/core/stream.c
+++ b/sound/hda/core/stream.c
@@ -171,16 +171,29 @@ EXPORT_SYMBOL_GPL(snd_hdac_stream_start);
 static void snd_hdac_stream_clear(struct hdac_stream *azx_dev)
 {
 	struct hdac_bus *bus = azx_dev->bus;
+	unsigned int val;
 
 	if (bus->access_sdnctl_in_dword) {
 		snd_hdac_stream_updatel(azx_dev, SD_CTL,
 					SD_CTL_DMA_START | SD_INT_MASK, 0);
+		/* Wait for DMA_START to clear before updating status/stripe. */
+		if (snd_hdac_stream_readl_poll(azx_dev, SD_CTL, val,
+					       !(val & SD_CTL_DMA_START), 10, 10000))
+			dev_warn_ratelimited(bus->dev,
+					     "stream %d: DMA_START did not clear within 10 ms\n",
+					     azx_dev->index);
 		snd_hdac_stream_writeb(azx_dev, SD_STS, SD_INT_MASK); /* to be sure */
 		if (azx_dev->stripe)
 			snd_hdac_stream_updatel(azx_dev, SD_CTL_3B, SD_CTL_STRIPE_MASK, 0);
 	} else {
 		snd_hdac_stream_updateb(azx_dev, SD_CTL,
 					SD_CTL_DMA_START | SD_INT_MASK, 0);
+		/* Wait for DMA_START to clear before updating status/stripe. */
+		if (snd_hdac_stream_readb_poll(azx_dev, SD_CTL, val,
+					       !(val & SD_CTL_DMA_START), 10, 10000))
+			dev_warn_ratelimited(bus->dev,
+					     "stream %d: DMA_START did not clear within 10 ms\n",
+					     azx_dev->index);
 		snd_hdac_stream_writeb(azx_dev, SD_STS, SD_INT_MASK); /* to be sure */
 		if (azx_dev->stripe)
 			snd_hdac_stream_updateb(azx_dev, SD_CTL_3B, SD_CTL_STRIPE_MASK, 0);
