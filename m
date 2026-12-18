Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797588710;
	b=FeyHHrl7LRoGvMvrwEiig3sjFrbDQytJ5ppD4AgYXKUVLlqpTLjZWI4H4JsSRdvrS807
	 ZWBj7HY5dv75jAl2smR2VXAuL0pijXxJpMBQImIFYdwNSNzVXrTaJwapsRPmgu7BOOv5U
	 G2zPyASrOUE9B5vbV4IQ98v9xR6adD4LO3ouue/icG5g5Ogc8hg4BNoZ9vMUyXTE1Ywoi
	 JnTlsH0sq0ZM7s3chFm+GKkMxaMVbFyQbTOCn58MLc+ir41oIbQt9KFA3C1zp+TFPWD6S
	 CrWfdG/URBFIXvSOplLtQkXhyNfBtq7sRIz8ycU5uZAfFnVlbqXjGiBUF9ipXBANoXA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588710;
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
	bh=3ANzxXLS5wm8rAhi5cCXCphHUwWLc2oSDc+5tlgZlr4=;
	b=POVrDRBPPoWR1dhcpEjsM4ipHCs4WoS6Es646eSbNN1oC/o4FgE9LpijyVc531YA5aAf
	 2gYKgoZPI39maCtjDFLsG6VndZdtF3VuefEARWrS1KkpIhb9YK8KAqbtRYIDsObzYZA7z
	 PHEsqcJfpxy3WBUSGJ/JLk2dv2k6GcFmSW2WW8/K0RFz0qbvcUQz7fWXuKP/8Vt2Iy+e3
	 0ZjchZ5JnvxGebUHDq+Y6JhWEWP1rNHRmsrjccEEHXvI0u7sE/avvy05XbZ3EFHbe1khA
	 NGknplabMhbVBxkpMYXQgxCsNk4mwsYfs6s0fCEsW38XB+1a5t4+x8SfGBRD0kduRQw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=IpLf1Ik7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.48
Received: from PH7PR06CU001.outbound.protection.outlook.com (mail-westus3azon11010048.outbound.protection.outlook.com [52.101.201.48])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC6B4606A685;
	Fri, 18 Dec 2026 10:11:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC6B4606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=IpLf1Ik7
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QFJfPGYHWXBpWTEcaxML90zMslbzgCRQ2OfFTdsKDkZOGimkOoUe4GYEt61b1oBJPODUt2+mJmiOPo8PluHJ+bPVqelMBDkMjtzLAaDuvJfdhgFI3rsNiP4J1sJoIFXe11xYRj2EdSG9cz6C2xwh2d6zNcJcx+lbEouCJCBvS1KNYj6bN+U3EihTEsnW37cQ3tiUWDbuVuztx80/8bt7xmTbZ0kDEkM2f2vyZdTeF9GwBYANHqxWHUy4WH62FrLoA8rAEPVlrM941sDpLelOdFYxZ5wZMr62Wv7bK4fyFxEUF2LG+HxwcBCtYi6fwMDuYGtLQ9ttySeDAVAlBYMyFw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3ANzxXLS5wm8rAhi5cCXCphHUwWLc2oSDc+5tlgZlr4=;
 b=RZn9ZY429FQeVnkllWd8XR3DO5fAlxkPp3s39mFD8srD3ObCTzMBqbTtYWVUaTrD5AIhGNRwaCnKGRQ/RiuMcUIhEJ2j8q2/61p8UNGyO1R8Zn+psbGyZvKJsTgz1hB/SqbLvijQP1sg9/Ykxq4eCTZH+Ebf4ESQNoy+jNqd8RS1KvNRLyZbm2LgMrl2G1MBDWLHj10LYLwwInby9VzWZC0mhCqBqMBik1ySyfPGVC6AfMKaTnRd4obd/ZSekpRCv2dq0e3rOsptSG7/X+mzuuNHtHQV9bsAfCc+qGRhZYZflY16KqeVuqa+hgvfaRqTVFczGglDKqAlofu9k0Y8BQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=3ANzxXLS5wm8rAhi5cCXCphHUwWLc2oSDc+5tlgZlr4=;
 b=IpLf1Ik7XTDwDzNFgIwZ2qMVuJ476fULgJEjnYLm2MUyntpKSyKps2Q4dtHXr2DWclufGjjlEEawWcKpWbR8ifu1etoSY4XX0f+EBN+MvApa59lc9J3j+6xOiPcMOGlm+nxvsgCfGZ/GecXuxcnsGhk0mRp0sPdprrl0xljs1gvPFTPU3LaLSkSlAjnPqtd+fJ83UGJtPB8S0DNdiLkSCiDDSfYpfmhbDuIGg+qCr7PMD2Nz16MEwKF1+xiuHE+QFjvie3hBub4eyAsrGib1Kng7oEelfxUrfnK9PimEJ60yKhqPMm2EnyqQ3IG/UjZ4ujQP8p++CEdn5naiMRAkmg==
Received: from BN9PR03CA0746.namprd03.prod.outlook.com (2603:10b6:408:110::31)
 by CYYPR12MB8963.namprd12.prod.outlook.com (2603:10b6:930:c3::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Fri, 18 Dec
 2026 10:11:41 +0000
Received: from BN3PEPF00022BC7.namprd05.prod.outlook.com
 (2603:10b6:408:110:cafe::a0) by BN9PR03CA0746.outlook.office365.com
 (2603:10b6:408:110::31) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Fri,
 18 Dec 2026 10:11:40 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 BN3PEPF00022BC7.mail.protection.outlook.com (10.167.248.212) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Fri, 18 Dec 2026 10:11:40 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Fri, 18 Dec
 2026 02:11:18 -0800
Received: from [127.0.1.1] (10.126.231.37) by rnnvmail201.nvidia.com
 (10.129.68.8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Fri, 18 Dec
 2026 02:11:16 -0800
From: Jon Hunter <jonathanh@nvidia.com>
Date: Fri, 18 Dec 2026 10:11:00 +0000
Subject: [PATCH v2 3/3] usb: gadget: tegra-xudc: Deactivate on probe
 failure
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
Message-ID: <20261218-tegra-usb-v2-3-2621f0151d5d@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: BN3PEPF00022BC7:EE_|CYYPR12MB8963:EE_
X-MS-Office365-Filtering-Correlation-Id: 49a9706a-cfac-48eb-4ae2-08df5cef4f43
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|36860700016|23010399003|1800799024|376014|56012099006|11063799006|18002099003|22082099003|261026140227099003|261022075727099003|261021123027099003|261026121527099003|261028144727099003|261102123227099003|261021121427099003|261009223027099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	5P9BJmE0BohvXlWXfeJcJsRadL7d65xP04x0wOQSI+4urxS3YzzfnVdv4I1yYyWxCWhz10R0/nptFzI8+PG3bWNwtUHW18O3d3ibBC0y3YRTcRuZnFxg0O6e/jeaJb679eP2V+5EiOPeN94RSWODoQ1vvwAk53M62DNwmdErq3cGnejzG5y8/UYgFD98r0efyQSPbrEXc1omN+jm+Y5NzA3oGip4SujT6hUDsY258B06ZIrvRCgvTJW29VfKKf9orJtFD0jDJvmBaK23R4bW1iMHniYllZs3xmFjA/+sxbyTgVrONU+4k8qYjzwE4tvjONNSozD+TzG+z9iDqK8d3IAHoMUInfmntDtMnTE/Sf0k8cycG7BjzAork1tjzh/zIoZuIpHl/SFpZXvBdQrSpyXsf1No6QhEhj6Dn9/UoWUV8EDfykqIyRLCoIeOpe9XOc/e6qmkn8pzKQCIjpyjQLBItusbWI64cx35vKT9XgeXSNrGvLINLrVPlea9+SuLim34UlH1A5XILMmwbTQvxOOnCBqXjCUj0A7E7eNBRY1itbrqiFv4pbnrCny+R5Ix8jT4VrnAZce1bIHeUBEZf47qKL6lBYvJGqXvLPMKy5gZ+So2C3cyobXULFTmRvDfWvwAj992a6A2PfuY23Jq7GK9Ni+qPOLX5mCdz1Gh3XimNMbDMmlHjMnkczsXtD4PMtrJqYw7bjfP6VDUuW1VGA==
X-Forefront-Antispam-Report:
	CIP:216.228.117.160;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge1.nvidia.com;CAT:NONE;SFS:(13230040)(82310400026)(36860700016)(23010399003)(1800799024)(376014)(56012099006)(11063799006)(18002099003)(22082099003)(261026140227099003)(261022075727099003)(261021123027099003)(261026121527099003)(261028144727099003)(261102123227099003)(261021121427099003)(261009223027099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	/MKNJLo89MgTsfghzNYTdqXMsL74BlMI9XzGEgVtmFA0DAhyWoFs3aa+q9J21dJ4n0qtatjpOvQqP/0aNaqJf4jnpK3Lk6Kgno/tpfZSKSFpWWvEMCvgDBecWJHS7iG5oxxhC4guREDdtUBmdY5gTVJwU23OlpHKtv1ormj3mB7aiORB761WQukNlV/6fscJMdc9xBIvZFwtaMpftDpiY4gOhW1nzS5YBGUrJD6vn1eZacAIL5WGnvBHooW7yKhrBDGrltHCrBnjwXdrYGyyBNYfqfNjqbDEeQGUuC5Cp73n0D9PlNAAQ5aMArcjpTavV9eOnFsO2uU7p4YTtsZaEKTitUThB14Bc24xT88xGZajrbmEGMp5bkhbhoYIycZPJFeWaubwtXZgfl6BWXLEAJJTg+1ncPS2lRSdu8+EcjbbQXW/k0EuDEiZ0feAj97/
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 10:11:40.4985
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 49a9706a-cfac-48eb-4ae2-08df5cef4f43
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.160];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BN3PEPF00022BC7.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CYYPR12MB8963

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
index fe9b580dce79..5143d153a023 100644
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

