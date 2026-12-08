Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.30
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796738008;
	b=G2xsaAVBgumR3EcZlQmkKBMtn9SL1QCHk+mCSYslRCqEGKSRj3umzpDpKaXNJWMMtJtl
	 ZH83IYJsJEdEFGqjJX6Me428OkYnwnMyUX3I8Ke9+YUMcyvUNqbK894aodOTmEjd6jkOk
	 XCh5AvGwcC4y2yyMaLhszEsUB3lVQq83vuvePUobIMxkWBylgzYxPfmDn/s3nT8kH5RQA
	 NqpplHAZCKhWf/utgOjU8RM6zoFXGhHU498oc/9kZMSSaHBgxidcLQWdff1hsHnAOeVVF
	 UCmZfnu28FxICkzwmaPHpDB62uZ3zxsVJDTFdhHIwfALGK6mMKNnCsMLXrNGgv97H8Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796738008;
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
	bh=gNq8e1XKruO1vg05/K+Ih4wd3CFzHIadYOQNwCNGE+M=;
	b=3n81/Eu/TyLtSNHXlQxce8XM8iopb4AlYPwhRFNDsLZhUggY+N5GrSZdlIOiXJYxdj+Q
	 yt+6lXyX3oi/s9eh23Y1Bo2mafKsSs0yUKa684ABRfOdoV6eEHpeBN0zhQwewH9PpFOWw
	 fwAzj7EABCiP2V8fQYYbqecLj2Iu8viqf6FpjidH2W3URBd9OehCAp7fqhQKFQCDiGU/L
	 LE/gnjJdnkdFPEbwkcG76L5sF+5cEQ7+P2z7uxBDueTYiTBWgivcB9ar14R9bh7bIDRaC
	 sfNmwNwXfAe2YkrCPIRiq48VLwRZtvMclZRnKZACg7uTL3d2yZPvEuH1ueDCW/b5enA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=tCPD5xJJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.30
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11010030.outbound.protection.outlook.com [52.101.56.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20006606A31D;
	Tue,  8 Dec 2026 13:53:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20006606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=tCPD5xJJ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FJP9IjZL96f+RLF+b9ej2DunuCIFeP3Q5z1bq6mm7crDA7zxYmXo0GL7Pec7iIfM4PzQwKlPUEuBPRX6jJEu6Kw76yrG4xU0b5FuTaT0SMkZcURZevYWkxtB5k+4KL7TXAWlHITF5WL876DdlOznN3+yeBqfU0iGZzCaOSZ+3xS+tEdr0d2moFQ0L0qJLSsl3Qox88E/xbXDuzrcPe06lJaFXl8uVXdqEanEIBpfmqDI5tRdTn2JlAGsaRRn/i4MD1Ta3V1zUeIFROaGORaOVykxS2JgDmkiqb68SYYtQS7lVWO4Vi5Kzjkp103n4yW+LaGRuUHh/kwgO1DpC6oPww==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=gNq8e1XKruO1vg05/K+Ih4wd3CFzHIadYOQNwCNGE+M=;
 b=uIzBtmYOjo2pwMR34uJMeL2RZymSxlJ2fjn3mw6nXC1THsdaAlDwg0b2ok4oKrRa6PU+DriHg1xvcVHSHMcnM0nb3m7871CFVqsxDN4tIMnqVxVHOgZqbPXEB0t3LA3jMdnsU3elAPEOuaPoIQV6lVACNqxTZ9umufUMlMyWwFf771aQ2g3NpoorNh2dPbBT/7ZaR4UZUBwpAixlIvIUjuCLUm5IhMtmJgWG01ZY3NnV+B3bnIIyKLl0fL/q2H41PlHfFkCh5UfRIzsf2dYPkxjLnxTxAhsNVHv94vG0N7yi1cViY6QVXfIlnKFGDlBo4NZG4/qJkrKxj6ttSBTtEw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=gNq8e1XKruO1vg05/K+Ih4wd3CFzHIadYOQNwCNGE+M=;
 b=tCPD5xJJOwjWSCbfBN8v6YHhqHyTmgar7Q0wCv9dPZlEW80HAWvYyNTA8qC2qwpoNz0SA9SwaZi9PwjGI8nWp5cmPulxh+V3ytG3Bmd1cbwpXtrI/vLvfWAHDJjK6UFo4mZCPWziw7/8zxeopzm+jOdNfMhvegPXlUaCtlBUQvHiuJ8nNC/ltT69QACfthneIeb47BWcWgxIYuDdXJSidCxmzQeMZnu0S9lFa5ox5QNphl/qiaeIlf+9uoo1b9RvHwz5XFroOIHTa/yA7PZF0/rQ0vUf5ROEEB+7vg3N3+6nQNfYUMqWfmpIWUCSciFWd5HOnMGtVALYFjbXv7mL7A==
Received: from SJ0PR03CA0231.namprd03.prod.outlook.com (2603:10b6:a03:39f::26)
 by IA1PR12MB8540.namprd12.prod.outlook.com (2603:10b6:208:454::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 13:53:22 +0000
Received: from SJ1PEPF00002327.namprd03.prod.outlook.com
 (2603:10b6:a03:39f:cafe::8a) by SJ0PR03CA0231.outlook.office365.com
 (2603:10b6:a03:39f::26) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Tue, 8
 Dec 2026 13:53:20 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 SJ1PEPF00002327.mail.protection.outlook.com (10.167.242.90) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Tue, 8 Dec 2026 13:53:20 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 8 Dec
 2026 05:53:02 -0800
Received: from [127.0.1.1] (10.126.231.37) by rnnvmail201.nvidia.com
 (10.129.68.8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 8 Dec
 2026 05:52:58 -0800
From: Jon Hunter <jonathanh@nvidia.com>
Date: Tue, 8 Dec 2026 13:52:36 +0000
Subject: [PATCH v3 01/11] dt-bindings: usb: tegra234-xusb: Add required
 properties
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
Message-ID: <20261208-tegra-usb-v3-1-64bea49895d1@nvidia.com>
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
	<jonathanh@nvidia.com>, Krzysztof Kozlowski
	<krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-ClientProxiedBy: rnnvmail203.nvidia.com (10.129.68.9) To
 rnnvmail201.nvidia.com (10.129.68.8)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ1PEPF00002327:EE_|IA1PR12MB8540:EE_
X-MS-Office365-Filtering-Correlation-Id: 5e83512d-2bbb-4005-1efb-08df55329e4b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|82310400026|36860700016|23010399003|1800799024|11063799006|261009223027099003|22082099003|18002099003|56012099006|261102123227099003|261022105027099003|261026140227099003|261021121427099003|261028144727099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	ovlBd9rMX9kvth9S2tGpNAY7TYVCtOjEEDaL543uVa4vSjfw+BMm4m2tmPLqcWcSKHIGcBfsnGqqW2a1sEJ5f+UP3oqKft6ihs6U67A8LPBHPZgQo+W4+DTUzDvc3PkiBGpDdptDJI2sMjwVIAGCnOd9ZGIL1+wAj49lDxqNCS3oFXrnb7scWC+AGdhMkI03opcSSZQy/2lmt9RGN5ucuuUNBLGUM4Txxy2hOOLG4LUxAT6kk6wYuP+c4tdriemdJQKZYIzVNsrQyHGfRIkFkOsPwj3b1aXMM5a9Yu+a8Z2JIw96vCeYIxoVGzNDeS0swqoG+TIoMToqAY4Cp6oy0CvfYFgjI/fUc4IDo282BlQ2FmOXUnuk4+RVXpX6h5kYBby0WmHAP0JXSRCiShC4O96Sw3Wyn49yrycZM119qMfV573S/FnrZ8xi3q6miHD4ZF+z/0EIF9Z32i+wpkPcYPz/8WBNSoCVlOxHREUv+N5hs9d6Z8xXG8EOUsmlb9Qdp8pO/P7vhW1O7I6UnsMRIhgIv2bDgBKeA6xZ7kxWbC0J6WkVY361xVnC/F/aiui9PJba5eM98Ad3G4VtGdTq3B70Y8G3JrGo5YgOLZYJ1OQbcBlcQBot3NkUbW6Q8s/A/IOBh/sBrz3q8LLWCuyl11ksDAYZ6AWonu27Rs77F+TgasxNul0PX+E0uWlFed+ACbC5EycOUVUGw7RTH/Hqdw==
X-Forefront-Antispam-Report:
	CIP:216.228.117.160;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge1.nvidia.com;CAT:NONE;SFS:(13230040)(7416014)(376014)(82310400026)(36860700016)(23010399003)(1800799024)(11063799006)(261009223027099003)(22082099003)(18002099003)(56012099006)(261102123227099003)(261022105027099003)(261026140227099003)(261021121427099003)(261028144727099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	Y9rfrZxIMotUrMF/7PzKW/Iyt7taXr1xMZ7pVXkalFpDDe3s3FCJq1fqsBmUpWMef3zD1/7j4p22+mKXYj4P1TUG6eRQcFgckkWOtUf5tJGvCvY85C9Lzq3O+3qAif404wqJfpdzLV1IJsLymqVaNFjS8zXK/nRBjNvnI1z7lMC+vz2C4a679+kPOe7IVJqaUGmo0ZvPZqa8Zr90PwTM08fAvUugetisiqkbXRF2l6TirG1gvV0IaO11oGthm5Nis7Lb1RkBkfiv5Vmb/5GMeoi+NKVbB2QMEFEzHpRZUEm6/C5NbsDaR+/KI+3d8rIFxP4CgSNdPxN/saXAfugXF3ciPi0lkkkdk97+DZ78TbIzK8zcd37O9eBR70G+1X04rBoGmMfwb8rvxcqMpoV7rcrzOEKpoCDeOuAqLeqYDP+fnBhjg8HIndo1zKvx16pl
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 13:53:20.2068
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 5e83512d-2bbb-4005-1efb-08df55329e4b
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.160];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	SJ1PEPF00002327.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB8540

The Tegra234 XUSB binding does not specify any required properties, so
nodes missing the resources needed by the controller can pass validation.

Add a required list for the registers, interrupts, clocks, pad
controller, PHYs and power domains described by the Tegra234 device
tree.

Signed-off-by: Jon Hunter <jonathanh@nvidia.com>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 .../devicetree/bindings/usb/nvidia,tegra234-xusb.yaml       | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/Documentation/devicetree/bindings/usb/nvidia,tegra234-xusb.yaml b/Documentation/devicetree/bindings/usb/nvidia,tegra234-xusb.yaml
index 3f56110be9154ca9bd41170e6e478c4fc47923a1..4e4d7fc352f151bff29d5ae0718b749961260ec0 100644
--- a/Documentation/devicetree/bindings/usb/nvidia,tegra234-xusb.yaml
+++ b/Documentation/devicetree/bindings/usb/nvidia,tegra234-xusb.yaml
@@ -152,6 +152,19 @@ properties:
 
   dma-coherent: true
 
+required:
+  - compatible
+  - reg
+  - reg-names
+  - interrupts
+  - clocks
+  - clock-names
+  - nvidia,xusb-padctl
+  - phys
+  - phy-names
+  - power-domains
+  - power-domain-names
+
 allOf:
   - $ref: usb-xhci.yaml
 

-- 
2.43.0

