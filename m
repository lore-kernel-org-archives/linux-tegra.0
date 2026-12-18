Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.12
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797588706;
	b=ST2clXXOcYtmBaRGor6ubU0o2vufwN4UYW3PhkHvRDJkmXfDIPgcR/njaE9aSHcZh7GC
	 jye4z4yOIj9mpIQ5nrmKa4PBBhKjmtXgPEA6ntFn93jlduxcohie5tT+Ow6sSnY6dTTTx
	 WVySYzGMx0GB/qQANjMj9sutu0hkv6Wz6p4ZsykPVSB8hHvbsuACop19WLcul2sDY7qSG
	 268JheBqwf2jR67dnJ7ynQqzztldBUdfa7aUhTFP+Wn/ViemwlcRxN3rIRRrrRJGsbeDP
	 MsVD1Lg+Zdn3rG00/JiDcwoFHoBUk+GSLQhytdozHHZTCci/5JE/LnfCtQBdMkgrgbw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588706;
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
	bh=TsqDKKptkz754NkMjx9J06DChWj+JtcxnDWtnyZsO3g=;
	b=n526XJjpaYiHo9ivCa9FHGTKBpaBqfzrhDGQIffdWSqqkz/tTSlg3vleypYDYtXPWoyn
	 KaWVnllYLW9rQTfH40OzeoKFU3v2Nsw4DI9Og8ZMxFXWRTcqGxqgaxPv7f3pRd5TH4SS5
	 WLQle/eykFen05BiKPARr5N8YAiaEhCnbPnd5mXeim83D6uqYtWkXC2DyUIjrqNf6mjkd
	 EkrMNAYvQogr95cPWYFKhm4Gk/+KqcXA/9By9M/x9Iu57XqD7ln/+HfTqimI4UngDa3rB
	 K8dJZZmnZl4STSUE9TVP5RBX3ZDmi+nOqHrB0QUVMDcuF9cAQc3MaFVzxm1TI3YKyaA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b="R0c7/GKy";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.12
Received: from BL0PR03CU003.outbound.protection.outlook.com (mail-eastusazon11012012.outbound.protection.outlook.com [52.101.53.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F175606A682;
	Fri, 18 Dec 2026 10:11:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F175606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=R0c7/GKy
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QnJXnMARnFB3GFvJreJP7jswNnsohJFxHDhNw0sHkIGaYwema2zKnKfKOzsDL1LlaQmgAOTgOzeOb+4vhKxZvFLpmB0hRsESeKxSFSgtbCxZjYlXdEwUPUpur5LYt6qTwfynXVWLULonstz4VFC6VW6WKCbR5tJVGzeuy4+j+hoZBMUBBE5ftY/atqXSkwzvQs0nVmTRNgDM8VPzJGLjhHteKmlFzoJqXPt8ZHUOrGCEAOj6U32DatCuxrv6po6IM51xhjmGrgFcdn4W2uMIsNQ7L8li8xo4Nd5+KHuMAabuk0ETWd5clY4/UK9hBJdrR4ztsmk9A58XJHl6uvsBPw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=TsqDKKptkz754NkMjx9J06DChWj+JtcxnDWtnyZsO3g=;
 b=jGaW6evJPrnMzaCroaGNxCoAwNLBWzc7qDBuewAcpEWsAv8wpk01wu50j/s3GAub8y0ef3YBIGLnAJd/tdz6L0r5TWPpVW/OqIM/U74lSxuwlP1qdQX/sCCDpO90vcx97wbaDs22CXr1rW9RVleR4UrsZQRCW+MH789/6HyrAykmcsLv5a2J8/wyMISQiXxEpiyIk35tT7EaRQbIEzbton0ztWmsZzFbvTEkdzu4nVskO+aTkT1Jw3zjMyzVS5AiQxHACxKYFywiX+26zj78oKsHrgMrub67pR7WJepMig1GGGFRQtrS4FCzkoOmRLdWbXGx1Om4Ddwf/wm96ryVwg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=TsqDKKptkz754NkMjx9J06DChWj+JtcxnDWtnyZsO3g=;
 b=R0c7/GKytA7YZOTxawXKoS704EXPEDVGDLT9UL0BQ5GRanJ0ob1qrHxtvp8O40oHDUHWtQEVPMMgYaevKMAs9x5H1/b9eR2aHZjbGaGHLYeIexnAW0rzYjf7UV7QD3kF1XAfqLWxm+oAck6XWcH5wQC/itAnNq0bs03Q79NYNIN9kiqni3o0hBO3utWjarVYkmZOvnRarC7vErM8cbuZqwKlEEhzsj+TYCObITRC3R1Hw36Cj3etQPxiY1SpJ1hURg2GQyUygZmZGU0ee4v4s58DWNu2VIZfXCc3JaZHXdYpYihpBbdrxMmvr0NBbbMHNRT6hXb8FcXckAPimncGAw==
Received: from CH2PR03CA0003.namprd03.prod.outlook.com (2603:10b6:610:59::13)
 by MW4PR12MB6779.namprd12.prod.outlook.com (2603:10b6:303:20f::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Fri, 18 Dec
 2026 10:11:34 +0000
Received: from BN3PEPF00022BC5.namprd05.prod.outlook.com
 (2603:10b6:610:59:cafe::34) by CH2PR03CA0003.outlook.office365.com
 (2603:10b6:610:59::13) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Fri,
 18 Dec 2026 10:11:33 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 BN3PEPF00022BC5.mail.protection.outlook.com (10.167.248.217) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Fri, 18 Dec 2026 10:11:33 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Fri, 18 Dec
 2026 02:11:16 -0800
Received: from [127.0.1.1] (10.126.231.37) by rnnvmail201.nvidia.com
 (10.129.68.8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Fri, 18 Dec
 2026 02:11:13 -0800
From: Jon Hunter <jonathanh@nvidia.com>
Date: Fri, 18 Dec 2026 10:10:59 +0000
Subject: [PATCH v2 2/3] usb: gadget: tegra-xudc: Quiesce IRQ before
 powergating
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
Message-ID: <20261218-tegra-usb-v2-2-2621f0151d5d@nvidia.com>
References: <20261218-tegra-usb-v2-0-2621f0151d5d@nvidia.com>
In-Reply-To: <20261218-tegra-usb-v2-0-2621f0151d5d@nvidia.com>
To: Neill Kapron <nkapron@google.com>, Greg Kroah-Hartman
	<gregkh@linuxfoundation.org>, Thierry Reding <thierry.reding@kernel.org>,
	Felipe Balbi <felipe.balbi@linux.intel.com>, Nagarjuna Kristam
	<nkristam@nvidia.com>
CC: Thierry Reding <treding@nvidia.com>, <linux-usb@vger.kernel.org>,
	<linux-tegra@vger.kernel.org>, Jon Hunter <jonathanh@nvidia.com>
X-Mailer: b4 0.16.1-dev
X-ClientProxiedBy: rnnvmail201.nvidia.com (10.129.68.8) To
 rnnvmail201.nvidia.com (10.129.68.8)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN3PEPF00022BC5:EE_|MW4PR12MB6779:EE_
X-MS-Office365-Filtering-Correlation-Id: 0b589f9c-b171-419c-ed49-08df5cef4af2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|36860700016|23010399003|82310400026|376014|18002099003|22082099003|10067099003|261102123227099003|261026121527099003|261028144727099003|261026140227099003|261021123027099003|261021121427099003|261022105027099003|261009223027099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	uKgnMUmFPk+NNPZutdr04igalpY8n4I6uwPXwVI09LkH8CHN1ZuyvbMUdC10wj1F66Mflxpa0UycNiIGNOLcKG2xO/xuWSSBVH7qTedNLtvO3TXAaEmd+BKHG+lVmsNz8ZTFh9BjHPTuI05hQenb34VjCbzw9/LyZOibb5Qx7deYudyBfV1J2dbvmJD832+5DHVNVKzx/nnvECjzV4ZPVg8/R/r6UcA1ecF2vPSFBZVCO7TmuUlyDieAjDeQIWYEWTplVgjbotmfMBVTUJ5nfexlhtReg0LkMXWXBoX/XCoqTa7aRP35v1xAqjwly3mZ+whhZnsL8KQ9E6EorHXmJ/fO0GEo6QxbVUKHOKlM3VVB744lesA6o9OogJoEzgFFlJeeAGnpP7qprvMyGE1pmc9BYQQ05WuS2txGvPKBru9GRSTYAADRCoA3guBoaOyu9tf13veEbHNTHcDbNNAGxsvlbCxu/f5isP10M9SYcASYYPeFxpR0UaDpowXKbRYmT05BeJCSBJUEPz4lWXC0orLkURjbAL66AubvU5VbNysJe/elJvmRNaMPmcROVlxrpYQ4gQhXP9QR0ERor1YbQsLLP33gTycmZVdXbsm0aUZZ1YLElJiLNBtJlIZnSn1xmfB9N+CDuTWIv6gq8HBRXJU3Z8Pj/8Ia7G5M3GmJGUa7QeiH4l3zOTGoZnPgEdrxkej0GDQHuD60SKtFrox4Ww==
X-Forefront-Antispam-Report:
	CIP:216.228.117.160;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge1.nvidia.com;CAT:NONE;SFS:(13230040)(1800799024)(36860700016)(23010399003)(82310400026)(376014)(18002099003)(22082099003)(10067099003)(261102123227099003)(261026121527099003)(261028144727099003)(261026140227099003)(261021123027099003)(261021121427099003)(261022105027099003)(261009223027099003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	sPfZFymEC9fQf1SbrgRy5Z3xoD/k0udAEAxLonrljfI/G6TfmEhJTpy8ZTmyj6Aj2UTnkVBjrD0SvaYq1B9LcJJYktNwkD8zcz0w2C7mTQHsbEfuD+ptEFNXwAsMsd/JhcqLH1+whyh9ssbo5wFDEb8QVIzlMuhyCVsIMCutROutecDgeeT9/l97h7v3CUO4R2RDkqtlNPu/J4ABgKBoXJ2/HHmZFe7m1g9D0S8CbOJ9D7YNC+mmh2D3ULi4tgK5oS95wPBx/KHA5q5cAXlaT6vZbSTUNwHkz6EAZTYGu3Jk0W9MPuz6yKn3A7yK3KdP08MGOw1UA8q1WBzxKa6jXS/O46lJ+omqYdN+L9dzrdTOonIVHJe6j99nwL6M1ImtFM+mJWQPxR4Esd1wQgHCTlxdi4JlmPfQv9XHOyMi3soKXCS5nfLhzWuXkEJWYwJq
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 10:11:33.2542
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 0b589f9c-b171-419c-ed49-08df5cef4af2
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.160];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BN3PEPF00022BC5.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR12MB6779

Masking controller interrupts does not drain a handler that has already
started. The handler can still access the controller after powergating
disables its clocks. It can also access the event ring while probe
failure or remove frees it.

Request the IRQ disabled and enable it only when the controller and
event ring are ready. Mask and drain the IRQ before turning off the
clocks. Disable the IRQ before freeing the buffers on probe failure
and remove, and let devres release the registration.

Fixes: 49db427232fe ("usb: gadget: Add UDC driver for tegra XUSB device mode controller")
Signed-off-by: Jon Hunter <jonathanh@nvidia.com>
---
 drivers/usb/gadget/udc/tegra-xudc.c | 21 ++++++++++++++-------
 1 file changed, 14 insertions(+), 7 deletions(-)

diff --git a/drivers/usb/gadget/udc/tegra-xudc.c b/drivers/usb/gadget/udc/tegra-xudc.c
index 9d16cccedddd..fe9b580dce79 100644
--- a/drivers/usb/gadget/udc/tegra-xudc.c
+++ b/drivers/usb/gadget/udc/tegra-xudc.c
@@ -3938,11 +3938,6 @@ static int tegra_xudc_probe(struct platform_device *pdev)
 	if (xudc->irq < 0)
 		return xudc->irq;
 
-	err = devm_request_irq(&pdev->dev, xudc->irq, tegra_xudc_irq, 0,
-			       dev_name(&pdev->dev), xudc);
-	if (err < 0)
-		return err;
-
 	xudc->clks = devm_kzalloc_objs(&pdev->dev, *xudc->clks,
 				       xudc->soc->num_clks);
 	if (!xudc->clks)
@@ -4029,6 +4024,11 @@ static int tegra_xudc_probe(struct platform_device *pdev)
 	INIT_DELAYED_WORK(&xudc->port_reset_war_work,
 				tegra_xudc_port_reset_war_work);
 
+	err = devm_request_irq(&pdev->dev, xudc->irq, tegra_xudc_irq,
+			       IRQF_NO_AUTOEN, dev_name(&pdev->dev), xudc);
+	if (err < 0)
+		goto free_eps;
+
 	pm_runtime_enable(&pdev->dev);
 
 	xudc->gadget.ops = &tegra_xudc_gadget_ops;
@@ -4039,7 +4039,7 @@ static int tegra_xudc_probe(struct platform_device *pdev)
 	err = usb_add_gadget_udc(&pdev->dev, &xudc->gadget);
 	if (err) {
 		dev_err(&pdev->dev, "failed to add USB gadget: %d\n", err);
-		goto free_eps;
+		goto disable_runtime_pm;
 	}
 
 	for (i = 0; i < xudc->soc->num_phys; i++) {
@@ -4052,8 +4052,10 @@ static int tegra_xudc_probe(struct platform_device *pdev)
 
 	return 0;
 
-free_eps:
+disable_runtime_pm:
 	pm_runtime_disable(&pdev->dev);
+	disable_irq(xudc->irq);
+free_eps:
 	tegra_xudc_free_eps(xudc);
 free_event_ring:
 	tegra_xudc_free_event_ring(xudc);
@@ -4110,6 +4112,7 @@ static void tegra_xudc_remove(struct platform_device *pdev)
 	cancel_work_sync(&xudc->usb_role_sw_work);
 
 	usb_del_gadget_udc(&xudc->gadget);
+	disable_irq(xudc->irq);
 
 	tegra_xudc_free_eps(xudc);
 	tegra_xudc_free_event_ring(xudc);
@@ -4141,6 +4144,8 @@ static int __maybe_unused tegra_xudc_deactivate(struct tegra_xudc *xudc)
 
 	dev_dbg(xudc->dev, "entering %s\n", __func__);
 
+	disable_irq(xudc->irq);
+
 	spin_lock_irqsave(&xudc->lock, flags);
 
 	xudc->powergated = true;
@@ -4212,6 +4217,8 @@ static int __maybe_unused tegra_xudc_activate(struct tegra_xudc *xudc)
 	xudc->powergated = false;
 	spin_unlock_irqrestore(&xudc->lock, flags);
 
+	enable_irq(xudc->irq);
+
 	dev_dbg(xudc->dev, "exiting %s\n", __func__);
 	return 0;
 

-- 
2.43.0

