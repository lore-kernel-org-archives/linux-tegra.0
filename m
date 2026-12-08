Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.1
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796738026;
	b=Pgx86fnW3MfZ0Gx98o303QxWcK9hThYA1E8wqh36IyF4+DumMjRY6oiErizZieBu6i4K
	 ovPStP9XQouC5sCyh/bE5KhQaWxlsSsd60fN10X6Xv6aLIoOKmmbx107XjO3H0vhVbPKp
	 UjgxY9i6Qis2O2wyKwq4BUlGgaLjrrvYxfIUlAaLKvsEImQCdLs1sfh9n/kZOE2vKEyvs
	 bncAOct1QhgPs9roiWae/beXqvpqwFtH2IxnbUldMMu1T/FgG3zkJYaB1158sylNvLucz
	 BOcVv6cE4D6B7oZft18oHev2e6Dm6qnCGiNixJ9g7+DAPd3GLV+8il0SlReWlEG/waQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796738026;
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
	bh=uwEqBTZsjiQBI0UoT0W0wahvUCZKwNTsfhlwncmoQHk=;
	b=DaN12bgQ7NNeuNOAipoXoDvTMiMw70wD8fEwmHSkh/oBftEC8yKNWfTuVLCp+JusU5aK
	 j3aB8nRuZmu3oY8h5RsaSqGkCvSfO7qXSLgWfowNvofBn/OZXBJ2iWNtr0FWv3sSFCb4m
	 3rrogZWltkkmj6e/9MRjpNgdb4oSyhzi9Jrz/WhYpEhvfYSYmtXO21zr3VD9bcmxtBwt5
	 auWvEL8Hh1c4CcYD0sGH5XtrsZywaoUebADXkjqHp8zRa7O7cyCg6BgTuSkzpPbACyihx
	 XXk4SCwOmdzMsHCnwSHfCQm5sY2LHh0yustq5yYS+q4UxN4OQcQChQ7I3oJLvXAfs3g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=RWLdTy+o;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.1
Received: from PH8PR06CU001.outbound.protection.outlook.com (mail-westus3azon11012001.outbound.protection.outlook.com [40.107.209.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58596606A335;
	Tue,  8 Dec 2026 13:53:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58596606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=RWLdTy+o
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NxxG9TtgDt8XZ7fRfczO+ZjJ88gzhHetXR+3JMA7ngEtMDg/0q7VrSB7iFC/YkPO2v3R5A6KAkWrLo8gxl0RL53QjiFKFxgTP7217jhWaix7zuzNhRGGkJu1kieTzw6IhYV3xF8FOV32/05RW3O2206cvxuA1m83hMjSsg1gNXOiKyYjRhD2HcwV/vQchMnjskCllrQWAiNfmXNZv5pqpT7+neckdJrG4WlRSJ2E2bNXVJssxHNdG2BbVokIIsORIRxAZ6HJbs3VyyFYqcElsUpceMtJ3Ng0YEfwUSO7Hsp4NVuazwtqOU1kN6pN2IPt3MsR63NMbFnN/4/6krLkow==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=uwEqBTZsjiQBI0UoT0W0wahvUCZKwNTsfhlwncmoQHk=;
 b=dt1X0FR/77Mot2VnJssdNCRzNLaGExsRA9fYY2+vupUI44TmmB9J7Xzp58Ejwks+eWa48H/h2ZuEuG0X3a6kxm1QNC5qwvizk2HM/pxOZLWyjJij5UBsqq3w1tzcsP847q++Y9fru1vK4s3X7sQ7NssWIA9ydXcP+NnYSMxP8BOuyTv3gvwSv4g+bsQP8A7mD8PxRfHXJ8OYCTIe7tgkP4MqQ9Njzyy6G0bNcfKFDp6/uuNEF6snECBIZm7/Gyke+1AFvzoEcq6xL9537O8jfYyQcVyC/HivfxQVbAuj/117PQJU1YjN9AHRHJ/2ZtqE2KSK2jKNVg9IDD2LHu3o7A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=uwEqBTZsjiQBI0UoT0W0wahvUCZKwNTsfhlwncmoQHk=;
 b=RWLdTy+opToVk5DDwiMOUC30MTnVKvPHod5rgxQT2gIO77ODFhWztFCRuf7lHT8VHGa/mnk1Uw4IzPgi3MlqD63vZzu+zLfAhZalzeiW+nIG4W9pgsAuKp5Wee9zLqpaETgSO/mkjDgojte7xINKu86arn80T8u1aLOoAfWMbVZdC7kZfzlEgSpHHzFZFiMGYzUuOAz8NXYQDw4Vsr45MKGctcWX8OxK7mT5KxoHfeiElO5FAVOU+q4mtLVmBmsQDxyJBfzVy7Zt12d7COrDpPRNnX3d/NrJRIG6i229jXqpYPhwTSPhg8g/viePx98pZrk7wcZ1jEd7wpL40mGEgQ==
Received: from BY5PR20CA0019.namprd20.prod.outlook.com (2603:10b6:a03:1f4::44)
 by DM4PR12MB5843.namprd12.prod.outlook.com (2603:10b6:8:66::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Tue, 8 Dec
 2026 13:53:38 +0000
Received: from SJ1PEPF00002323.namprd03.prod.outlook.com
 (2603:10b6:a03:1f4:cafe::78) by BY5PR20CA0019.outlook.office365.com
 (2603:10b6:a03:1f4::44) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Tue, 8
 Dec 2026 13:53:38 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 SJ1PEPF00002323.mail.protection.outlook.com (10.167.242.85) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Tue, 8 Dec 2026 13:53:38 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 8 Dec
 2026 05:53:15 -0800
Received: from [127.0.1.1] (10.126.231.37) by rnnvmail201.nvidia.com
 (10.129.68.8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 8 Dec
 2026 05:53:12 -0800
From: Jon Hunter <jonathanh@nvidia.com>
Date: Tue, 8 Dec 2026 13:52:40 +0000
Subject: [PATCH v3 05/11] usb: xhci: tegra: Add support for Tegra238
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
Message-ID: <20261208-tegra-usb-v3-5-64bea49895d1@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: SJ1PEPF00002323:EE_|DM4PR12MB5843:EE_
X-MS-Office365-Filtering-Correlation-Id: 76c7f79d-dbf9-4731-84d1-08df5532a962
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|1800799024|23010399003|376014|7416014|82310400026|18002099003|22082099003|10067099003|56012099006|261026121527099003|261021123027099003|261026140227099003|261022105027099003|261102123227099003|261021121427099003|261028144727099003|261022075727099003|261009223027099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info:
	cvMvTrc4Ycif78CA6vhp7e3w77gUs3y6xIpnwyCFB3fCFdaHI91k2ib2GcvkXOcbDuvdzjkC0X4fXwlBZ8/9eio/5ORYfgJtG4K387r/Nnanhrb0RhX3NJqswSRohtjj6NZRoJzMUdQCAGrveuEQunZxjdzl/oEiMt9YWZJKvU2Vleysyv084HbKXoTGD3u1nqwnA4egQMrVSaz8rCjmrAI1nuKBu7gDrcpavVtAgETOTuHVlUomRZGf5aRygCjcScTrLNxq/isnBRCPNybyj4e2LkshLk27w+lK+Ma4ZiUHlIRi2tpz9gFdM9EatN128/rVezGzUnizyLKFd4pexVnLz609sy9uvLSLfE7fp/CAdDuo6IZXKaiAnT6cbq9lbG6/F61KqmrT+AO+Te5f7HKLr4Y/NCxUtTOp1PLYWhywUjhjqOiKbjWxg4GfapMSZsc8qVW4Wtw/15eRaVairRaA8eu7OYx9y+BK8uAg7r7GBUhSLujeoe89xRIrto7G/t6HiedjmhcFJVeFwU5odquJWQmQpFjwyL6LjGDWTUZ3wG7GDZ0yj8pBV8jaaAjXnofFG0cjDowogNOmKETVzpn5iQn8TLsFEK/hdyREWpeSRCAUuUfkZI/RZHMKfrPAf7mDICfP15t5s2e9R9rAyqzoaeJWkZI+KAH7RdgJ0O0j83ulpusum1h0WKY6/UKO2EmNl1xti9dWqpZicdl6Zg==
X-Forefront-Antispam-Report:
	CIP:216.228.117.160;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge1.nvidia.com;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(23010399003)(376014)(7416014)(82310400026)(18002099003)(22082099003)(10067099003)(56012099006)(261026121527099003)(261021123027099003)(261026140227099003)(261022105027099003)(261102123227099003)(261021121427099003)(261028144727099003)(261022075727099003)(261009223027099003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	lXZ82FMN84Bdi1NC/B0u1ppVU1fpF+e6fOZSoSo3zHpJMpIPt4xOqgG5L91zyLmv7x/Mdyfvhgir6OBPgbGjPOdmV4fLHudo6SDAyTEvamnQYCYD/h6Efwda+Wwjw4WNxCDUet+Txfp4oEJeW85z2F+bweDyHc2Tecgjn923ZeR5L5EvlUmFlRHRjWk/OeC0nKymUszjTI4HfiiSQ5TqdqisKGdpGJwz/m3yqyOEi/D7+VHwrngmc6i6sYFISpywzpd6UqZqXduDQxmrPEnSgWCVPcfDeJW4kWGDr9nJ5uEUQeHdikCZjHYt7Bt4Bm8nrA7Mbo9ltm7jZ8l/lK0iUdx2tooQEUWLL4KjrnrgECX71rMZQg/QM0xG8ZphHkAhVMwux+KfmDtpPDlCPQaXDGeoYA6vlRsu4mnWRHHJ/BLpkYOm8ugR8qv5gO6ow98D
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 13:53:38.8093
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 76c7f79d-dbf9-4731-84d1-08df5532a962
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.160];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	SJ1PEPF00002323.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB5843

Add XHCI support for the Tegra238 SoC which is similar to the Tegra234
XHCI but only supports 3 USB2 and 3 USB3 ports compared to the 4 USB2
and 4 USB3 ports on Tegra234.

Unlike other Tegra devices, Tegra238 does not have powergates for the
USB host and Superspeed controllers and so for Tegra238 it is only
necessary to manage the resets for these controllers. Add a
'has_powergates' variable to the SoC data to indicate if the Tegra
device supports powergates for the USB host and Superspeed devices.
For Tegra238 the driver uses devm_reset_control_get_shared() to
obtain the 'xusb_ss' reset because it is shared with the Tegra XUDC
driver.

Handle host and superspeed resets independently. During deactivation,
attempt both assertions without rollback so a host reset failure does
not retain the shared superspeed reset vote. During activation, deassert
host before superspeed and unwind failed deassertions to keep the shared
reset count balanced. A 'ss_reset_deasserted' flag has been added to
ensure that the superspeed shared reset is only asserted on driver
removal if it has been previously deasserted.

Finally, rename the functions tegra_xusb_powergate_partitions and
tegra_xusb_unpowergate_partitions as tegra_xusb_deactivate and
tegra_xusb_activate because now these only handle the resets for
Tegra238.

Signed-off-by: Jon Hunter <jonathanh@nvidia.com>
---
 drivers/usb/host/xhci-tegra.c | 140 +++++++++++++++++++++++++++++++++++-------
 1 file changed, 118 insertions(+), 22 deletions(-)

diff --git a/drivers/usb/host/xhci-tegra.c b/drivers/usb/host/xhci-tegra.c
index aec928550750f17cccf0ed1745c278bd7638ff5d..78410d15310d326fdb5b4667520b78b94c4b59f4 100644
--- a/drivers/usb/host/xhci-tegra.c
+++ b/drivers/usb/host/xhci-tegra.c
@@ -252,6 +252,7 @@ struct tegra_xusb_soc {
 
 	bool has_bar2;
 	bool enable_firmware_messages;
+	bool has_powergates;
 };
 
 struct tegra_xusb_context {
@@ -294,6 +295,7 @@ struct tegra_xusb {
 
 	struct reset_control *host_rst;
 	struct reset_control *ss_rst;
+	bool ss_reset_deasserted;
 
 	struct tegra_pmc *pmc;
 	struct device *genpd_dev_host;
@@ -1173,7 +1175,7 @@ static int tegra_xusb_powerdomain_init(struct device *dev,
 	return 0;
 }
 
-static int tegra_xusb_unpowergate_partitions(struct tegra_xusb *tegra)
+static int tegra_xusb_activate(struct tegra_xusb *tegra)
 {
 	struct device *dev = tegra->dev;
 	int rc;
@@ -1191,7 +1193,7 @@ static int tegra_xusb_unpowergate_partitions(struct tegra_xusb *tegra)
 			pm_runtime_put_sync(tegra->genpd_dev_ss);
 			return rc;
 		}
-	} else {
+	} else if (tegra->soc->has_powergates) {
 		rc = tegra_pmc_powergate_sequence_power_up(tegra->pmc,
 							   TEGRA_POWERGATE_XUSBA,
 							   tegra->ss_clk,
@@ -1211,15 +1213,35 @@ static int tegra_xusb_unpowergate_partitions(struct tegra_xusb *tegra)
 						      TEGRA_POWERGATE_XUSBA);
 			return rc;
 		}
+	} else {
+		rc = reset_control_deassert(tegra->host_rst);
+		if (rc < 0) {
+			dev_err(dev, "failed to deassert host reset: %d\n", rc);
+			goto assert_host;
+		}
+
+		rc = reset_control_deassert(tegra->ss_rst);
+		if (rc < 0) {
+			dev_err(dev, "failed to deassert SS reset: %d\n", rc);
+			goto assert_ss;
+		}
+
+		tegra->ss_reset_deasserted = true;
 	}
 
 	return 0;
+
+assert_ss:
+	reset_control_assert(tegra->ss_rst);
+assert_host:
+	reset_control_assert(tegra->host_rst);
+	return rc;
 }
 
-static int tegra_xusb_powergate_partitions(struct tegra_xusb *tegra)
+static int tegra_xusb_deactivate(struct tegra_xusb *tegra)
 {
 	struct device *dev = tegra->dev;
-	int rc;
+	int rc, err;
 
 	if (tegra->use_genpd) {
 		rc = pm_runtime_put_sync(tegra->genpd_dev_host);
@@ -1234,7 +1256,7 @@ static int tegra_xusb_powergate_partitions(struct tegra_xusb *tegra)
 			pm_runtime_get_sync(tegra->genpd_dev_host);
 			return rc;
 		}
-	} else {
+	} else if (tegra->soc->has_powergates) {
 		rc = tegra_pmc_powergate_power_off(tegra->pmc,
 						   TEGRA_POWERGATE_XUSBC);
 		if (rc < 0) {
@@ -1252,6 +1274,28 @@ static int tegra_xusb_powergate_partitions(struct tegra_xusb *tegra)
 							      tegra->host_rst);
 			return rc;
 		}
+	} else {
+		rc = reset_control_assert(tegra->host_rst);
+		if (rc < 0)
+			dev_err(dev, "failed to assert host reset: %d\n", rc);
+
+		if (tegra->ss_reset_deasserted) {
+			tegra->ss_reset_deasserted = false;
+
+			/*
+			 * Release the shared SS reset vote even if the host
+			 * reset fails, otherwise the next activation adds an
+			 * unbalanced deassert vote.
+			 */
+			err = reset_control_assert(tegra->ss_rst);
+			if (err < 0) {
+				dev_err(dev, "failed to assert SS reset: %d\n",
+					err);
+				return err;
+			}
+		}
+
+		return rc;
 	}
 
 	return 0;
@@ -1744,28 +1788,39 @@ static int tegra_xusb_probe(struct platform_device *pdev)
 	}
 
 	if (!of_property_present(pdev->dev.of_node, "power-domains")) {
-		tegra->host_rst = devm_reset_control_get(&pdev->dev,
-							 "xusb_host");
+		struct device_node *node = pdev->dev.of_node;
+		const char *host_name, *ss_name;
+
+		host_name = of_property_match_string(node, "reset-names", "host") >= 0 ?
+			    "host" : "xusb_host";
+		ss_name = of_property_match_string(node, "reset-names", "ss") >= 0 ?
+			  "ss" : "xusb_ss";
+
+		tegra->host_rst = devm_reset_control_get(&pdev->dev, host_name);
 		if (IS_ERR(tegra->host_rst)) {
 			err = PTR_ERR(tegra->host_rst);
 			dev_err(&pdev->dev,
-				"failed to get xusb_host reset: %d\n", err);
+				"failed to get host reset: %d\n", err);
 			goto put_padctl;
 		}
 
-		tegra->ss_rst = devm_reset_control_get(&pdev->dev, "xusb_ss");
+		if (tegra->soc->has_powergates)
+			tegra->ss_rst = devm_reset_control_get(&pdev->dev, ss_name);
+		else
+			tegra->ss_rst = devm_reset_control_get_shared(&pdev->dev, ss_name);
 		if (IS_ERR(tegra->ss_rst)) {
 			err = PTR_ERR(tegra->ss_rst);
-			dev_err(&pdev->dev, "failed to get xusb_ss reset: %d\n",
-				err);
+			dev_err(&pdev->dev, "failed to get SS reset: %d\n", err);
 			goto put_padctl;
 		}
 
-		tegra->pmc = devm_tegra_pmc_get(&pdev->dev);
-		if (IS_ERR(tegra->pmc)) {
-			err = dev_err_probe(&pdev->dev, PTR_ERR(tegra->pmc),
-					    "failed to get PMC\n");
-			goto put_padctl;
+		if (tegra->soc->has_powergates) {
+			tegra->pmc = devm_tegra_pmc_get(&pdev->dev);
+			if (IS_ERR(tegra->pmc)) {
+				err = dev_err_probe(&pdev->dev, PTR_ERR(tegra->pmc),
+						    "failed to get PMC\n");
+				goto put_padctl;
+			}
 		}
 	} else {
 		err = tegra_xusb_powerdomain_init(&pdev->dev, tegra);
@@ -1879,7 +1934,7 @@ static int tegra_xusb_probe(struct platform_device *pdev)
 		}
 	}
 
-	err = tegra_xusb_unpowergate_partitions(tegra);
+	err = tegra_xusb_activate(tegra);
 	if (err)
 		goto free_firmware;
 
@@ -1971,7 +2026,7 @@ static int tegra_xusb_probe(struct platform_device *pdev)
 remove_usb2:
 	usb_remove_hcd(tegra->hcd);
 powergate:
-	tegra_xusb_powergate_partitions(tegra);
+	tegra_xusb_deactivate(tegra);
 free_firmware:
 	dma_free_coherent(&pdev->dev, tegra->fw.size, tegra->fw.virt,
 			  tegra->fw.phys);
@@ -1993,7 +2048,7 @@ static int tegra_xusb_probe(struct platform_device *pdev)
 
 static void tegra_xusb_disable(struct tegra_xusb *tegra)
 {
-	tegra_xusb_powergate_partitions(tegra);
+	tegra_xusb_deactivate(tegra);
 	tegra_xusb_powerdomain_remove(tegra->dev, tegra);
 	tegra_xusb_phy_disable(tegra);
 	tegra_xusb_clk_disable(tegra);
@@ -2281,7 +2336,7 @@ static int tegra_xusb_enter_elpg(struct tegra_xusb *tegra, bool is_auto_resume)
 	if (wakeup)
 		tegra_xhci_enable_phy_sleepwalk_wake(tegra);
 
-	tegra_xusb_powergate_partitions(tegra);
+	tegra_xusb_deactivate(tegra);
 
 	for (i = 0; i < tegra->num_phys; i++) {
 		if (!tegra->phys[i])
@@ -2327,7 +2382,7 @@ static int tegra_xusb_exit_elpg(struct tegra_xusb *tegra, bool is_auto_resume)
 		goto out;
 	}
 
-	err = tegra_xusb_unpowergate_partitions(tegra);
+	err = tegra_xusb_activate(tegra);
 	if (err)
 		goto disable_clks;
 
@@ -2385,7 +2440,8 @@ static int tegra_xusb_exit_elpg(struct tegra_xusb *tegra, bool is_auto_resume)
 		if (!wakeup)
 			phy_exit(tegra->phys[i]);
 	}
-	tegra_xusb_powergate_partitions(tegra);
+
+	tegra_xusb_deactivate(tegra);
 disable_clks:
 	tegra_xusb_clk_disable(tegra);
 out:
@@ -2592,6 +2648,7 @@ static const struct tegra_xusb_soc tegra124_soc = {
 		.smi_intr = XUSB_CFG_ARU_SMI_INTR,
 	},
 	.enable_firmware_messages = true,
+	.has_powergates = true,
 };
 #if IS_ENABLED(CONFIG_ARCH_TEGRA_124_SOC) || IS_ENABLED(CONFIG_ARCH_TEGRA_132_SOC)
 MODULE_FIRMWARE("nvidia/tegra124/xusb.bin");
@@ -2634,6 +2691,7 @@ static const struct tegra_xusb_soc tegra210_soc = {
 		.smi_intr = XUSB_CFG_ARU_SMI_INTR,
 	},
 	.enable_firmware_messages = true,
+	.has_powergates = true,
 };
 #if IS_ENABLED(CONFIG_ARCH_TEGRA_210_SOC)
 MODULE_FIRMWARE("nvidia/tegra210/xusb.bin");
@@ -2684,6 +2742,7 @@ static const struct tegra_xusb_soc tegra186_soc = {
 	},
 	.lpm_support = true,
 	.enable_firmware_messages = true,
+	.has_powergates = true,
 };
 
 static const char * const tegra194_supply_names[] = {
@@ -2719,6 +2778,7 @@ static const struct tegra_xusb_soc tegra194_soc = {
 	},
 	.lpm_support = true,
 	.enable_firmware_messages = true,
+	.has_powergates = true,
 };
 #if IS_ENABLED(CONFIG_ARCH_TEGRA_194_SOC)
 MODULE_FIRMWARE("nvidia/tegra194/xusb.bin");
@@ -2757,6 +2817,40 @@ static const struct tegra_xusb_soc tegra234_soc = {
 	.lpm_support = true,
 	.has_bar2 = true,
 	.enable_firmware_messages = true,
+	.has_powergates = true,
+};
+
+static const struct tegra_xusb_phy_type tegra238_phy_types[] = {
+	{ .name = "usb3", .num = 3, },
+	{ .name = "usb2", .num = 3, },
+};
+
+static const struct tegra_xusb_soc tegra238_soc = {
+	.supply_names = tegra194_supply_names,
+	.num_supplies = ARRAY_SIZE(tegra194_supply_names),
+	.phy_types = tegra238_phy_types,
+	.num_types = ARRAY_SIZE(tegra238_phy_types),
+	.max_num_wakes = 6,
+	.context = &tegra186_xusb_context,
+	.ports = {
+		.usb3 = { .offset = 0, .count = 3, },
+		.usb2 = { .offset = 3, .count = 3, },
+	},
+	.scale_ss_clock = false,
+	.has_ipfs = false,
+	.otg_reset_sspi = false,
+	.ops = &tegra234_ops,
+	.mbox = {
+		.cmd = XUSB_BAR2_ARU_MBOX_CMD,
+		.data_in = XUSB_BAR2_ARU_MBOX_DATA_IN,
+		.data_out = XUSB_BAR2_ARU_MBOX_DATA_OUT,
+		.owner = XUSB_BAR2_ARU_MBOX_OWNER,
+		.smi_intr = XUSB_BAR2_ARU_SMI_INTR,
+	},
+	.lpm_support = true,
+	.has_bar2 = true,
+	.enable_firmware_messages = true,
+	.has_powergates = false,
 };
 
 static const struct tegra_xusb_soc tegra264_soc = {
@@ -2784,6 +2878,7 @@ static const struct tegra_xusb_soc tegra264_soc = {
 	.lpm_support = true,
 	.has_bar2 = true,
 	.enable_firmware_messages = false,
+	.has_powergates = true,
 };
 
 static const struct of_device_id tegra_xusb_of_match[] = {
@@ -2792,6 +2887,7 @@ static const struct of_device_id tegra_xusb_of_match[] = {
 	{ .compatible = "nvidia,tegra186-xusb", .data = &tegra186_soc },
 	{ .compatible = "nvidia,tegra194-xusb", .data = &tegra194_soc },
 	{ .compatible = "nvidia,tegra234-xusb", .data = &tegra234_soc },
+	{ .compatible = "nvidia,tegra238-xusb", .data = &tegra238_soc },
 	{ .compatible = "nvidia,tegra264-xusb", .data = &tegra264_soc },
 	{ },
 };

-- 
2.43.0

