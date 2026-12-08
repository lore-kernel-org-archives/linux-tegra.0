Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.66
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796738036;
	b=H8Hwr/g4noLVPNhMraN37vtPldFyOE880Y6oeyVaFhPvvYS5zJCPEbU8LZmqsiwsU/2K
	 MUkiOaiYZ6Iq4QN2WzgIu+ZuXg2oebiPivaEzKlAR17cvOXVqcv4r1kvqq3Uk8rEChSmZ
	 w/7+KwubnaXT7BpGzkv+YQq/ehzgf/hStWUr5J2OwXittvrLqXhgrukjaHdDiJGuW3mE8
	 2OPnYlySpJ6xVpe4A5xaGxbBJHD8Y7MfYwNQLFbAv8ONBcrS3mYUT5psY1sBXRObiwmT8
	 f+2Ixz9bfctWEQx8F7uPoBWZTzhO1Fk4Oz/QTNbxNkXJSBrBEiSvODzTyS+DPKrDr4Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796738036;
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
	bh=GFH2ikErp7ZOXh6peep0HDsORDv/gX5mPxhgSSucy38=;
	b=gp1s/b8rRUI7zahxH7+xXN0hssEcgvcz3nRetUGqdjiaToR0wxaqNYzToJtY49sGUkRs
	 33VvoGExHJQu6/KBOsBbMqlCEzRhqhke/iGgLWIXgYKhe6MaT5wtPFxeq4ExijQ+mkVLJ
	 Prwpd81xn0UQnxz3wetr2iFA0oPRwsOWo8WC5lIkOS0az3w1189/bTH3D0i1tgwNJrzCf
	 cuN6a6qEEbaRX68+QPA5hJ6+sh1jhPL8/rgnlURazjSNu340HDjwGkz2VpfkrpHrITeoR
	 qLpRLshW8gHl4YrK2lDaPBJen+nzH1VPtH/31KlCt1l5HoT+m9iQYair2jKY8ECYP1g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=jBYidZZN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.66
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11010066.outbound.protection.outlook.com [52.101.56.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E83E606A33F;
	Tue,  8 Dec 2026 13:53:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E83E606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=jBYidZZN
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=pdblfvJiRWZMznZso9xkglVG0nIqz98UYNDffS5REOaRCdO+8BYDBhdDVGqF6KzPROzc2aDfn0zswN8s/GT4UPq/IKhhL6ZvAIz/rwB2XBLL59mZQ9hiYLbamsrYEBaz0/ov67NmZKadx2FzbLTfuDd7GVSRWvGqLrtOrpkL9l0CZEgVEFQNpaefVHDchubc0vuySb9suo1XP0UTNI2oFlsC/7+nB3pMd+egi8NaYkAuZI3E4C+HRBIevK92jblSNWCzKq0JgOnDi6Vwdlt4iQVPRHn2e48W0ezVlbzebzBoVGSJEQflwbxRrlpn5PRN3umHSdDa4lUieZPmZ9QdoQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=GFH2ikErp7ZOXh6peep0HDsORDv/gX5mPxhgSSucy38=;
 b=Y1kOsdDOsYUya8oNxVBRpfzSM7Mx5ymJz6rwlcWR3Z2Bm872Om5BCqZKV4DXy+jDGx48rhpzq9Dd2cVOAB14nvJld8gnCLm7UWPXFeVnRj+2LGJCVWmAfAjB+MZY0QIZrzNbl8SFyVWmGtxsipoE1jApdixhdpVKH9Tx7PfBVMk1FhCzQukRTtyBGaIVKFg58yhavFbusLmcI+Ah5n2NkYgrc9vHu2FQiIm1w02vj3OBTaL+oHmv836nTraUpy4mYLalcaRD9LfJVuzAyOKfwnkTMMk/0rIFt8T/J2vWX1ZfM+pfv2ru8oLifjT1XOeW6FaSgk8PKfFfAexL8dEZdA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=GFH2ikErp7ZOXh6peep0HDsORDv/gX5mPxhgSSucy38=;
 b=jBYidZZNZjPTSHy7N40/kRbLKcAMsncJF6kedVRdORIfzaTYsBad8qNWCNC4MqEjcclDdXpsIc/uy4Lg+/U3gPf9bPm7/XTgVqPIodNsvw7Bjkmp8Y1sKoJM2nTf0TSxL1iwYixVYVh64O2Oq/FTwyssX4hrriF3fAAgqfBcrXTqYen2A1AtFnEKYrIuzf5qUjPbmhF3BFpdTFLjMSGx13jTOBAigB6EoSlc1/3nbtFRiKQ8r24/RdS+ScLh4R+mI+TS7/1PACFVokViBbz4KipF6foI2sf61E/jGRbFEhc4uP/o58ZIT/N4P02L/4OH609lucA1X+viwzb7tLQfEQ==
Received: from MW4PR04CA0129.namprd04.prod.outlook.com (2603:10b6:303:84::14)
 by DS0PR12MB7680.namprd12.prod.outlook.com (2603:10b6:8:11c::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 13:53:48 +0000
Received: from SJ5PEPF000001D0.namprd05.prod.outlook.com
 (2603:10b6:303:84:cafe::65) by MW4PR04CA0129.outlook.office365.com
 (2603:10b6:303:84::14) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Tue, 8
 Dec 2026 13:53:48 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 SJ5PEPF000001D0.mail.protection.outlook.com (10.167.242.52) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Tue, 8 Dec 2026 13:53:48 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 8 Dec
 2026 05:53:26 -0800
Received: from [127.0.1.1] (10.126.231.37) by rnnvmail201.nvidia.com
 (10.129.68.8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 8 Dec
 2026 05:53:22 -0800
From: Jon Hunter <jonathanh@nvidia.com>
Date: Tue, 8 Dec 2026 13:52:43 +0000
Subject: [PATCH v3 08/11] usb: gadget: tegra-xudc: Add support for Tegra238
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
Message-ID: <20261208-tegra-usb-v3-8-64bea49895d1@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: SJ5PEPF000001D0:EE_|DS0PR12MB7680:EE_
X-MS-Office365-Filtering-Correlation-Id: 4ceecc3f-e33f-4144-fa60-08df5532af23
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|82310400026|23010399003|1800799024|36860700016|11063799006|261009223027099003|18002099003|22082099003|261028144727099003|10067099003|56012099006|261021121427099003|261102123227099003|261026140227099003|261026121527099003|261021123027099003|261022075727099003|261022105027099003;
X-Microsoft-Antispam-Message-Info:
	LktyqO5wcmLBx8Gl1TN4X5GI45b9ygqXPiMq8Nz5v8lPZZN4oUDM7fZrSziD1+EA78I22loJ+c5QgQd1jHuQGPaFT9QxlvLr8IfBb55GEblNqMPeo9I6JNc57124RoRnoVkebyz2sp7yKT600eWJPEzAUW7e6I9t8nrX1pbMb0MkoLrWewVebyp4MUOiWCkmQs0DWKalwjSVqp4T5KCHZywiLDgE5/Av4ZSx5wQRJ7FKJ9WF31Oa0Cky03mWGT1tNQgQRDbeYF0BRv6sownSihoxyuZ4zquC+JseQLSCtcAQsmmzfqWhUKQqmiTwWCxC/Jrj4DvHUDipfofxD/iMuo8mHyE0d2wQ63OqSmd5j0leHHZeuKqJ7GbR+D3irqRQ7az02f3Ze8FQ249cNNcTSYW9D8T7KRiaRAtAgG8jU2kIJuYEfvSV0geJquTAn0pwP5PFmqWYOSf+1o5HYLwTUyg2ED4HbonXwGGDhwMbU8uLaNe5B0GEQ3ftUEnLRdTGRjXrc42XwByhfr+U1ocSxK86guD92kC6Vom4rMHT/COkxRi0YADAdzg2dI4MyyPdPR6IhUocgBjezzVceDCA77+MO5T1llReCGlh1NgucAePnZ4UJwzzxK6buO/0EEqtHMNmf03PQlT59jMptH2IwvjSPaspBsekLdQ5zHX74uPYj6HRyUjGMe0iehTftaYpmzxLQ5xFfARlnQqbGIJAPA==
X-Forefront-Antispam-Report:
	CIP:216.228.117.161;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge2.nvidia.com;CAT:NONE;SFS:(13230040)(376014)(7416014)(82310400026)(23010399003)(1800799024)(36860700016)(11063799006)(261009223027099003)(18002099003)(22082099003)(261028144727099003)(10067099003)(56012099006)(261021121427099003)(261102123227099003)(261026140227099003)(261026121527099003)(261021123027099003)(261022075727099003)(261022105027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	0m/JpzRc8pzCtZvfvr3m8dUJGCH2XzxEQJJJRO57i0rTpODhaSYkNCW1RuTWzSB57/s4t24r2RR6LwRNxeiK141OhKL3gPxZnnrr2w243lIFCWWm7rKNqYGek3S7poadnVKpDrClPvRdcJ84xriyAOQuCz9w35z9+D8htWEkB8BxPOyafb20JLD6tb1rnoZ7dOiRLNkKGFVnXjhsLVLFV9v+K97R0xbObA20osBUu3/9YZimLBNilC1FYuE6Lxdkf3Ih22xnzYfOHAB7kEcK/BEF3L3yWTKhhVLLHpIaCJWvP4/mHLwN1iZzTiUSLFg2GRs0zQRr/hxNlyvLc/v/InY2eRn9SI3hyDarmza1t1m9Xlu5uJA+8nvYE2xbDSqHTvye7mXctFHfnDTEF747IB7ttTlo9HTjQtxpyFvI8To8HIIAb99+Y6jGKFO53Uwl
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 13:53:48.4719
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 4ceecc3f-e33f-4144-fa60-08df5532af23
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.161];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	SJ5PEPF000001D0.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB7680

Add XUDC support for the Tegra238 SoC which is similar to Tegra234 XUDC
but only supports 3 PHYs compared to the 4 PHYs on the Tegra234.

Unlike other Tegra devices, Tegra238 does not have powergates for the
USB device and Superspeed controllers, so it only needs reset management
for these controllers. Add a 'has_powergates' variable to the SoC data
to select between power domains and reset controls. Acquire xusb_dev
exclusively and xusb_ss shared because the latter is also used by the
host controller.

Handle the resets independently. During suspend and removal, assert DEV
before SS and attempt both assertions without rollback. Always release
the shared SS vote even if DEV assertion fails, so subsequent activation
does not accumulate unmatched deassert votes. Log assertion failures and
retain best-effort teardown behavior.

During activation, deassert DEV before SS and unwind failed deassertions.
Shared reset deassertion increments its count even on provider failure,
so balance a failed SS deassertion before reasserting DEV and disabling
clocks and regulators. A 'ss_reset_deasserted' flag has been added to
ensure that the superspeed shared reset is only asserted on driver
removal if it has been previously deasserted.

Rename tegra_xudc_powergate and tegra_xudc_unpowergate to
tegra_xudc_deactivate and tegra_xudc_activate because Tegra238 does not
use powergates.

Signed-off-by: Jon Hunter <jonathanh@nvidia.com>
---
 drivers/usb/gadget/udc/tegra-xudc.c | 127 +++++++++++++++++++++++++++++++-----
 1 file changed, 112 insertions(+), 15 deletions(-)

diff --git a/drivers/usb/gadget/udc/tegra-xudc.c b/drivers/usb/gadget/udc/tegra-xudc.c
index 475020f850e2d866a866dde4a1dc7b7d323750f6..dd196c20a8d1a160980f10a0714d84f68a45ef07 100644
--- a/drivers/usb/gadget/udc/tegra-xudc.c
+++ b/drivers/usb/gadget/udc/tegra-xudc.c
@@ -501,6 +501,10 @@ struct tegra_xudc {
 
 	struct clk_bulk_data *clks;
 
+	struct reset_control *dev_rst;
+	struct reset_control *ss_rst;
+	bool ss_reset_deasserted;
+
 	bool device_mode;
 	bool current_device_mode;
 	struct work_struct usb_role_sw_work;
@@ -556,6 +560,7 @@ struct tegra_xudc_soc {
 	bool port_reset_quirk;
 	bool port_speed_quirk;
 	bool has_ipfs;
+	bool has_powergates;
 };
 
 static inline u32 fpci_readl(struct tegra_xudc *xudc, unsigned int offset)
@@ -3670,6 +3675,7 @@ static struct tegra_xudc_soc tegra210_xudc_soc_data = {
 	.port_reset_quirk = true,
 	.port_speed_quirk = false,
 	.has_ipfs = true,
+	.has_powergates = true,
 };
 
 static struct tegra_xudc_soc tegra186_xudc_soc_data = {
@@ -3684,6 +3690,7 @@ static struct tegra_xudc_soc tegra186_xudc_soc_data = {
 	.port_reset_quirk = false,
 	.port_speed_quirk = false,
 	.has_ipfs = false,
+	.has_powergates = true,
 };
 
 static struct tegra_xudc_soc tegra194_xudc_soc_data = {
@@ -3698,6 +3705,7 @@ static struct tegra_xudc_soc tegra194_xudc_soc_data = {
 	.port_reset_quirk = false,
 	.port_speed_quirk = true,
 	.has_ipfs = false,
+	.has_powergates = true,
 };
 
 static struct tegra_xudc_soc tegra234_xudc_soc_data = {
@@ -3711,6 +3719,21 @@ static struct tegra_xudc_soc tegra234_xudc_soc_data = {
 	.pls_quirk = false,
 	.port_reset_quirk = false,
 	.has_ipfs = false,
+	.has_powergates = true,
+};
+
+static struct tegra_xudc_soc tegra238_xudc_soc_data = {
+	.clock_names = tegra186_xudc_clock_names,
+	.num_clks = ARRAY_SIZE(tegra186_xudc_clock_names),
+	.num_phys = 3,
+	.u1_enable = true,
+	.u2_enable = true,
+	.lpm_enable = true,
+	.invalid_seq_num = false,
+	.pls_quirk = false,
+	.port_reset_quirk = false,
+	.has_ipfs = false,
+	.has_powergates = false,
 };
 
 static const struct of_device_id tegra_xudc_of_match[] = {
@@ -3730,6 +3753,10 @@ static const struct of_device_id tegra_xudc_of_match[] = {
 		.compatible = "nvidia,tegra234-xudc",
 		.data = &tegra234_xudc_soc_data
 	},
+	{
+		.compatible = "nvidia,tegra238-xudc",
+		.data = &tegra238_xudc_soc_data
+	},
 	{ }
 };
 MODULE_DEVICE_TABLE(of, tegra_xudc_of_match);
@@ -3870,9 +3897,25 @@ static int tegra_xudc_probe(struct platform_device *pdev)
 	if (err)
 		goto disable_regulator;
 
-	err = tegra_xudc_powerdomain_init(xudc);
-	if (err)
-		goto put_powerdomains;
+	if (xudc->soc->has_powergates) {
+		err = tegra_xudc_powerdomain_init(xudc);
+		if (err)
+			goto put_powerdomains;
+	} else {
+		xudc->dev_rst = devm_reset_control_get_exclusive(xudc->dev, "dev");
+		if (IS_ERR(xudc->dev_rst)) {
+			err = PTR_ERR(xudc->dev_rst);
+			dev_err(xudc->dev, "failed to get device reset: %d\n", err);
+			goto disable_regulator;
+		}
+
+		xudc->ss_rst = devm_reset_control_get_shared(xudc->dev, "ss");
+		if (IS_ERR(xudc->ss_rst)) {
+			err = PTR_ERR(xudc->ss_rst);
+			dev_err(xudc->dev, "failed to get SS reset: %d\n", err);
+			goto disable_regulator;
+		}
+	}
 
 	err = tegra_xudc_phy_init(xudc);
 	if (err)
@@ -3937,6 +3980,29 @@ static int tegra_xudc_probe(struct platform_device *pdev)
 	return err;
 }
 
+static void tegra_xudc_assert_resets(struct tegra_xudc *xudc)
+{
+	int err;
+
+	err = reset_control_assert(xudc->dev_rst);
+	if (err)
+		dev_err(xudc->dev, "failed to assert device reset: %d\n", err);
+
+	if (!xudc->ss_reset_deasserted)
+		return;
+
+	/* The shared reset count is decremented even if assertion fails. */
+	xudc->ss_reset_deasserted = false;
+
+	/*
+	 * Release the shared SS reset vote even if the device reset fails,
+	 * otherwise the next activation adds an unbalanced deassert vote.
+	 */
+	err = reset_control_assert(xudc->ss_rst);
+	if (err)
+		dev_err(xudc->dev, "failed to assert SS reset: %d\n", err);
+}
+
 static void tegra_xudc_remove(struct platform_device *pdev)
 {
 	struct tegra_xudc *xudc = platform_get_drvdata(pdev);
@@ -3959,7 +4025,10 @@ static void tegra_xudc_remove(struct platform_device *pdev)
 	tegra_xudc_free_eps(xudc);
 	tegra_xudc_free_event_ring(xudc);
 
-	tegra_xudc_powerdomain_remove(xudc);
+	if (xudc->soc->has_powergates)
+		tegra_xudc_powerdomain_remove(xudc);
+	else
+		tegra_xudc_assert_resets(xudc);
 
 	regulator_bulk_disable(xudc->soc->num_supplies, xudc->supplies);
 
@@ -3976,12 +4045,12 @@ static void tegra_xudc_remove(struct platform_device *pdev)
 	tegra_xusb_padctl_put(xudc->padctl);
 }
 
-static int __maybe_unused tegra_xudc_powergate(struct tegra_xudc *xudc)
+static int __maybe_unused tegra_xudc_deactivate(struct tegra_xudc *xudc)
 {
 	unsigned long flags;
 	u32 val;
 
-	dev_dbg(xudc->dev, "entering ELPG\n");
+	dev_dbg(xudc->dev, "entering %s\n", __func__);
 
 	spin_lock_irqsave(&xudc->lock, flags);
 
@@ -4000,16 +4069,19 @@ static int __maybe_unused tegra_xudc_powergate(struct tegra_xudc *xudc)
 
 	regulator_bulk_disable(xudc->soc->num_supplies, xudc->supplies);
 
-	dev_dbg(xudc->dev, "entering ELPG done\n");
+	if (!xudc->soc->has_powergates)
+		tegra_xudc_assert_resets(xudc);
+
+	dev_dbg(xudc->dev, "exiting %s\n", __func__);
 	return 0;
 }
 
-static int __maybe_unused tegra_xudc_unpowergate(struct tegra_xudc *xudc)
+static int __maybe_unused tegra_xudc_activate(struct tegra_xudc *xudc)
 {
 	unsigned long flags;
 	int err;
 
-	dev_dbg(xudc->dev, "exiting ELPG\n");
+	dev_dbg(xudc->dev, "entering %s\n", __func__);
 
 	err = regulator_bulk_enable(xudc->soc->num_supplies,
 			xudc->supplies);
@@ -4018,7 +4090,23 @@ static int __maybe_unused tegra_xudc_unpowergate(struct tegra_xudc *xudc)
 
 	err = clk_bulk_prepare_enable(xudc->soc->num_clks, xudc->clks);
 	if (err < 0)
-		return err;
+		goto err_clocks;
+
+	if (!xudc->soc->has_powergates) {
+		err = reset_control_deassert(xudc->dev_rst);
+		if (err) {
+			dev_err(xudc->dev, "failed to deassert device reset: %d\n", err);
+			goto assert_dev;
+		}
+
+		err = reset_control_deassert(xudc->ss_rst);
+		if (err) {
+			dev_err(xudc->dev, "failed to deassert SS reset: %d\n", err);
+			goto assert_ss;
+		}
+
+		xudc->ss_reset_deasserted = true;
+	}
 
 	tegra_xudc_fpci_ipfs_init(xudc);
 
@@ -4035,8 +4123,17 @@ static int __maybe_unused tegra_xudc_unpowergate(struct tegra_xudc *xudc)
 	xudc->powergated = false;
 	spin_unlock_irqrestore(&xudc->lock, flags);
 
-	dev_dbg(xudc->dev, "exiting ELPG done\n");
+	dev_dbg(xudc->dev, "exiting %s\n", __func__);
 	return 0;
+
+assert_ss:
+	reset_control_assert(xudc->ss_rst);
+assert_dev:
+	reset_control_assert(xudc->dev_rst);
+	clk_bulk_disable_unprepare(xudc->soc->num_clks, xudc->clks);
+err_clocks:
+	regulator_bulk_disable(xudc->soc->num_supplies, xudc->supplies);
+	return err;
 }
 
 static int __maybe_unused tegra_xudc_suspend(struct device *dev)
@@ -4053,7 +4150,7 @@ static int __maybe_unused tegra_xudc_suspend(struct device *dev)
 	if (!pm_runtime_status_suspended(dev)) {
 		/* Forcibly disconnect before powergating. */
 		tegra_xudc_device_mode_off(xudc);
-		tegra_xudc_powergate(xudc);
+		tegra_xudc_deactivate(xudc);
 	}
 
 	pm_runtime_disable(dev);
@@ -4068,7 +4165,7 @@ static int __maybe_unused tegra_xudc_resume(struct device *dev)
 	int err;
 
 	if (!pm_runtime_status_suspended(dev)) {
-		err = tegra_xudc_unpowergate(xudc);
+		err = tegra_xudc_activate(xudc);
 		if (err < 0)
 			return err;
 	}
@@ -4088,14 +4185,14 @@ static int __maybe_unused tegra_xudc_runtime_suspend(struct device *dev)
 {
 	struct tegra_xudc *xudc = dev_get_drvdata(dev);
 
-	return tegra_xudc_powergate(xudc);
+	return tegra_xudc_deactivate(xudc);
 }
 
 static int __maybe_unused tegra_xudc_runtime_resume(struct device *dev)
 {
 	struct tegra_xudc *xudc = dev_get_drvdata(dev);
 
-	return tegra_xudc_unpowergate(xudc);
+	return tegra_xudc_activate(xudc);
 }
 
 static const struct dev_pm_ops tegra_xudc_pm_ops = {

-- 
2.43.0

