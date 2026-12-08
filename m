Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.7
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796738041;
	b=DNLFOFYG4OL8hf+cjXAMcE/sUaSc9SURSVAS5fgGWj0Ejo4klUBigY+uQbgmWMFPTTbh
	 f+KJs535YUzIcdwaT3cSGY++jrRKqKndV0blTzEsEZ6A8ztSxjLxTMGiEmYaW3Y1BrO3o
	 nUqmKI0usneTKyfh3EeMHkCySkzRB8Ki+8/VPIvh2UtYKl5qj6U8PBtG+xTTdrbs5Gius
	 Z2XfG6qiT5qOrpSG/9ukoGS/AkcjHFCSTWYnDLIbsDe8VCC9oaEjUrmoq8PA1zjZvO8vt
	 20xh8PRZ647/ySgc//UJ0rJaXfr7obILENwLTZVF9PBpePAOVzWhGf6UKKe+FsM/hhQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796738041;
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
	bh=aPIYD7tnU3AY+6kmguTjyTYHObHMHvPyHJU/FIUGf3A=;
	b=xeflYb8gnkyUhqXFHTXChP4uYIXGDcT7SfZIqEf76aX8Cnzzw49p3odPyS7hAlz0HY0b
	 ShPK/GAt95WB07/idvIYtcBUaG/GH+1KqvHY6DsVsEa/fQQYO95Sd3ZqXpTyq/Zh5NTeN
	 6jokZHnRjhiyyOsCiWPc7Mb0zM+mt5pjOmJPxzQ+DIpwZmKt9AmugPan4KIHYhwvmlXQp
	 xUcC1QW0Isi0f43cnqcQhZiicXdR7/EYMWT5mwr6/XoIsKZ+rUyc5yJbd+fHajvWAgx2a
	 RCkcEtqmKG3Pm7NAJ4EZlpfcU8G6iQHJV0iEn9RffwkswYmvfl6CPoVv+sJvf1BSb7g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=IpU3lrDq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.7
Received: from BL2PR02CU003.outbound.protection.outlook.com (mail-eastusazon11011007.outbound.protection.outlook.com [52.101.52.7])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DED6606A32D;
	Tue,  8 Dec 2026 13:54:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7DED6606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=IpU3lrDq
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Y5qjswIAkGSXq5zbKFrV99l9+vQtK0h2QXgW0veztuy1KtEtEFeC4Ja5QLjpRxqF4HwReu9hAlS8hPCll3lQjhU8QZ2914cbJ1pcsOBxGYQht0yqlL6VDSurVa4Hj6nDbKDhqTlFVF9xXM3urE6OgmQvlojxmuO7O1+vw6CYpYevj0RK3VBnasl/jGndoyMbUyAUSenjXC6rTHLS5UV4BqjcTfzq4QqbrX21JXIbWhUJD6xcG8gnoYEe2pCbIKpNUpA4wUHqvEPCsr3zkpTVBYZsdFW33b6ajCi75/X8UDkJol3/0BdJf26E7um4C3pxU0eOnjjrMfx6Kf2K0qrGyA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=aPIYD7tnU3AY+6kmguTjyTYHObHMHvPyHJU/FIUGf3A=;
 b=TJG98nYN76XR0GWX1+cQmu1SNzJ6q3r12KMS9xprRApLpsRJWpUGTNefICsSZcywT/RhHvDNbPl0+S64Cqf4IvsdVvoWV5x5tqmpxlT4/pZEqCsblLpHN0DdjSjP3uNOKrV8aM4fNEchOnOblaguuZjb53M62g4kI2H/53MvHWzM89gZhVJ680LZpJMU+oZnJzSDGxXlTWf5qqoU0ZMnoW8KxArIWzKpR23TJqHoIx5dsDzFAuMtkdbM/tAYlmSLuuIo5azzZ2aRlW/aYBaJXo8TgbviwzZEcMWvamTAy0+RH/YvNGWyICu6uvfAxKPLZdOFHUiGRWs/PRo3B4bgQw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=aPIYD7tnU3AY+6kmguTjyTYHObHMHvPyHJU/FIUGf3A=;
 b=IpU3lrDqk3vBwXoEqUXh4skraX9zYKc/BCwhWvWwbPy2h7Rvn/Rdp/IwB8zkKPr0S9m6/WmBn7RZ6qd1Gb/T3G+448QU/yhQvtyIdmo7D0bQcUELdfh5hknkOZyV7tsT4fMV5lo3pnerlclhF5sV67qScDONpgowULtMc/DcuMEuxFXwsrf1jSY9l2GW8+jvRbmQhbvK/c0ly/YvsZ8GMv6n+hAGQcPAtPGkQbOz/ruxWduthe41iYX/ztzcT8a2dim+JYI9/Pa2ofzKuKvBDzozlBAb0ze0FBAd7PN0zt7q7JtzKCy4SeWqXhDZR0nenua/zv+g6OgebkUum+pBLw==
Received: from BY5PR04CA0004.namprd04.prod.outlook.com (2603:10b6:a03:1d0::14)
 by DM4PR12MB7574.namprd12.prod.outlook.com (2603:10b6:8:10e::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 13:53:44 +0000
Received: from SJ1PEPF00002326.namprd03.prod.outlook.com
 (2603:10b6:a03:1d0:cafe::7) by BY5PR04CA0004.outlook.office365.com
 (2603:10b6:a03:1d0::14) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Tue, 8
 Dec 2026 13:53:44 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 SJ1PEPF00002326.mail.protection.outlook.com (10.167.242.89) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Tue, 8 Dec 2026 13:53:44 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 8 Dec
 2026 05:53:22 -0800
Received: from [127.0.1.1] (10.126.231.37) by rnnvmail201.nvidia.com
 (10.129.68.8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 8 Dec
 2026 05:53:19 -0800
From: Jon Hunter <jonathanh@nvidia.com>
Date: Tue, 8 Dec 2026 13:52:42 +0000
Subject: [PATCH v3 07/11] usb: gadget: tegra-xudc: Preserve runtime PM
 across system suspend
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
Message-ID: <20261208-tegra-usb-v3-7-64bea49895d1@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: SJ1PEPF00002326:EE_|DM4PR12MB7574:EE_
X-MS-Office365-Filtering-Correlation-Id: 18f977c3-043c-4d99-7a78-08df5532acc6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|376014|1800799024|36860700016|7416014|23010399003|11063799006|22082099003|18002099003|10067099003|261028144727099003|56012099006|261102123227099003|261022105027099003|261026140227099003|261021121427099003|261022075727099003|261021123027099003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	SLzFhigKxtEGBCIkyto+MAb9HN7QHU8y6A4lxR+9tCDjBDraoG2eJ+KmmusvenShvpbz2Q6UpCiS8Z5yYAj77yHUGW+jnV1SZ4ydipNJPsThMLWmvoKHg/EFlBFUoNJ4FEZu9aV/JLJhoTDbtxnbLebzZmuxo0dotox7mnz37rXuI5ObDIVvHVdeubsnPmMVmKOO7XlDLST/wdTFcFktSBYaFtrAchj9QpqffPItvtvqSg1OZnYwTdKONR4QDB/EHDdGZYfUixCdzLnhouDmLncTGXHiGO/WvxKFsXvUPL9VguKkI2wIF7817lmY/yimyBSJp+1smlvkIQMd0ZRSzy8pf5fq+9qacANndL6EcCADdE8O2LjaoduMcThz5xNnlCaKiqONui+tDluhzw4OgQLyKtvYz2dOB5SLbdNnSLNDhoA07S9cGt73ySdy6FSAOut02wmTcBAHGXIXVUeCOfJgaD54YeJw/0rYkzfsLio2grQFkLJ5zxuDHR679ICMrGX6ubuA3Tzu3GjEXIDP9ynN7wlHPNnfwXVonn07WIEeICidTpFqfBTwS5AZK/vpngr4bOUmoVbjiFtSitP/HomA4BFPCSKjV58e+3+jzEltU00ei09NMccJ7aSyaRvHaFCE5baaG7G0dn3qnGna1stjcaxS+brbv8t5ePb6URDjsp6CGq11a/dgyNJL5vU0PhnPNm4yeh3+/CDWa60zOw==
X-Forefront-Antispam-Report:
	CIP:216.228.117.160;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge1.nvidia.com;CAT:NONE;SFS:(13230040)(82310400026)(376014)(1800799024)(36860700016)(7416014)(23010399003)(11063799006)(22082099003)(18002099003)(10067099003)(261028144727099003)(56012099006)(261102123227099003)(261022105027099003)(261026140227099003)(261021121427099003)(261022075727099003)(261021123027099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	ybqcONFQWtVlzDFpVepjY5OjRV0F74TklH6SzlPS7hbBLP/0sjIVvF3MKLUhdxoKaiMYxc+FVE2HpKoPoZ5MDRGbPsx+8sclhuK7S1s1+Wznj8QDcLRCXNlYGNzAAt/YZr9x/AfrnqxL/V6nlqKII382hK3cOUWCtEwNhgMya08yiqp0HF8xOxK57z2mErv5MaAti5sU72JMqqclV5+Bg9ewUCjhnjJb1zNNJlZ1Q9O51T2uhLgrRaE+f06lIVDnxrDvwdIAohgNDchw0UEgHmuFEqyCmQyLByW7snohYphI+BZmSUvUY1555sRn/O4ByZZPZTWX9UL84XtHj3oFZ8DykmJmyAWGWBgXJL+L1gwIgqfnHFdoocwN9VCkWGCfkNgQZyqhxipuEnEA+8Y0iIo8d/p33NiZ7wkYr917et6wWs3Jray88LA/QNr00AjE
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 13:53:44.5071
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 18f977c3-043c-4d99-7a78-08df5532acc6
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.160];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	SJ1PEPF00002326.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB7574

The system suspend callback leaves an already runtime-suspended
controller alone, but the system resume callback unconditionally
activates it. This enables clocks and regulators while runtime PM still
considers the device suspended. A subsequent runtime resume activates
the controller again, unbalancing the clock and regulator enable counts.

Only activate the controller during system resume if it is not runtime
suspended. Enable runtime PM before scheduling USB role work so that the
worker can resume the controller when entering device mode.

Fixes: 49db427232fe ("usb: gadget: Add UDC driver for tegra XUSB device mode controller")
Signed-off-by: Jon Hunter <jonathanh@nvidia.com>
---
 drivers/usb/gadget/udc/tegra-xudc.c | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/drivers/usb/gadget/udc/tegra-xudc.c b/drivers/usb/gadget/udc/tegra-xudc.c
index 02ecd5f1b577d2a0f07f3653e58f875640f40057..475020f850e2d866a866dde4a1dc7b7d323750f6 100644
--- a/drivers/usb/gadget/udc/tegra-xudc.c
+++ b/drivers/usb/gadget/udc/tegra-xudc.c
@@ -4067,9 +4067,13 @@ static int __maybe_unused tegra_xudc_resume(struct device *dev)
 	unsigned long flags;
 	int err;
 
-	err = tegra_xudc_unpowergate(xudc);
-	if (err < 0)
-		return err;
+	if (!pm_runtime_status_suspended(dev)) {
+		err = tegra_xudc_unpowergate(xudc);
+		if (err < 0)
+			return err;
+	}
+
+	pm_runtime_enable(dev);
 
 	spin_lock_irqsave(&xudc->lock, flags);
 	xudc->suspended = false;
@@ -4077,8 +4081,6 @@ static int __maybe_unused tegra_xudc_resume(struct device *dev)
 		schedule_work(&xudc->usb_role_sw_work);
 	spin_unlock_irqrestore(&xudc->lock, flags);
 
-	pm_runtime_enable(dev);
-
 	return 0;
 }
 

-- 
2.43.0

