Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.12
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797512277;
	b=aiEDBMRz1tUBix7mLe8YTnx0w/mvmg+aSHemF9j2PZqqXeLGa8aC1BaqqemGrdcKIrQj
	 ztYoNpe620bjWxhCYnHDsMqr9tvxuLeBeqT7rzLn456qjdXaUT41PzxqTSSD/fDLyD6Dd
	 LEb3uObwqSprIn5kESB2WIHVU9/xDr3/VF3nrM+145CBh6PIGr01DEXbaR+k0RjI+BF0N
	 LimBdt/Jh0TXTsLZ5J00HXRB9OQrbVIKW+iW/hTBddRn51atES5E4CiW4btSBn9k7ZXoH
	 wGjAFnooRwhOdPCxPyt1Crv3xfmiuTzTcswYI826d2eSeq2CC7N8b576WRjk3oM3oxQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797512277;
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
	bh=rwljuCOBDrGupQgjk8XHgwNzU9xAvwYdqJRSZtUaLxw=;
	b=mq5bomNAyY0f6E5qBfUo53FRS/SE+RXyKwYHA3xfS9oPR0wTZNfnAyj5LIFBdYqxj5dG
	 voxlOTYLTvCRBQvif15xxpdlAhEO8LxXKpHNTnRg5cywj1M574dzVlvBTaOX2a4tTEuZx
	 hmP1DorvM6pk3Pu8wzQS9gwfHhpVnKmKNAuoaerK0CqiKs8amHn5sPjgxelONC6vunUMT
	 zVMVAhvhHAFG/diy+lVLAbo6tjXQMQKQhMOl4/NU14LX+sNgDnJT3/N2OF0qQ7S2eO8Lp
	 6m1zxY2qE4x+jU94fV2qcV7eDx0TTYuW35xGHmGcv9wNIYmvpnDVuuSzK9AY5Obu2Hg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=AGfMlLK4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.12
Received: from MW6PR02CU001.outbound.protection.outlook.com (mail-westus2azon11012012.outbound.protection.outlook.com [52.101.48.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43AA4606A32C;
	Thu, 17 Dec 2026 12:57:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43AA4606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=AGfMlLK4
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YGjwyGzTv+X8aWZSoy7wixNRDK9PR52GBihgLF8jBYb+tnTGkJ53yVixOWMxDe7rEbmcrrXQFkbCjFEBCOODjKlm185gerZVMlDxdL7bfghCOlMXo4S020MFsUll9+35BmWqpcvwy5J4jw28kLCQGIQFSrMzUx7TIPSGEFf1tyxy0HBIC/4CE9PajEDoy4NsgNVut8o6EL/TUbrWKpGdEXcsbseiVT9jnz3xNb3HKqYmftHBPk/CgO7HvZMaMjcP3+R0OIU95dU2wcflSEPxx5aAZMf3RGG4LrxUNDGjKcwSgiTEqfmsqphiepm+S6K8FLTxbHExaXTLph59efNMjA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=rwljuCOBDrGupQgjk8XHgwNzU9xAvwYdqJRSZtUaLxw=;
 b=WM1gu2VKeskZQXB6IANw58QGteSn3QCEyFBM2jJqLoKwZo/rG4cg/9dnaePFNed//mwWwz5txGWTT5tz5NAmDbm+gh532sz9hZHb09Y2PUUgn9p4PpWIdmU0yu5WJTk+1T0C4TSxVI3XYT6NBE3H6UqfDyGf0j6FqAeZJLNiJZrC2XTEYaWlB4oXL0nO3vOD4jlAPQc/7lUwOa/BfF/DOJMpPRy5I3K7KzN8Z9Y1xmOKWfDOg+n0fIodX1mFPwd/Knnvpm+VLs3e94a/bs7l4x5q5ee4GbrUdBFbP3MWs87kiruZ3LBz8VnrngcyT2ht4FUaIc52GfXc61TyGY5xEA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=rwljuCOBDrGupQgjk8XHgwNzU9xAvwYdqJRSZtUaLxw=;
 b=AGfMlLK4C8/MydBOA2DVtITH6OcAbxHsdEBeb+KlGZawC4xAZjpjgduIgBuCQAN/NCbbZajZxbK6u2ELsrrfRbTgK8r2M1GmGOSdA6QzoiDG7Nhas+eQGxtGXwUGj93dYvJQEOCi3Jr7AY6P8/cvTg/QvRQGBYCvbGbqlSFVJ8ZfAzUmCfywfz2Ciyk52jrFmecM+0TUjWR6maW4AyweSvyGVRAwfQflINDCCXPUVeYb9QsOibaj/G9voCski6ZqhfleiTBu8d1GEjoJbIyMSLoYaYtZxHRINS4/cEbT2NB2v4tEmthe8mbkfSWtsv3oHpttTvDxbqE8PYp9EHv0rQ==
Received: from MW4PR04CA0085.namprd04.prod.outlook.com (2603:10b6:303:6b::30)
 by SAVPR12MB999146.namprd12.prod.outlook.com (2603:10b6:806:4e8::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 17 Dec
 2026 12:57:54 +0000
Received: from MW3PEPF00001652.namprd21.prod.outlook.com
 (2603:10b6:303:6b:cafe::7f) by MW4PR04CA0085.outlook.office365.com
 (2603:10b6:303:6b::30) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 17 Dec 2026 12:57:53 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 MW3PEPF00001652.mail.protection.outlook.com (10.167.249.196) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.3 via Frontend Transport; Thu, 17 Dec 2026 12:57:53 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Thu, 17 Dec
 2026 04:57:35 -0800
Received: from [127.0.1.1] (10.126.231.37) by rnnvmail201.nvidia.com
 (10.129.68.8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Thu, 17 Dec
 2026 04:57:33 -0800
From: Jon Hunter <jonathanh@nvidia.com>
Date: Thu, 17 Dec 2026 12:56:57 +0000
Subject: [PATCH 1/3] usb: gadget: tegra-xudc: Check current device-mode on
 suspend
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
Message-ID: <20261217-tegra-usb-v1-1-a6a357e33dd9@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: MW3PEPF00001652:EE_|SAVPR12MB999146:EE_
X-MS-Office365-Filtering-Correlation-Id: a0a8f371-925e-4456-2846-08df5c3d5d26
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|376014|1800799024|36860700016|23010399003|56012099006|11063799006|261009223027099003|18002099003|22082099003|261026140227099003|261028144727099003|261102123227099003|261022105027099003|261021123027099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	ItFOmrd3tlpFXt2K6Mtv0lGghWBSAC4CUEU1q8+GprGzbJPCau5hOvwkUiQXC7TclyodsQj8IN7RS6b4hhRKmjY6jEzyVRPrbpOTBGkB+7ifMa8plz19olvZgTq+nQJoXiO/M7ni7A4nNlYdnLvV5qZiJ2d4NC2bQqGuDqMNr/SW7eletggC6i6q5wTGpKsARf9+kRqrHJHNoFPfzz6bu+fbb0dY7npkCaUU9sxYcYq1pCw1noap62pcoWiCQNy69M4PwnsbmrbEwvWsmDUiZrgkJOuMp1mOMT6cTqvm9PRth6kULq2mqBQsvHXk32an8np2qkQp0aJKO7jG66BdY89pjMzLodmNIvGHLlwRV2+5Eom7W+cgS5aUh79XpngR0FvturceClauGeS+320EAvtIMFkhN3+2Lyqs67BcLg+SAMhGPOig0beq/UH5lnvq/uhLjffAWy/J3ohDMOZS8yQBHjEjSW7XM18Hm1PZTafheD/Lh44UlMT4Ojq+vHtEQGTOZOh+CHUvSgckllJ6+0SOQJ3Dus06V/ekKi01hBzO1rtEMIDeyjjVyOdOn4jJl3vsI0Ia4U+Z0z7/gQPfgSBDNMBlAIFVYHNhi6pCA3nAyAeR5dBXktnDcdCAKEt/Da/f4toXqLifPGPB/OAxqmpHSqYex0WT0G/dxiKm3VkhsMu3i6hPyPmL/toV1stX2u5Yt771wNBd9fAeVNxU3Q==
X-Forefront-Antispam-Report:
	CIP:216.228.117.161;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge2.nvidia.com;CAT:NONE;SFS:(13230040)(82310400026)(376014)(1800799024)(36860700016)(23010399003)(56012099006)(11063799006)(261009223027099003)(18002099003)(22082099003)(261026140227099003)(261028144727099003)(261102123227099003)(261022105027099003)(261021123027099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	vxStKftyB/28eXHOX2yyGhgF153rZ4xZHvZPD+jBYCh0PvtpsG5A+xAQ3DBNmCiHCMSveTxwjdQR7QHpfqAuLl3pbDYgdZF0XHbj5Gg56KmjOYt32+gwkME9xJpAKaC+11v/v63yQU7ijrWimg2QwZaDnP3a0iYej8ES9BpaJQ+LQYdHI2CJp13Y7UOLvavu3b+ANSKN1zfxY+euBPOiirWwPFgNDPt8o86OlYJHbooRswjnx3QUfEnG2viDYwhuz2mvEd9Cbpn9DKadTOam/SZCi5XpLXe+KmhAmNQiUAM+UloT64SSr4LOcorkbJh503N1XC/VVeJniGPckNUg4lYfbum6PjL7pGV1SbshXsG/UX+ehfAHsAbUtB8pb0rAVxjQ9hFDos4DstA8Y7KUCQLW4+iVb8K1A8obiz/1w6xUO4J9Qw2k+6Rn+3EehDx9
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 12:57:53.4374
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: a0a8f371-925e-4456-2846-08df5c3d5d26
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.161];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MW3PEPF00001652.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SAVPR12MB999146

A role change can race with system suspend:

1. The PM core takes a prepare reference while XUDC is runtime-active
   and device mode holds its own runtime PM reference.
2. Before the system suspend callback runs, the role worker exits
   device mode and drops its reference with pm_runtime_put(). XUDC
   stays runtime-active because the prepare reference is still held.
3. The suspend callback flushes the worker and sees that XUDC is still
   runtime-active. It calls tegra_xudc_device_mode_off() again, dropping
   the prepare reference. This can queue runtime suspend while the
   system suspend callback is deactivating the controller.

Fix this by only calling tegra_xudc_device_mode_off() if
current_device_mode is set when suspending.

Fixes: 49db427232fe ("usb: gadget: Add UDC driver for tegra XUSB device mode controller")
Signed-off-by: Jon Hunter <jonathanh@nvidia.com>
---
 drivers/usb/gadget/udc/tegra-xudc.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/usb/gadget/udc/tegra-xudc.c b/drivers/usb/gadget/udc/tegra-xudc.c
index e24450bf9550..9d16cccedddd 100644
--- a/drivers/usb/gadget/udc/tegra-xudc.c
+++ b/drivers/usb/gadget/udc/tegra-xudc.c
@@ -4238,7 +4238,8 @@ static int __maybe_unused tegra_xudc_suspend(struct device *dev)
 
 	if (!pm_runtime_status_suspended(dev)) {
 		/* Forcibly disconnect before powergating. */
-		tegra_xudc_device_mode_off(xudc);
+		if (xudc->current_device_mode)
+			tegra_xudc_device_mode_off(xudc);
 		tegra_xudc_deactivate(xudc);
 	}
 

-- 
2.43.0

