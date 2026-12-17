Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.35
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797512281;
	b=h4XSm47XCbj01kUTmhdC7MvOIXS9cE8wZy9VbyYSU+WKaCJUpAx11WbbjwV/mM8MelvQ
	 UGZNFq0joEj1DdHQO4xY7h2zUgLgJJglOwcKkBjP4Ka6x4MWpDgBfxetzWQe3aO18nL01
	 +er019AU9qyjxxWXzc9ak0Lj4dOJM0UoKqTkrdKtO3UD5s+1QPf41liINm5xM/+hNxic2
	 ebRaTQl3Vzd0jTludjz73QubODzyI/2cl96F+dWGiGW2RD1tra0wSVcFIoJ44i6Mp1lPS
	 BVFfAwNDJo64niZjlBXypJg6dPN1awNW7UdwJePYGu3N9B9Vulpq+DOy11NDLC8Tvow==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797512281;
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
	bh=JXhaaUQUIAULnepNCjo9pWmYmyNHcaAZB3GKzCFlMMQ=;
	b=vC5n0bonUDGZNTEjV8yPw+mifpKevrWFVzbfQgvkEpEU7ZI19nN0Qlf/a7hmhcbN1N7v
	 3aCpEK04l4weFPMszVb78ax/iat6kkPr6XO8LfucAb0q+zX62JeBv5zj7yaIzqCYq3zfH
	 9cc6cPrD1y+Etn7pvjcBifH0hlKkmiMXpK/bo3DJ5Sd4r8+uMYgV9aeQGVA3UjzbRlr23
	 gEkKjHFLl3RusE2yjfwRkuQH0Zpa51Jwu4rXd6k4J15vPy4wy0httE3Z+xq4lNqM9KGA+
	 ZVlOjzXxLVXKPeMYoZWi1r5oam6SJ3csGMHkacZ9m55z4+nDTv252BCjcg4pcQ92rNA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=YLzjq55G;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.35
Received: from CH4PR04CU002.outbound.protection.outlook.com (mail-northcentralusazon11013035.outbound.protection.outlook.com [40.107.201.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF1D8606A333;
	Thu, 17 Dec 2026 12:58:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF1D8606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=YLzjq55G
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=EtneN3ekqesdIfP7p40pn5NbCPm9fGqJyzam8opx0+rSjXCaNaF3MQxs6Z6j78zU5XZCVXC6nL2kbghgbPxgAqC73jX0wIiE/64zHFmqKlHlt3FbKJS0Q8HcoQm3gFaKZ3dt3Eha8ztlBsNclTbYX2z0AKv+NNIQ/xD2XjZXF3p0P1d7oEsR/XOHmAltGnenwOE+NE0MwmKjtGteZoVnUWneVh5n4VbYORNXXEPyF1Pw5UPuxVi4ZcN4jH8hGmEXHS4+wkA5rtjIJRAetGvL3uUO15rkfxB/zt6iulyZvE1y0ryehCR2yn6YAkhgL7K/cpbguNWYzVRy0ScW2uhZYQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=JXhaaUQUIAULnepNCjo9pWmYmyNHcaAZB3GKzCFlMMQ=;
 b=QN8ablHwWLbh0He36yJ/ztK5figxiXji1+6UGLB73JfM1cHsswaU3+nMB+lZV4RWC1luAMq9NnvBzmpuF2f7DSadiXXWnTWMDxMXpkH2LSRj0nxJh6U2HGVmy4f5BjZxrGLKP6aEtgd+DWaaMLiKisi1N0NdtFvVWht1CpQLquzI/WV7/x6XZ4V6D+kVB5qfgfxeoGcCMqYcGn2tS/miL4qInVrYs8SKIzXSlnK/DrVuwbCsR+DjGHoW0kjvKqWbcqWdttM+AZyc1Gb5UEUpBjvcrk8nFZNUha9+Yoc2JubLLxH7r0x9ZQFneYmA31bO/XQs9oNOpriDe1yAIn4s8Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=JXhaaUQUIAULnepNCjo9pWmYmyNHcaAZB3GKzCFlMMQ=;
 b=YLzjq55GAs2TCG1Vk/Fe8OllQClXyhjbDWkmsV0X3mU28z+Pz0xPEfsc2FgRNxvwR473F/0mDqPWwj7okR41Sq9HgvHBhyooy4gFtzfIXWEwhbc6otInWuKj3lISMAXYlYOx91QHUGuuRc4O3RVnRdW7EEazwpC1WBerrX/cDhiltSpYI+WaLy5V1i7ia8CFBYJBwHaCb4blB4/eYRMcnzYaBDSJxtHzXA6YX5mz3ZcO4tnjmJ2yAJwwnetbW3i3Axl8X0iV5ERukH4vZwnhh/quGXrN1Laywir/9XgkvH59vl+lSiX2dOEHk6edQdGyAL+P9JA/8NROcruCdFvKCQ==
Received: from PH5P222CA0004.NAMP222.PROD.OUTLOOK.COM (2603:10b6:510:34b::7)
 by DSAPR12MB024644.namprd12.prod.outlook.com (2603:10b6:8:51b::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Thu, 17 Dec
 2026 12:57:57 +0000
Received: from MW3PEPF00001658.namprd21.prod.outlook.com
 (2603:10b6:510:34b:cafe::7d) by PH5P222CA0004.outlook.office365.com
 (2603:10b6:510:34b::7) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 17 Dec 2026 12:57:56 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 MW3PEPF00001658.mail.protection.outlook.com (10.167.249.202) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.3 via Frontend Transport; Thu, 17 Dec 2026 12:57:56 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Thu, 17 Dec
 2026 04:57:38 -0800
Received: from [127.0.1.1] (10.126.231.37) by rnnvmail201.nvidia.com
 (10.129.68.8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Thu, 17 Dec
 2026 04:57:36 -0800
From: Jon Hunter <jonathanh@nvidia.com>
Date: Thu, 17 Dec 2026 12:56:58 +0000
Subject: [PATCH 2/3] usb: gadget: tegra-xudc: Quiesce IRQ before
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
Message-ID: <20261217-tegra-usb-v1-2-a6a357e33dd9@nvidia.com>
References: <20261217-tegra-usb-v1-0-a6a357e33dd9@nvidia.com>
In-Reply-To: <20261217-tegra-usb-v1-0-a6a357e33dd9@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: MW3PEPF00001658:EE_|DSAPR12MB024644:EE_
X-MS-Office365-Filtering-Correlation-Id: 139706a4-e1c8-4c24-e4ef-08df5c3d5f17
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|36860700016|23010399003|376014|1800799024|22082099003|18002099003|10067099003|261022105027099003|261021121427099003|261028144727099003|261026140227099003|261026121527099003|261021123027099003|261102123227099003|56012099006|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	YKvmr1HHIl6tBb5H+JqBqwOrDvV4z3qwi+lAks370JQ2PAh9j7JECMmmt7qNhHIoHSYw3vXxETFvZUNsFV9MVKOpygapCYIXCYan/8ezDAqPBW/VC2szXwMTTa/rgpVm9OuRVTWoSzpUsDwfdEK4cMYTDE578gohSK6ysaE0a9tGgSd/j0eOqT/rxlLqHlIJjQdr4DKSURfMx3RZWojOAQueK8FfbqooPp1lO/7jy1X0QSKgNYc4HyNu77ZhMk3F1gblbW0UN8+NtnhnH6sOYGBXrrIUooW1qLyPSqZnKDAJKh4yiCuzZy89/nHcbTxnXnLYQ5COrAAmmkqoNZJoMOurcY/qXWwBaJeS5+S86of7pkS7GxglisijzTzqoy8bYuVY7NehiIejD1BvxUAudfKIrRkIH/FcdRNaCESVcrmUyrlPEBvzrKAK8IulBbcpwXSft3xG6KVgCRhUgT+SD/SIvj+RFF+5Bdwi1ybfEXOHMRXsl/L70c/HbruD4dp49gqDFz5IU9J2aYJyyGSmqakeIXzXhq6Wp8zf/zJvrS1CsGOT0VE7KMrb0fj8DLJ5FBXoc1kUiI0stnA432+JcBbvt6yRIl9Yi9p2TB+xxUVT4pBOGlVevODgGzLcnt55/bUe7BWl4h0e+897qGbSUXC1wJOmhqv2hLJjRu5E9EhovRHlnS3Y8Iju6lhlzI08ZbVvny73rjLqRHe98QLf/Q==
X-Forefront-Antispam-Report:
	CIP:216.228.117.161;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge2.nvidia.com;CAT:NONE;SFS:(13230040)(82310400026)(36860700016)(23010399003)(376014)(1800799024)(22082099003)(18002099003)(10067099003)(261022105027099003)(261021121427099003)(261028144727099003)(261026140227099003)(261026121527099003)(261021123027099003)(261102123227099003)(56012099006)(261009223027099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	JEtIN+eKzzI/09xeLTeRPmKCy/n8ei/3eeJQJvnF7odJ2v5IolAX7/EySDacMdRdk+rSxliTxaym0qzSBYZe+EtAGeMBkhbCJfY+JszgDkIHbgxTbF0bCsQxWGpp9SftCrsJYAtdz9IP+gI3CQhqBX+CKmu8bO5xe0q3KcRYu89FsikRT2Lluk2SSqTXFBPNEksD/UOBG8Obpc8UksjrDPQbDS7DPZa6mdhU1bwjA8J3KOkj3Ed25PO1BmCieF0TC9OuQFV4POgA3m6puE39EGehhnwvdeTJdMS2iC2564240EczLrehdSr9D4xARfavsT4BIdqxKdNOVCTwQXUY+KpUTihhvLoV3VW4J2htg00P3Jyk6lwx2Cs2zUttytWXgz1sekFFBF40ALUD5rjozkpN5pkNyFa/1t85anmP3Z5DUDKPKUtX8O4mSQjuvprE
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 12:57:56.7111
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 139706a4-e1c8-4c24-e4ef-08df5c3d5f17
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.161];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MW3PEPF00001658.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DSAPR12MB024644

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
index 9d16cccedddd..7506129d8763 100644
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
@@ -4150,6 +4153,8 @@ static int __maybe_unused tegra_xudc_deactivate(struct tegra_xudc *xudc)
 
 	spin_unlock_irqrestore(&xudc->lock, flags);
 
+	disable_irq(xudc->irq);
+
 	val = xudc_readl(xudc, BLCG);
 	val |= BLCG_COREPLL_PWRDN;
 	xudc_writel(xudc, val, BLCG);
@@ -4212,6 +4217,8 @@ static int __maybe_unused tegra_xudc_activate(struct tegra_xudc *xudc)
 	xudc->powergated = false;
 	spin_unlock_irqrestore(&xudc->lock, flags);
 
+	enable_irq(xudc->irq);
+
 	dev_dbg(xudc->dev, "exiting %s\n", __func__);
 	return 0;
 

-- 
2.43.0

