Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.63
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797512286;
	b=zOMdTblDsx57HdvotYnfNiWZWEhXJmTYOInN2w6+o9Qo1VkG6RDnYAnL32xAKjSaosNP
	 Z6I6iiva+8fcifw3ELRQFuKVMxK2IzinHvFVPprypMV9xLrirmTrlS7MKvmz+AhaiKlN8
	 yboBDX0i/6GFUw9HpOv3d7xF+9AUBa2xmiD83Vst0qxlyXNhdBOI2zf99zKjfK0gG8BP7
	 0ojnmqDfUEF/t1ZSXpx2wa4DPqRZKo0JmM3TpIsohr/M/LYcV1VzwYGCboWDOfgmK6/jp
	 G8170F2vkuLkXi4jWLa4Pah7oc/iu80aRymyxctfDlgNWtFCMQLvz6/xjHRoPeFk8Hg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797512286;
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
	bh=y+YBUtwHqM6wT68Rsj2vwqznk9n7DHkGhjWp8e8AGc8=;
	b=TqbcGXytLDlnyzWgk0GkhnwVRNvEmlhrOYPULCaSh3K0Q2ckm4gmuQt4Qh8NdyMrCPSJ
	 MHToIrWdByWkYLFZF1aPLLvct3vQqT8fUVYtQ9SCc4nnBL4VluqtiKDSfNBz79Plt6+vI
	 AuabKV+GZinl3vPj45REvZBgRKSVBddsfduSnxByVeusiTPY/l6XUhVe8jOOYf9edU3QK
	 vjQ+bjZJyQMon4Nqa2yp18d10+8Js7wJNRxGhMw5+crRe2fEpgD1NWm4QvVvXg8xxcYif
	 SXUPjkq9RDhiHgTykP2+3gmXjO1H50WMBZUFsghuruNxqvEkjMuOVRez8PeIRL62XOg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=ozmAwCI8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.63
Received: from BL2PR02CU003.outbound.protection.outlook.com (mail-eastusazon11011063.outbound.protection.outlook.com [52.101.52.63])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4FE5606A329;
	Thu, 17 Dec 2026 12:58:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4FE5606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=ozmAwCI8
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=WXljtpPbaJozU5xuxTsY9bVEfjF9UZ358C9vrb7KW2RXJazMgj9TDRAdRmwirjZkEYGeSmhrsmO6wLgmQWMSiMlsyXom6VgsfSbSCW7H8hV76fyof06N8z719VPTYfj0cASeeZYbqsBfoz3t2Fpwy6t7Q/xwDw5HFF/IbD0qIhkP97PV0XfstF8jSuutN5L7m8hAXRCpMlCQ4osFRIcirrVIJ135WeOMNUXDwyWqKqiVhiFTGEI2EszAUbRazwgl7e+rAN5H1Ju4myp+xXc52vXV1347J/RolJG+RKCirX3G5QKaed6gg5BDDPEj9dKhJ3Fu0P2JNrzulGog5Q/gaQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=y+YBUtwHqM6wT68Rsj2vwqznk9n7DHkGhjWp8e8AGc8=;
 b=eG5FIeuLJwPePlrmuS3JOCHQXfPUy2xJbfMVVPw+M2aRSsoEKVEI4mGrGrpaVB9841MAU4QUgEdACko4jz83LozXiavMZotqf0hiFNcX3zPFPkiTEEBubmS1m2s88HbGIN80GThN2ISqJVese+j35cNusXwPoWc888kgYeMQMhba/mWdLdO9EvbMjFkHublsyV9PYY/qZlBeGjjZxSKIkYRmXHm7TZ2mXbzKycwFvTbKqdQuD/kZtFaJJIPeUnn8qN/+ftdrqxD7JPv7f2PwIauaXpxVxKoVsj6ZxR/z7ZssSGJ8WYBNCl27ruUkFA7Kqfg5essoSTLmzlhVPStESw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=y+YBUtwHqM6wT68Rsj2vwqznk9n7DHkGhjWp8e8AGc8=;
 b=ozmAwCI8LkYFiaT/YPVipbDL3G49+omvNu5GNA5SWR5dvA2VwEkHq26a5H2VAFunDTFlfPZXiFn/HIIJt4O3e5uWKDjn31CE0yeKNfQfrMaqceYVQ+a/1DIiJllba0m1ZNy4/URJoI4JbymXGofWHMIbovNhQbQejlBpKuPNlnRnIBD3e8rlQfo7MMddS/wYw93Q3uWVTB41aOgSOUmb2o+lnyvPidWa+zrNuj6Rpoexsdb+BcLA17PpLo29v8yx+tnulO/vYUq0CGI0L7ZYz8C2pfJh4bM4F2sGCZKKOCNEGtVN3P7AvHa0RYtRWRW84O5CvFR27M+9rPh6obFAAA==
Received: from BL1PR13CA0203.namprd13.prod.outlook.com (2603:10b6:208:2be::28)
 by SN7PR12MB8102.namprd12.prod.outlook.com (2603:10b6:806:359::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Thu, 17 Dec
 2026 12:58:00 +0000
Received: from BL2PEPF000352CF.namprd02.prod.outlook.com
 (2603:10b6:208:2be:cafe::61) by BL1PR13CA0203.outlook.office365.com
 (2603:10b6:208:2be::28) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.8 via Frontend Transport; Thu, 17
 Dec 2026 12:58:00 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 BL2PEPF000352CF.mail.protection.outlook.com (10.167.249.137) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 12:58:00 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Thu, 17 Dec
 2026 04:57:41 -0800
Received: from [127.0.1.1] (10.126.231.37) by rnnvmail201.nvidia.com
 (10.129.68.8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Thu, 17 Dec
 2026 04:57:38 -0800
From: Jon Hunter <jonathanh@nvidia.com>
Date: Thu, 17 Dec 2026 12:56:59 +0000
Subject: [PATCH 3/3] usb: gadget: tegra-xudc: Deactivate on probe failure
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
Message-ID: <20261217-tegra-usb-v1-3-a6a357e33dd9@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: BL2PEPF000352CF:EE_|SN7PR12MB8102:EE_
X-MS-Office365-Filtering-Correlation-Id: 5a8ec724-a938-4f41-5bf1-08df5c3d611c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|376014|82310400026|36860700016|23010399003|11063799006|56012099006|18002099003|22082099003|261021121427099003|261022105027099003|261022075727099003|261026121527099003|261026140227099003|261028144727099003|261021123027099003|261102123227099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	o0axYA0ag4LvSYeEM1iVROj47vnnAyfkylej68KFD69Wcc2+q52Tdzng//Pex7Hu165xMlR+nLFQ6+kYB+2ZeXjRvLwEXsZp2Y+s9T6hwvpchjsC0XVIhtBfktdjEzIhmosHVWJuev2aQ714qOxCL7pGiIG2h3QmlSXUaV5VhAxRcBxPwU720SEZxK1pNFxhrlKiBDIrNLU+PnExTwoECm/sKcoUn1ly3O1hcyioycrW9Q6VaNYEbTuiODub0o1UoP9hQg+BZFMgIp0kxQk4l8kQG7Nwj/37hSI6PTDeIUk5z6rlSgoHchbnrtJuviAJESELxUEl90Mj23Hf6WRM8lCVipApvWsAtO93t9RKksiazElpgH1UtVnJ6ZxsSgdq9bfpy2UsyCbTvA1dVW7wQ39NpD4bLvvvOpiebKy7yrjZQk4fbyd4NoWBaBf2ZX4WImSEHArd/MtiXBdZbo4VQONTYkUvOmUxJ0jbv0ys/JLC/cLR9wb42TnqzA9ao9Ev6SczS+oU5DAxjZJAj7beXcD7zazQmzvblL6+LKanEcS+xKuVOsY/2fB+BtyfWCmpTppTUEuBPHXIh+3E0qA0/o2dMBvstGRBrXUp/uRAyaINc7FUu9w+ps/pDFzBwtYSgsKX7i72F94PBuzeNK757/brhT9xgvT0Qeo0FjoV/K6ddq56O7K1WHewaNrFdIjw9u+N8qyqNCHkjT2L7Ka7xA==
X-Forefront-Antispam-Report:
	CIP:216.228.117.160;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge1.nvidia.com;CAT:NONE;SFS:(13230040)(1800799024)(376014)(82310400026)(36860700016)(23010399003)(11063799006)(56012099006)(18002099003)(22082099003)(261021121427099003)(261022105027099003)(261022075727099003)(261026121527099003)(261026140227099003)(261028144727099003)(261021123027099003)(261102123227099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	qTweTzB1Q/kyJ9o/1OZshoq6cX+ug5azxk+sRjUOvOmxPp0/fMUNAXvvM9D3OFm+XfH2LY/EHwoWxvRMj2uEZB/EGdldy1RFE2T11CGcNsAu6add44xd2CmITj2qSwdC8maGmvJTb04JQ+E5pbK5Rm1rV6UdKtZMSp/yWxjVB6HJB27KtRDO1YYJdqbBLj0Iv+4+grKqCDYRwT2U1hk6IoP5Zf/WqLgwGg+U41XdvVGaDerRxSpj6OO+cEhkeHHEb68Gm4AQXlYdtUgj91B19AKwdiyFShaI+tZvRHM3vOxDLgmp+jJADJj58qNXSJiWqALttaT+bxnSfCk+oTZgAypvuUVOUksHtNymDW/0obdFj/jq6Drhg52oRuFuzUSmw02+0tS2POv8hei0MYpoWWhfw6jO7NNGjWKFf3wDd/uDUELc4Kk5ui9ZnH8p0Lvg
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 12:58:00.0155
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 5a8ec724-a938-4f41-5bf1-08df5c3d611c
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.160];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BL2PEPF000352CF.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR12MB8102

XUDC can runtime-resume during probe before gadget registration
completes. If registration fails, the probe unwind can leave the
controller active. For example, gadget registration can resume the XUDC
before creating the gadget sysfs link.

On probe failure, after disabling runtime PM, use the runtime PM status
to decide whether to deactivate XUDC. Guard the status check with
CONFIG_PM because the no-PM stub returns false for the suspended state.

Fixes: 49db427232fe ("usb: gadget: Add UDC driver for tegra XUSB device mode controller")
Signed-off-by: Jon Hunter <jonathanh@nvidia.com>
---
 drivers/usb/gadget/udc/tegra-xudc.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/usb/gadget/udc/tegra-xudc.c b/drivers/usb/gadget/udc/tegra-xudc.c
index 7506129d8763..08f44f707d85 100644
--- a/drivers/usb/gadget/udc/tegra-xudc.c
+++ b/drivers/usb/gadget/udc/tegra-xudc.c
@@ -3900,6 +3900,8 @@ static int tegra_xudc_powerdomain_init(struct tegra_xudc *xudc)
 	return 0;
 }
 
+static int tegra_xudc_deactivate(struct tegra_xudc *xudc);
+
 static int tegra_xudc_probe(struct platform_device *pdev)
 {
 	struct tegra_xudc *xudc;
@@ -4054,6 +4056,12 @@ static int tegra_xudc_probe(struct platform_device *pdev)
 
 disable_runtime_pm:
 	pm_runtime_disable(&pdev->dev);
+
+	/* Gadget registration may have resumed XUDC before failing. */
+	if (IS_ENABLED(CONFIG_PM) &&
+	    !pm_runtime_status_suspended(&pdev->dev))
+		tegra_xudc_deactivate(xudc);
+
 	disable_irq(xudc->irq);
 free_eps:
 	tegra_xudc_free_eps(xudc);
@@ -4137,7 +4145,7 @@ static void tegra_xudc_remove(struct platform_device *pdev)
 	tegra_xusb_padctl_put(xudc->padctl);
 }
 
-static int __maybe_unused tegra_xudc_deactivate(struct tegra_xudc *xudc)
+static int tegra_xudc_deactivate(struct tegra_xudc *xudc)
 {
 	unsigned long flags;
 	u32 val;

-- 
2.43.0

