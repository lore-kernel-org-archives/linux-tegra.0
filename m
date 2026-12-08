Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796738042;
	b=2No/LnFpNq81VOwUlOJgcyZQv56KGHjUhuH3NasJXYJyHeC2jrRMVwTMt0rZ+D/Xo8Iy
	 uFjMid6cJFwQpDLNTF7G5MqhcQPQq09YvQTKwaBiQReaHHy5P8/v97egYQFI1ccbAopuq
	 troMjT8FIr0fxL7FJ1lhp3G3OrTCEsEnU2bAuJymSe7p3dg/oQzz7GVYbzWNSnUhH/Gns
	 YGbs5+UpxGv8NYHwV6RMDIRtXEBxpUlW+HwEhdKhKt1+Cuyjpq301TolkUNdF88GIbJ4q
	 L9j2QtXFAxWPB4izps5uHRd0CGxT3K6AKlUn/ULp4evG4AMEg18iDb1mnrS74kHD0wQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796738042;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-ID:References:In-Reply-To:To:CC:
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
	bh=BIsIqarkS9lcR9ZVhs6uFdOoQnXwrgtHFgfvYssGytU=;
	b=ifE4KEZ+V0VkTjFYn3BH12H80SPs2uBpG4knqmAA0BDNAIvtl+Wy5M9r6BYSIZKIeUv2
	 0ekfyRVnaV/Lhp4KYMFPLa+wBnSt+GJlV0IHeZ7yuviWSlT53QwEzEUqlDM8Iten9htfM
	 6s9MLrwyQ0aNmJAa+nLefcoOVkirV2EqzCUDYrgYJoB+17NSqZdIIUU0yRiGb45J0l3JE
	 qSGfwEjjXh2q30puf0gMRnS2P2/baFtsZIt3pEgYLkmt/U6ZpzFONl1izsKkXayRuV/Rd
	 IatIDnHBp2FNrPCUYWaeQS3P9snhcDAaugJmH8FmCkU4XxlhG5hNbRfLduiiwmgTgIQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=jmbhoR6i;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.48
Received: from CY3PR05CU001.outbound.protection.outlook.com (mail-westcentralusazon11013048.outbound.protection.outlook.com [40.93.201.48])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11CB9606A33A;
	Tue,  8 Dec 2026 13:54:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11CB9606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=jmbhoR6i
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=IzBiG6Tjc2QNoJvRtrDFiJ+2QK0y2o/1UWg+9w4h0UMIBOflBQ9pXX0O+M8ghh3cXTYdE1p5w6wlIdhp2tBngy6iWu5oxJbrXBplXSCYNf/zLJgDRKyKZV2Yxn3g4EV1jkfAuZexXrUaopxJyIhpRuJkmOrj8oHU5B69uwl6+avoPlC4J2frhWg1u6jZwCTeKl6UX7hcTUU5aMkzjB7hrRt4RB/rkKfMzxNdQ+gpf68uNTGtop6to7hQCKRnippO+Bb4ZtzhMCTHbYp8ZyXgofcq8mjxqA1n5rfXZt7rJhTW6d7RN8VNHtLLsiFwEjwRyCZuthfPLMlSQtYYtcWdcw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=BIsIqarkS9lcR9ZVhs6uFdOoQnXwrgtHFgfvYssGytU=;
 b=Wn6HvVYLEw28qMScWJ4wHN8gEDcsOJpCswkmY364uOPiAwVoCI5gksNqU6EaM2Yye73qEgOtv0hKQ3UZnhsB4qyhfWY2GhKuPV6fvQTYOXcZQa1fV7FXNDMepPQZ+2uVVEWm58U09ixbjTxPNEjHykwtiajEvcW1OmlVyQOhG+UEVuKrtiNk07HBi6lDadRmSCgJuUhMpM9C6azUoMhiWZkh5rT6pYXF2LChqHfcB4scZEgUkv8qEmgbAZGeFpjXm37vHN2uv+e21jyhb1EriFjkFtH4+2FpqYxIJDtuab3jGYsEFsdGemepwfHsmofYLGPsanLDcb3PIpCSYedJ3Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=BIsIqarkS9lcR9ZVhs6uFdOoQnXwrgtHFgfvYssGytU=;
 b=jmbhoR6iYPA6V6im3whWpe5Y2glcIK6ku29t0ujJl/MhD9vQtSv55eUM9szyyztXvbChbAjSW4OVefwpKH2d4DLeaZzcgKBQ1PZyXkdFXyn3OxwDNxp17ue0HZW4zZ1WZ4Xjh05LYQQGNsem9IA8cS/hB4lkU1YKN6HkHlAacDTjmKBuDDnP/PzzA8JhSQzZOGQlIh1N4VjdccICfxTZpxhrYXOMvZnhVEaumEX+YbBQ2zHeAIhLVaqZBbwIFfnYOKJ0ahD4228Sf0ie/MZjaH4MzzpV8pnSBMHb2313Web3+Of21KUZVfPbucZy+iDfwZUiwKk59JZSwlMe72i7Yw==
Received: from BY5PR04CA0002.namprd04.prod.outlook.com (2603:10b6:a03:1d0::12)
 by SA1PR12MB999085.namprd12.prod.outlook.com (2603:10b6:806:4a2::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 13:53:57 +0000
Received: from SJ1PEPF00002326.namprd03.prod.outlook.com
 (2603:10b6:a03:1d0:cafe::42) by BY5PR04CA0002.outlook.office365.com
 (2603:10b6:a03:1d0::12) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Tue, 8
 Dec 2026 13:53:57 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 SJ1PEPF00002326.mail.protection.outlook.com (10.167.242.89) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Tue, 8 Dec 2026 13:53:57 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 8 Dec
 2026 05:53:36 -0800
Received: from [127.0.1.1] (10.126.231.37) by rnnvmail201.nvidia.com
 (10.129.68.8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 8 Dec
 2026 05:53:33 -0800
From: Jon Hunter <jonathanh@nvidia.com>
Date: Tue, 8 Dec 2026 13:52:46 +0000
Subject: [PATCH v3 11/11] usb: gadget: tegra-xudc: Add support for Tegra264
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
Message-ID: <20261208-tegra-usb-v3-11-64bea49895d1@nvidia.com>
References: <20261208-tegra-usb-v3-0-64bea49895d1@nvidia.com>
In-Reply-To: <20261208-tegra-usb-v3-0-64bea49895d1@nvidia.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Rob Herring
	<robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
	<conor+dt@kernel.org>, Thierry Reding <thierry.reding@kernel.org>, "Nagarjuna
 Kristam" <nkristam@nvidia.com>, JC Kuo <jckuo@nvidia.com>, Mathias Nyman
	<mathias.nyman@intel.com>
CC: Thierry Reding <thierry.reding@gmail.com>, <linux-usb@vger.kernel.org>,
	<devicetree@vger.kernel.org>, <linux-tegra@vger.kernel.org>, Thierry Reding
	<treding@nvidia.com>, Wayne Chang <waynec@nvidia.com>, Jon Hunter
	<jonathanh@nvidia.com>
X-Mailer: b4 0.14.2
X-ClientProxiedBy: rnnvmail203.nvidia.com (10.129.68.9) To
 rnnvmail201.nvidia.com (10.129.68.8)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ1PEPF00002326:EE_|SA1PR12MB999085:EE_
X-MS-Office365-Filtering-Correlation-Id: dd6c506c-8b2a-4e6d-b1bb-08df5532b44b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|36860700016|82310400026|7416014|23010399003|376014|18002099003|22082099003|10067099003|56012099006|261022075727099003|261021121427099003|261021123027099003|261102123227099003|261009223027099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info:
	LMbtf7238nWWNIOUCdTV7ISzNCAx1Ut5xObIU8tXMZxlmrQXd/x+/q6mg7vnYGllQWVJsedzc0KwfWoDFUPqFKgnmsZZVRvf69XLVJjsk6MOqlXLT6LjctYjEqzU1eSyE+/qSMwHA7qiRdvGU8c57qTjL+8KV2Id2Y1HpObC6gRvQVKuCBRwoL8toDeKeE6hQYQcVBHoD7SawMzPU38HvBamEuDJqPZJVQu4xAutbz61bdv0uoaH24iYy3gOzB54Quw4h9ol28r1xL5+rZ5ByA03WSjo+6bGNqxG2nsXwfIYEBetvM7bVKBYThlwlEbtKyATTfqEXIhqR6av+Xf6blVw97snlHgEuwhJIt1RIB7ViCYSBaEkE8TpQRdoFfReyOwQo9aBiHCcUxpHmsFYo6i5lEySgt8dAlaJb2DfAWlwMsELKtrlAcPodgzbYKUDGaN7ApQSxU9MqYMm7CsnRJurjnmJfOXO4snWStVDwt0Cshdv51M+CJJjMqtrSMz8mGymNEej/M9UVLPkqEMI4IHjROpHTdTTyRrM1PT8ddlAIcBkjCsZxvKfLNSEh9vowLLCjCOlJXBBOfhWC1t5HMg5trU1rYyx7BZ1I23LwSzZlJtLZfyGpvoEGUZ1F79aWoeCPT4QVFB+3Yy5ONZ42YGmEw2zTgpAJbwqr1Gucd94eAo8WpIxVJpwawDxg2V4a73iD3r1re6vIRR/w5fkng==
X-Forefront-Antispam-Report:
	CIP:216.228.117.160;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge1.nvidia.com;CAT:NONE;SFS:(13230040)(1800799024)(36860700016)(82310400026)(7416014)(23010399003)(376014)(18002099003)(22082099003)(10067099003)(56012099006)(261022075727099003)(261021121427099003)(261021123027099003)(261102123227099003)(261009223027099003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	udxqMqn7TBLv11wyeJB1pYOim40eNYQIhrTCpEvBaGHxbdng6kdeF82uNzbE/danZZweyhB8n+NV1JPFPl5iXxlJoAT1hdpHWYgYdagVyZpZVAoBvx22ehHCxrtYRKUJFSR4gsmZ4/ozMfLXF3HGkzacDwH3fYYV1p6FmU3WYuPWoJ+Bj5Of0+HvfbSnVeGLBvRPqGWw6eWHV5Ft+UxmUeLE/xwwp53YljEYl2kh3Hry8/MpwwZ0+QkXhG1DGtlmHlFg5KvOw8muGfAgkcum1F4e2WNLZpMgh00zbWdclCnKAXz/krc2HIzMe986QpLhMEMSHLGaNdjxPn0Z4d1QWPVW8hRCcnCfKI1mwG+alvOIQdE9ag3eytSu+YZIhtpgnnR8lGqUbIb89HbZoILdkt2XQ2sFWpRztnYerSDpEEggS3mzH1f4mX5RaR/9MdrI
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 13:53:57.1130
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: dd6c506c-8b2a-4e6d-b1bb-08df5532b44b
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.160];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	SJ1PEPF00002326.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB999085

Add support for the Tegra264 XUDC by adding the device-tree compatible
string, SoC data and additional registers that need to be configured for
Tegra264. The LMP ITP timer mask in the SSPX_CORE_CNT30 register is
different for Tegra264 and so move the mask into the SoC data.

Signed-off-by: Jon Hunter <jonathanh@nvidia.com>
---
 drivers/usb/gadget/udc/tegra-xudc.c | 61 ++++++++++++++++++++++++++++++++++---
 1 file changed, 56 insertions(+), 5 deletions(-)

diff --git a/drivers/usb/gadget/udc/tegra-xudc.c b/drivers/usb/gadget/udc/tegra-xudc.c
index 8ec49b25c349b03c47c95915c0c5c71771d9d70d..e24450bf9550e1fdc21ba1c73ef47bf7be4e92c7 100644
--- a/drivers/usb/gadget/udc/tegra-xudc.c
+++ b/drivers/usb/gadget/udc/tegra-xudc.c
@@ -146,10 +146,15 @@
 #define SSPX_CORE_CNT0 0x10
 #define  SSPX_CORE_CNT0_PING_TBURST_MASK GENMASK(7, 0)
 #define  SSPX_CORE_CNT0_PING_TBURST(x) ((x) & SSPX_CORE_CNT0_PING_TBURST_MASK)
+#define SSPX_CORE_CNT13 0x44
+#define  SSPX_CORE_CNT13_CRDTHP_TIMER_MASK GENMASK(11, 0)
+#define  SSPX_CORE_CNT13_CRDTHP_TIMER(x) ((x) & \
+				SSPX_CORE_CNT13_CRDTHP_TIMER_MASK)
+#define SSPX_CORE_CNT27 0x7c
+#define  SSPX_CORE_CNT27_PING_LFPS_TRPT_MASK GENMASK(29, 0)
+#define  SSPX_CORE_CNT27_PING_LFPS_TRPT(x) ((x) & \
+				SSPX_CORE_CNT27_PING_LFPS_TRPT_MASK)
 #define SSPX_CORE_CNT30 0x88
-#define  SSPX_CORE_CNT30_LMPITP_TIMER_MASK GENMASK(19, 0)
-#define  SSPX_CORE_CNT30_LMPITP_TIMER(x) ((x) & \
-					SSPX_CORE_CNT30_LMPITP_TIMER_MASK)
 #define SSPX_CORE_CNT32 0x90
 #define  SSPX_CORE_CNT32_POLL_TBURST_MAX_MASK GENMASK(7, 0)
 #define  SSPX_CORE_CNT32_POLL_TBURST_MAX(x) ((x) & \
@@ -553,9 +558,12 @@ struct tegra_xudc_soc {
 	unsigned int num_clks;
 	unsigned int num_phys;
 	unsigned int sspx_offset;
+	unsigned int crdthp_timer;
 	unsigned int lfps_ping;
+	unsigned int lfps_ping_trpt;
 	unsigned int lfps_poll;
 	unsigned int lmpitp_timer;
+	unsigned int lmpitp_timer_mask;
 	unsigned int u3_timeout;
 	bool u1_enable;
 	bool u2_enable;
@@ -3434,11 +3442,25 @@ static void tegra_xudc_device_params_init(struct tegra_xudc *xudc)
 		xudc_writel(xudc, val, offset + SSPX_CORE_CNT0);
 	}
 
+	if (xudc->soc->crdthp_timer) {
+		val = xudc_readl(xudc, offset + SSPX_CORE_CNT13);
+		val &= ~(SSPX_CORE_CNT13_CRDTHP_TIMER_MASK);
+		val |= SSPX_CORE_CNT13_CRDTHP_TIMER(xudc->soc->crdthp_timer);
+		xudc_writel(xudc, val, offset + SSPX_CORE_CNT13);
+	}
+
+	if (xudc->soc->lfps_ping_trpt) {
+		val = xudc_readl(xudc, offset + SSPX_CORE_CNT27);
+		val &= ~(SSPX_CORE_CNT27_PING_LFPS_TRPT_MASK);
+		val |= SSPX_CORE_CNT27_PING_LFPS_TRPT(xudc->soc->lfps_ping_trpt);
+		xudc_writel(xudc, val, offset + SSPX_CORE_CNT27);
+	}
+
 	if (xudc->soc->lmpitp_timer) {
 		/* Default tPortConfiguration timeout is too small. */
 		val = xudc_readl(xudc, offset + SSPX_CORE_CNT30);
-		val &= ~(SSPX_CORE_CNT30_LMPITP_TIMER_MASK);
-		val |= SSPX_CORE_CNT30_LMPITP_TIMER(xudc->soc->lmpitp_timer);
+		val &= ~(xudc->soc->lmpitp_timer_mask);
+		val |= xudc->soc->lmpitp_timer & xudc->soc->lmpitp_timer_mask;
 		xudc_writel(xudc, val, offset + SSPX_CORE_CNT30);
 	}
 
@@ -3684,6 +3706,7 @@ static struct tegra_xudc_soc tegra210_xudc_soc_data = {
 	.lfps_ping = 0xa,
 	.lfps_poll = 0xb0, /* 1.45us */
 	.lmpitp_timer = 0x978,
+	.lmpitp_timer_mask = GENMASK(19, 0),
 	.u3_timeout = 0x5dc0,
 	.u1_enable = false,
 	.u2_enable = true,
@@ -3704,6 +3727,7 @@ static struct tegra_xudc_soc tegra186_xudc_soc_data = {
 	.lfps_ping = 0xa,
 	.lfps_poll = 0xb0, /* 1.45us */
 	.lmpitp_timer = 0x978,
+	.lmpitp_timer_mask = GENMASK(19, 0),
 	.u3_timeout = 0x5dc0,
 	.u1_enable = true,
 	.u2_enable = true,
@@ -3724,6 +3748,7 @@ static struct tegra_xudc_soc tegra194_xudc_soc_data = {
 	.lfps_ping = 0xa,
 	.lfps_poll = 0xb0, /* 1.45us */
 	.lmpitp_timer = 0x978,
+	.lmpitp_timer_mask = GENMASK(19, 0),
 	.u3_timeout = 0x5dc0,
 	.u1_enable = true,
 	.u2_enable = true,
@@ -3744,6 +3769,7 @@ static struct tegra_xudc_soc tegra234_xudc_soc_data = {
 	.lfps_ping = 0xa,
 	.lfps_poll = 0xb0, /* 1.45us */
 	.lmpitp_timer = 0x978,
+	.lmpitp_timer_mask = GENMASK(19, 0),
 	.u3_timeout = 0x5dc0,
 	.u1_enable = true,
 	.u2_enable = true,
@@ -3763,6 +3789,7 @@ static struct tegra_xudc_soc tegra238_xudc_soc_data = {
 	.lfps_ping = 0xa,
 	.lfps_poll = 0xb0, /* 1.45us */
 	.lmpitp_timer = 0x978,
+	.lmpitp_timer_mask = GENMASK(19, 0),
 	.u3_timeout = 0x5dc0,
 	.u1_enable = true,
 	.u2_enable = true,
@@ -3774,6 +3801,26 @@ static struct tegra_xudc_soc tegra238_xudc_soc_data = {
 	.has_powergates = false,
 };
 
+static struct tegra_xudc_soc tegra264_xudc_soc_data = {
+	.clock_names = tegra186_xudc_clock_names,
+	.num_clks = ARRAY_SIZE(tegra186_xudc_clock_names),
+	.num_phys = 4,
+	.sspx_offset = 0x4000,
+	.crdthp_timer = 0x33,
+	.lfps_ping_trpt = 0x7a1200,
+	.lfps_poll = 0x3b, /* 1.466us */
+	.lmpitp_timer = 0xc9,
+	.lmpitp_timer_mask = GENMASK(11, 0),
+	.u1_enable = true,
+	.u2_enable = true,
+	.lpm_enable = true,
+	.invalid_seq_num = false,
+	.pls_quirk = false,
+	.port_reset_quirk = false,
+	.has_ipfs = false,
+	.has_powergates = true,
+};
+
 static const struct of_device_id tegra_xudc_of_match[] = {
 	{
 		.compatible = "nvidia,tegra210-xudc",
@@ -3795,6 +3842,10 @@ static const struct of_device_id tegra_xudc_of_match[] = {
 		.compatible = "nvidia,tegra238-xudc",
 		.data = &tegra238_xudc_soc_data
 	},
+	{
+		.compatible = "nvidia,tegra264-xudc",
+		.data = &tegra264_xudc_soc_data
+	},
 	{ }
 };
 MODULE_DEVICE_TABLE(of, tegra_xudc_of_match);

-- 
2.43.0

