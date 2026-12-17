Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.25
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797512277;
	b=tuZ0/0asR25pfBdvG0iJz2tyhE2i4iD6mDXimL2Zz8lJt03AJRkedGtmpXGEMJ0z6WGZ
	 SSwiQbbWMHVWEmBKVp6etUTumM9oAnfCKMKai4jsk1JXzlmDmNsHQ2sIOse0gKDejF6tV
	 mymVGrtwScg5Azre+7Iw6JHHXkhfyKmD/nPYNjSvZwlpbFZp8k/vUvR5mgh29T4g3az4q
	 ONhmrgj/DslL0Ec0wJAg+750X1spTEOyv/0AFMIwLIbZwkCbDnlD71lDKfY450IDpzxA0
	 kIgw0wEzkiQ8/rciwE1hhDpvEXUzSWFI9n3qy5855L6MRUe7scvnW8yxyJ0VcUjGAoA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797512277;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:From:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:CC:X-Mailer:
	 X-Originating-IP:X-ClientProxiedBy:X-EOPAttributedMessage:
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
	bh=j0ECIMk0crJILrj+6xGvDLHjsxxGj0RwTASvg3aZC4M=;
	b=wI1EFRp/xxJjV+EmZVqEdx1t7AOhW2rXNMxHcVOfAV3axX28jMnXnapXoMajD1Pw4IWm
	 joQoTpd1FaPIDYYfSoGAJTdUkLx9wsR0tQ3C/Zt5Rd6tPK9YsCtjrpKsnIKo1XG+hBlq3
	 2VyYyBTa38BSSs8ElFMojA8AnESa78MGXTIG0ufK6Jl4Ks4nU/ZNlzOBghIwxqhb814FC
	 lnX0KVfGUqeHjahDgd1yqzcsZMNlz8r4qED97gXj4+kf9gf56oesDrXoWMwrjcRS0BqP9
	 jQlB4sfGEYdSOs++eZT6sskGPhwguuNDHfS3WInTC7YMCEM6Xo3DU4he+sPmnrjT+Sw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=rDdIVVNv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.25
Received: from DM1PR04CU001.outbound.protection.outlook.com (mail-centralusazon11010025.outbound.protection.outlook.com [52.101.61.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 564D8606A329;
	Thu, 17 Dec 2026 12:57:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 564D8606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=rDdIVVNv
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=pV13Fw3krpMprPpCTK85qe3mY2fNy+zSnHuzlzGv6nwQ6Kjd2uWiKumIcNgZCiBYp3B1jaEyNOppS7uIpcq4W1Gj2GNPHKAKyPJKCJ0HTuXlrX8u6juyWPvB7ejIFwKCBp8KNeeos/OIpOF7/I2adVCmQ+cdr0JIK39MyKqSWhJ2yaF5QOgi2W4avOhDqqgsJR8xZEpm43STjJEhczzS6h7h2a+sUHYhN3REPKvYdApICBL+5I87Hlpy3cxPRGQB73a2bjvW+BKb/GYUyTSziFKIt7Y18ro4B1JwKINXy/wNOp3KJarOX8WfDA9FUAMhXfVpuO2AbaUnj5HNMDnXrQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=j0ECIMk0crJILrj+6xGvDLHjsxxGj0RwTASvg3aZC4M=;
 b=YCa9811r6NCgjKWmB9za5tcUOfs+SJm9m0kBuQt1ZOkP1uYyLPdK/OvDqMYY7C9oJ6FRBmxFZfRTWkYxBj1bu3rDfDwNzgF4l/Gse+cLguplXW4TOeDswsF2EcGgozk5d5JGOFf1zo6fL+nEtE7SPdP1LS5nJlrVSBD/1OR7o3eOTmW5+Q8Jozb50mN6TAb9YhQ7qh7FfUiLOBSOkT3+R9GiTFLTXIdgPguZlwVFvDBicMRh6dTmLeR0wIqsztbwU8o0exvRW9oDxB7x7uEMZZaeStz/MksbctGcSrdPN5vtlghmJkZEGseyLftGLeHWt98IK2gCHBJYqwYtvrVgzA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=j0ECIMk0crJILrj+6xGvDLHjsxxGj0RwTASvg3aZC4M=;
 b=rDdIVVNvDB/S9H9qR9AjJ4bONtmX6aGaDEWoH5wleZ4WSQN3YrceX9eE9Nq6pQmCjcj4/MdDka/zBUi5oxPAGfnqwyhhJ6aTT3eLxeRh4NHiMEWV+mEuZFyxJnaXBfW/cAeDJB3cF0epo/Z2nqpbbPXa2bhAcB2YVKJLYfzN5WlvDsIyo+Ub1d2GHlLuakRJViHdxlauvP3yPBWGo3UA8le1IoZVZbY1300qr50NmMM7J5LT03p0fNPUAsP4jqduoZ8t+qxxNncgw2bH+YgpzA3QAN1D8SDpQZOpRPaW4qEIIUZE85m/SvG/arRbUyt3G18ML+VO3XMeygarHJOugA==
Received: from BL1P221CA0001.NAMP221.PROD.OUTLOOK.COM (2603:10b6:208:2c5::12)
 by SA3PR12MB121967.namprd12.prod.outlook.com (2603:10b6:806:58a::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 17 Dec
 2026 12:57:54 +0000
Received: from BL2PEPF000352CC.namprd02.prod.outlook.com
 (2603:10b6:208:2c5:cafe::9) by BL1P221CA0001.outlook.office365.com
 (2603:10b6:208:2c5::12) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 17 Dec 2026 12:57:54 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 BL2PEPF000352CC.mail.protection.outlook.com (10.167.249.134) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 12:57:54 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Thu, 17 Dec
 2026 04:57:33 -0800
Received: from [127.0.1.1] (10.126.231.37) by rnnvmail201.nvidia.com
 (10.129.68.8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Thu, 17 Dec
 2026 04:57:30 -0800
From: Jon Hunter <jonathanh@nvidia.com>
Subject: [PATCH 0/3] usb: gadget: tegra-xudc: Fixes from sashiko review
Date: Thu, 17 Dec 2026 12:56:56 +0000
Message-ID: <20261217-tegra-usb-v1-0-a6a357e33dd9@nvidia.com>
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
X-B4-Tracking: v=1; b=H4sIABjcI2sC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDI0NT3ZLU9KJE3dLiJF1Dg7REYwMzo9RUcwsloPqCotS0zAqwWdGxtbU
 Ak+OPslsAAAA=
X-Change-ID: 20261215-tegra-usb-10fa3062ee78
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
X-MS-TrafficTypeDiagnostic: BL2PEPF000352CC:EE_|SA3PR12MB121967:EE_
X-MS-Office365-Filtering-Correlation-Id: 99d09e25-4929-4b91-32d9-08df5c3d5d86
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|82310400026|1800799024|376014|23010399003|18002099003|261009223027099003|10067099003|56012099006|261028144727099003|261102123227099003|261022105027099003|261026140227099003|261021121427099003|11063799006|13003099007|261021123027099003;
X-Microsoft-Antispam-Message-Info:
	pheH8CpUgllml+icELk9rGd+vWWUYAolcyZ+qBBA7k920dNNVLxa838pD8sODH4HkvsiOhF7njY9iWmFJwM25FCk0KQImn063HI4oYkGqQ23V6ma8MrizW7+2cjZgLPB1dmwbQqGK8SATgphO4J4qbaXVNRQYA9T7MdMPP8uDQBl7JqdGHL/BdyDs5PLqe16Z5poSvB4rlx/N6xsTZEAongZ0ylMrAXemWAIoljBrUVn9NCxO0W+6/Ht1BBi3OV2Dwqjh6H0By69I8oBBZx8PPZUK9cnbByPgsbil9KiIZ2FRBJtvKRFk7CsT9Rf6EbBBZyuPelMjM8P4+MlRHxYf3PDzeVYCITDukd08soXfmnvxN3T1fhi8EDBctpPRf59ove1H7XobyQbjDNyp65kprLxSzivawCEYtUpSNikH9feokrUaWH6PfeVydW3MscVfW57d3bY6t50mAtWpEOE2hxgY01ALdx50WCvIDCaDtqMKCq7VlhAdAYfoAAZVD4IGu3MSN1ECoSUfGxg3SvmkDCB5prexsRzpkaRHrBNZWmGygBpmNRiidLrbQH74U+qj47XmEWJuIQ6aZv66Fnt2qKwOb0/vCFOUkcyqojJ0Alw5ASJRNzDc8O1dKN2f0EeBJHYyEoaxLYiooEPpowXRoVgg8RJJNqxb6CE+KodKq8zh9srUCMAT3wYhTM1VCh9g1CkQjtdElYK5XIXXkSqDQ==
X-Forefront-Antispam-Report:
	CIP:216.228.117.160;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge1.nvidia.com;CAT:NONE;SFS:(13230040)(36860700016)(82310400026)(1800799024)(376014)(23010399003)(18002099003)(261009223027099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261022105027099003)(261026140227099003)(261021121427099003)(11063799006)(13003099007)(261021123027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	FiGlNnsCh9f+obYQHpi1N24qI7AXZleZP8xdGornAfSvzxLje7ZMYqWa6UTcJRqMkyczPTTJzR3VE32tAOu+Cy3VGZ5YrZOxZu05mlTXyoBnzBVa63ia3FlNw0P9GkFwoCZQf0IyiqiCn3gpj8UPe2GL5wJJxtZOlPMPc9BKmnKJnqwIwd7zkp2pljcWDIk48FIo3Shxob8ZRwS21oBK8WeZT1ANPsnVv/OsVwODuHAUhAIZ+ZbgIef0s7B/TnnDy6a3qKgFC8ub26Enb0tH3V6me/HYe2name7M0qZW/deK/FU+RTjHflsPgZ7cvf0Fn4DUfbHI3gvxjodRSslFJSeULwocoQRBG5FZe8lgiPMiWGaLFvvcbytn2zoynG+hyDzjildhnmZj2dEWXGvZAEHNyDNcnRtBV5Q5p9T48jT0w79zuOolVeo77LB3i/mB
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 12:57:54.0013
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 99d09e25-4929-4b91-32d9-08df5c3d5d86
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.160];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BL2PEPF000352CC.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR12MB121967

While adding support for Tegra238 and Tegra264 to the Tegra XUDC
driver, sashiko reported some pre-existing issues with the Tegra XUDC
driver [0]. These follow up fixes address these issues.

[0] https://sashiko.dev/#/patchset/20261208-tegra-usb-v3-0-64bea49895d1@nvidia.com

Signed-off-by: Jon Hunter <jonathanh@nvidia.com>
---
Jon Hunter (3):
      usb: gadget: tegra-xudc: Check current device-mode on suspend
      usb: gadget: tegra-xudc: Quiesce IRQ before powergating
      usb: gadget: tegra-xudc: Deactivate on probe failure

 drivers/usb/gadget/udc/tegra-xudc.c | 34 +++++++++++++++++++++++++---------
 1 file changed, 25 insertions(+), 9 deletions(-)
---
base-commit: 7689e5ba871e9f586cf016f475187f3a31f645bd
change-id: 20261215-tegra-usb-10fa3062ee78

Best regards,
--  
Jon Hunter <jonathanh@nvidia.com>

