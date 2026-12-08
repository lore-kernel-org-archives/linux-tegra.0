Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.65
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796738023;
	b=kdxGz3Lox3QnB9EmO1ow+Sp3DVSfXQe+1pwzFCdUmRRy0nDX7At6Fz2vN6J0A8RUBrXd
	 gZNyrewlkbfRoQo4Fnwm9XIHmbvKtNz8YN8tmrE199FUJPhO8YcEAhs45TYN63oaREEBf
	 KGH8zMmsTt9BYedugURtjMoYCHi0C9D8hHI89lBvOmNx5CLP03gjPQVecoDma5eit3yVN
	 B7W8Rj0Cn8F8GA5szgL86Xn/lYLfZ6Lw8/LQSH1r6tOdsH+hB2gjLKtITQ9Of8aALYYdt
	 7c9Ft9sbpw+QmPT+RfG081uhOBeIxCmVykB4STIW9FCNXidPPKv4RTTRBlO5xQy/Emg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796738023;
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
	bh=6ye6EpaUr7aZM2iGb2Zi2i0A/t19siyGGiXF760pM4Y=;
	b=GfeO6IkDyd9IYySBQPE7wKnbGx14iO7x4lEo2/aRtSnCYm3w8wnUpHwhrvW/yRF8fTxr
	 HK0ENuy9tJqa3LZQckXlI3sI6Lc2/X9PFQEPjfoY8f6YbHe0tfreGR4L9fwAAFwwHlyFa
	 NGjHarmqrMv9PNTBXdPIO8rVO593Wn7qLvcCVlzbPdixkapGXN04hayJCC+mb+BJYD7AQ
	 iJKqoLe4T7PaH7RpitT5MdRgwsiYcow7rRgqyrL5hsVMoDrNTFITWavjVRQ9whjTjWu8P
	 VhsnDwiVVrAH3oDPWwe0bSu138kaSUsvfQhcllwpT5wwboBn/Q4n0cMkmbIH2c0RGzw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=XlToIVcO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.65
Received: from BL0PR03CU003.outbound.protection.outlook.com (mail-eastusazon11012065.outbound.protection.outlook.com [52.101.53.65])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E33DC606A696;
	Tue,  8 Dec 2026 13:53:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E33DC606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=XlToIVcO
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=sQ+s0XN6+nC8nAhDzm+Qgy165hkmkh+g5K3yZJfx6/ScCDN4S0K4NFeEFBmcH7iaVd6NGA9lhiN56P9XrtqV7km5wer1j8227kCB8nKCK9lZGgunMlVSCEShnG6RbEgXbJ4BnRtBMryTssZHCMPisvVq+sY2ngyucfTnPY6ypMaMUIR1iGCjWc3Dv6sKudh9PduN7h0EQzRRQlc6LSz4obE391WRqICprM1T/w4pSDEjtScux9OPoD/COE5x219wWzWTG5iUCJglxRtxtO9GKHuLhhrC7A+rZUnR/DGNO29THvLe0m8dqpQwphvwTA9WZo+A5QG8ctzNVEEdgeh90g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6ye6EpaUr7aZM2iGb2Zi2i0A/t19siyGGiXF760pM4Y=;
 b=ap39PhmhDIqpOcSzslvUuBmVfAO6TyQTy/MhmESKsP7ilVO1L35FRkguMXOhLJLGcq9oV3/608mcpw74n8R6V0n+7dzSGeygatvx8Zaec8avywHcRnLgw8FEoeJp9V2RPVjaErUC9zqRJei6TgSbbRNEUpeB8mAkzUXmKYxu2j0hauavkbnC1NnnrU3udOsk7+w3fipWe7BigLaq9y44W2ZCjaGpudGvfoEQzgT+VbUIwSQndEdbrRh8nVu5Pvozs6g5ysiSPidkrugNOIZSWd2mSkwlSNFVzr5B5j2Y4PhK5VSvQuoXxG09TGmMhrDhHk8E6xAkMRSV8VSmodMJlw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6ye6EpaUr7aZM2iGb2Zi2i0A/t19siyGGiXF760pM4Y=;
 b=XlToIVcOc29bshfVHxvoljBa/OUorrd9PmymrmXOa3SJB1CeyVgJ1ohrccc5X5ALBjXM1gV8ug2+c5M+SV8x1o2UWpxFXbqYl7qeVoZE0dlCgNId7XDJ080x9F5yoR1TKQ9kwadQbSzy5B63ZIxbwLvFer+8EQ+Wrm/0GgN1mFL1cc14yj8pX6iyp/GU6huiFz3O+ZYvL4dDiwHntlsDEr/lgZ7V9O/+tW85VuxXESdX3tn2co71DBfUCCNsVp65LM1Fq0gPbGQRLHXhnLBu/ZxzTE4qbQFTgOmZKJhiaJu7hhJ/iOzbzMGo0enlmcNArutux99uIATtTyw4SCLHNw==
Received: from SJ0PR03CA0182.namprd03.prod.outlook.com (2603:10b6:a03:2ef::7)
 by MN0PR12MB5785.namprd12.prod.outlook.com (2603:10b6:208:374::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 13:53:34 +0000
Received: from SJ1PEPF00002321.namprd03.prod.outlook.com
 (2603:10b6:a03:2ef:cafe::2d) by SJ0PR03CA0182.outlook.office365.com
 (2603:10b6:a03:2ef::7) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.639.14 via Frontend Transport; Tue, 8
 Dec 2026 13:53:34 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 SJ1PEPF00002321.mail.protection.outlook.com (10.167.242.91) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Tue, 8 Dec 2026 13:53:34 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 8 Dec
 2026 05:53:12 -0800
Received: from [127.0.1.1] (10.126.231.37) by rnnvmail201.nvidia.com
 (10.129.68.8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 8 Dec
 2026 05:53:08 -0800
From: Jon Hunter <jonathanh@nvidia.com>
Date: Tue, 8 Dec 2026 13:52:39 +0000
Subject: [PATCH v3 04/11] dt-bindings: usb: tegra-xudc: Add Tegra264 XUDC
 support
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
Message-ID: <20261208-tegra-usb-v3-4-64bea49895d1@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: SJ1PEPF00002321:EE_|MN0PR12MB5785:EE_
X-MS-Office365-Filtering-Correlation-Id: abe7b530-fec8-4a10-f9fa-08df5532a6d6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|36860700016|82310400026|7416014|23010399003|376014|22082099003|18002099003|10067099003|261026121527099003|56012099006|261021121427099003|261102123227099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	3mH4Z4eh0x1//2tAyRgCqQ9spK2ZpGcGQIfCvXumoOSTSSVglO3NByglpMPzk0um8h/ne0b/89y+FZdH7bsRctjyqg0Q7VEbx7e7NsW8fUzpogPe/gpIMrY/qvIenCnQLNTp6QUSEGd9W4jdpcTUBHsKsEG0n0wGVwYQpMU4ANh0+eiw5q2BubQcMrC/A5gQ+BwmVr6uU8KgAXigHmqpfUXZSApdQ+VHJucXJqJjmnR5303jq63f76uqOpWApc+IE7cOqNCJfJYvA9HxbJCNk8ZoYLk7XOMmaeUUcZ+QEBy2/y6pRT6WKzOaMpj+RJ3+q2RmbmMl5wesVP67L5fCj7xP8A5iT7kak3rHBiBK5FDZrpyYdeeDguodIfQQcQZ0M75HX0m6KvGDgYskSYcsCf+GFWdGueC9C6dl9opjqQd9oTpDUq4F7zoBgktwqQVe0uhS8Z+BbKovOYXMPdTCgXp5nhR6jT0MIfcxVT4/FFVr1HEmiRtfkJAstgNZviX866IiFiMArL6Z9SygFI7LB0sNJt+arA6lx8rDpQIr8yX5eRVNRmF6juxY1C7+UNz/pXEx84HYTxxfhnGnQGUv2M1jQu43iQBXrLxOzPzT+lAve6OLWMcJRF2sfEI3s/5gi24/iXGblnqL5jU0k1Rld46FbyClhNw9aR7A0bQX5ozP0V7T+rTl2nLY30OSwytxE6K2o6DJCjTE5jmbSMOOYw==
X-Forefront-Antispam-Report:
	CIP:216.228.117.160;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge1.nvidia.com;CAT:NONE;SFS:(13230040)(1800799024)(36860700016)(82310400026)(7416014)(23010399003)(376014)(22082099003)(18002099003)(10067099003)(261026121527099003)(56012099006)(261021121427099003)(261102123227099003)(261009223027099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	VAshCuEvtW9hALh0NXOO2ER0DEUj7VHQX6pkiF8uR1Cj5PvaYn5CTNCBYBp0Q4AMPA9oosXmATobq64eT+Pqm9UjDwAhjI6zuBtygqgrvoQeBM3v9GLJiXS1WClZklV4KaCyVy4+PCyNFI/PHpDqsaVrCPEqY7XmcOVKXiW5vRWwG73kcRyS1wuvyQ+nElmUSPTmeFV0gT71uoUdiOwferV7t/h9NDq7KzONEyl/CRmbgANXJUrIzKIMjlf9k85QRfo5V1BRsWA3SXWkndKAUm0gS9XXpfbPKPEgv4d1zAvu277wxNmFP50yxUfNkn0JJ0v1O8+bm4dVTdztfntkL7Bp6g2HuAjAzQYvZ5TPy//XeImtdu96WVcWYsFU+zahC38A0OplBvtOBC0+kH/qefx3NQzjfWgIX3HzBBUVpcAjUnl2kaNnHrioNoatr1jo
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 13:53:34.5330
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: abe7b530-fec8-4a10-f9fa-08df5532a6d6
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.160];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	SJ1PEPF00002321.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN0PR12MB5785

Add a compatible string for the Tegra264 XUDC device. The Tegra264 XUDC
is similar to that found on the Tegra234 device supporting 4 PHYs,
however, the register offsets for the Tegra264 device are different to
previous Tegra devices.

Signed-off-by: Jon Hunter <jonathanh@nvidia.com>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/usb/nvidia,tegra-xudc.yaml | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/Documentation/devicetree/bindings/usb/nvidia,tegra-xudc.yaml b/Documentation/devicetree/bindings/usb/nvidia,tegra-xudc.yaml
index 49b3d311c2d3cf10bf8d0a5d08e2b3dfd5d48b5b..9a21c720a23f1146256f55c158564a9ddd259331 100644
--- a/Documentation/devicetree/bindings/usb/nvidia,tegra-xudc.yaml
+++ b/Documentation/devicetree/bindings/usb/nvidia,tegra-xudc.yaml
@@ -24,6 +24,7 @@ properties:
           - nvidia,tegra194-xudc # For Tegra194
           - nvidia,tegra234-xudc # For Tegra234
           - nvidia,tegra238-xudc # For Tegra238
+          - nvidia,tegra264-xudc # For Tegra264
 
   reg:
     minItems: 2
@@ -182,6 +183,7 @@ allOf:
               - nvidia,tegra194-xudc
               - nvidia,tegra234-xudc
               - nvidia,tegra238-xudc
+              - nvidia,tegra264-xudc
     then:
       properties:
         reg:
@@ -201,6 +203,7 @@ allOf:
               - nvidia,tegra194-xudc
               - nvidia,tegra234-xudc
               - nvidia,tegra238-xudc
+              - nvidia,tegra264-xudc
     then:
       required:
         - dma-coherent

-- 
2.43.0

